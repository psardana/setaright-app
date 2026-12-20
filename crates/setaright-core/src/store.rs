// SPDX-License-Identifier: GPL-3.0-or-later
//! The local store: one SQLite file with the requests a person has sent and
//! the replies that were matched to them. Nothing in here leaves the machine.
//!
//! The file is not encrypted yet. The feasibility study asks for SQLCipher;
//! that is a later step, and until then the store should only hold synthetic
//! mail.

use crate::imap_reader::Cursor;
use crate::providers::SmtpSecurity;
use crate::templates::{Language, LetterKind};
use chrono::NaiveDate;
use rusqlite::{Connection, OptionalExtension, params};
use serde::{Deserialize, Serialize};
use setaright_reply::labels::{Classification, DecidedBy, Status, Suggestion};
use std::path::Path;

/// Which right the request used.
#[derive(Debug, Clone, Copy, PartialEq, Eq, Serialize, Deserialize)]
#[serde(rename_all = "snake_case")]
pub enum Kind {
    /// Art. 15 GDPR.
    Access,
    /// Art. 17 GDPR.
    Erasure,
}

impl Kind {
    pub fn as_str(self) -> &'static str {
        match self {
            Kind::Access => "access",
            Kind::Erasure => "erasure",
        }
    }

    pub fn parse(s: &str) -> Option<Kind> {
        match s {
            "access" => Some(Kind::Access),
            "erasure" => Some(Kind::Erasure),
            _ => None,
        }
    }
}

/// A request as the person enters it.
#[derive(Debug, Clone, PartialEq, Eq, Serialize, Deserialize)]
pub struct NewRequest {
    pub company: String,
    /// The address the request was written to.
    pub address: String,
    pub kind: Kind,
    pub sent_on: NaiveDate,
    /// `Message-ID` of the sent request, with or without angle brackets.
    pub message_id: String,
    /// Subject of the sent request; used when a reply does not reference
    /// the message id.
    #[serde(default)]
    pub subject: String,
    /// The account it was sent from, if the tool sent it.
    #[serde(default)]
    pub account_id: Option<i64>,
    /// Where the address written to came from: typed by the person, or a
    /// record of the company directory. An address the company itself
    /// publishes and a guessed one are not the same thing.
    #[serde(default)]
    pub address_source: String,
}

#[derive(Debug, Clone, PartialEq, Eq)]
pub struct Request {
    pub id: i64,
    pub company: String,
    pub address: String,
    pub kind: Kind,
    pub sent_on: NaiveDate,
    pub message_id: String,
    pub subject: String,
    /// Day the person supplied proof of identity, if the company asked.
    pub id_proof_supplied_on: Option<NaiveDate>,
    pub account_id: Option<i64>,
    /// Where the address written to came from.
    pub address_source: String,
    /// Name of the text the request was written with (stored with its sent
    /// letter); empty for a request made outside the tool.
    pub template: String,
    /// The request went by post: `address` is the company's postal
    /// address, and replies cannot be matched by the sender's domain.
    pub by_post: bool,
    /// Message ids of everything sent for this request: the request itself
    /// and any reminder or other follow-up. A reply to any of them belongs
    /// to the request.
    pub thread_ids: Vec<String>,
}

/// How a reply was tied to its request.
#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub enum MatchedBy {
    /// `In-Reply-To` names the request.
    InReplyTo,
    /// `References` names the request.
    References,
    /// A delivery report quotes the request's message id.
    DeliveryReport,
    /// Same sender domain as the address written to, and the same subject.
    SenderDomainAndSubject,
}

impl MatchedBy {
    pub fn as_str(self) -> &'static str {
        match self {
            MatchedBy::InReplyTo => "in_reply_to",
            MatchedBy::References => "references",
            MatchedBy::DeliveryReport => "delivery_report",
            MatchedBy::SenderDomainAndSubject => "sender_domain_and_subject",
        }
    }
}

#[derive(Debug, Clone, PartialEq, Eq)]
pub struct StoredReply {
    pub id: i64,
    pub request_id: i64,
    pub received_on: NaiveDate,
    pub sender: String,
    pub subject: String,
    /// `Message-ID` of the reply, if it had one.
    pub message_id: String,
    pub matched_by: String,
    /// The engine's label.
    pub status: Status,
    pub evidence: String,
    pub decided_by: DecidedBy,
    pub flags: Vec<String>,
    /// Whether a person has confirmed a label for this reply.
    pub confirmed: bool,
    /// The label the person chose, if it differs from the engine's.
    pub corrected_status: Option<Status>,
    /// A closing label the model proposed. It counts for nothing until the
    /// person accepts it.
    pub suggestion: Option<Suggestion>,
}

impl StoredReply {
    /// The label that counts: the person's if they corrected it.
    pub fn effective_status(&self) -> Status {
        self.corrected_status.unwrap_or(self.status)
    }

    /// The model's proposal, while the person has not decided about it.
    pub fn open_suggestion(&self) -> Option<&Suggestion> {
        if self.confirmed { None } else { self.suggestion.as_ref() }
    }
}

pub struct Store {
    conn: Connection,
}

fn date(text: String) -> rusqlite::Result<NaiveDate> {
    NaiveDate::parse_from_str(&text, "%Y-%m-%d").map_err(|e| rusqlite::Error::ToSqlConversionFailure(Box::new(e)))
}

fn decided_by_str(value: DecidedBy) -> &'static str {
    match value {
        DecidedBy::Rules => "rules",
        DecidedBy::Model => "model",
        DecidedBy::None => "none",
    }
}

fn parse_decided_by(text: &str) -> DecidedBy {
    match text {
        "rules" => DecidedBy::Rules,
        "model" => DecidedBy::Model,
        _ => DecidedBy::None,
    }
}

/// Message id without angle brackets or surrounding space.
pub fn bare_message_id(id: &str) -> String {
    id.trim().trim_start_matches('<').trim_end_matches('>').trim().to_string()
}

impl Store {
    /// Opens the store, creating the file and its tables if needed.
    /// Opens an unencrypted database (the command line, tests, and the
    /// conversion of an old file). The app opens its database encrypted:
    /// see `dbkey::open_protected`.
    pub fn open(path: &Path) -> Result<Store, String> {
        Store::connect(path, None)
    }

    /// Opens (or creates) a database encrypted with `key` (SQLCipher).
    /// Refused if the key does not fit.
    pub fn open_encrypted(path: &Path, key: &crate::dbkey::DbKey) -> Result<Store, String> {
        Store::connect(path, Some(key))
    }

    /// Converts an unencrypted database into an encrypted one, in place:
    /// the data is copied into a new encrypted file, which is opened as a
    /// check, and only then replaces the old file.
    pub(crate) fn encrypt_existing(path: &Path, key: &crate::dbkey::DbKey) -> Result<(), String> {
        let name = path.file_name().map(|n| n.to_string_lossy().to_string()).unwrap_or_default();
        let tmp = path.with_file_name(format!("{name}.encrypting.tmp"));
        let old = path.with_file_name(format!("{name}.plain-old"));
        let _ = std::fs::remove_file(&tmp);
        {
            let conn = Connection::open(path).map_err(|e| format!("{}: {e}", path.display()))?;
            // Everything from the write-ahead journal into the main file first.
            conn.query_row("PRAGMA wal_checkpoint(TRUNCATE)", [], |_| Ok(())).map_err(|e| e.to_string())?;
            let target = tmp.to_string_lossy().replace('\'', "''");
            conn.execute_batch(&format!("ATTACH DATABASE '{target}' AS encrypted KEY \"x'{}'\";", key.hex().as_str()))
                .map_err(|e| format!("could not start the encrypted copy: {e}"))?;
            conn.query_row("SELECT sqlcipher_export('encrypted')", [], |_| Ok(()))
                .map_err(|e| format!("could not copy the data into the encrypted database: {e}"))?;
            conn.execute_batch("DETACH DATABASE encrypted").map_err(|e| e.to_string())?;
        }
        // The copy must open with the key before the old file goes.
        drop(Store::open_encrypted(&tmp, key)?);
        std::fs::rename(path, &old).map_err(|e| e.to_string())?;
        std::fs::rename(&tmp, path).map_err(|e| e.to_string())?;
        for leftover in [
            old.clone(),
            path.with_file_name(format!("{name}-wal")),
            path.with_file_name(format!("{name}-shm")),
            path.with_file_name(format!("{name}.encrypting.tmp-wal")),
            path.with_file_name(format!("{name}.encrypting.tmp-shm")),
        ] {
            let _ = std::fs::remove_file(leftover);
        }
        Ok(())
    }

    fn connect(path: &Path, key: Option<&crate::dbkey::DbKey>) -> Result<Store, String> {
        if let Some(parent) = path.parent() {
            std::fs::create_dir_all(parent).map_err(|e| format!("{}: {e}", parent.display()))?;
        }
        let conn = Connection::open(path).map_err(|e| format!("{}: {e}", path.display()))?;
        if let Some(key) = key {
            conn.execute_batch(&format!("PRAGMA key = \"x'{}'\";", key.hex().as_str())).map_err(|e| e.to_string())?;
            conn.query_row("SELECT count(*) FROM sqlite_master", [], |row| row.get::<_, i64>(0))
                .map_err(|_| "the database key does not fit this database".to_string())?;
        }
        // Several connections may use the file at once (the app reads mail
        // on its own connection while the screens use theirs): with the
        // write-ahead journal readers never wait for a writer, and a writer
        // waits up to 10 seconds for another instead of failing.
        conn.pragma_update(None, "journal_mode", "WAL").map_err(|e| e.to_string())?;
        conn.busy_timeout(std::time::Duration::from_secs(10)).map_err(|e| e.to_string())?;
        // Deleted content is overwritten, not just marked free.
        conn.pragma_update(None, "secure_delete", "ON").map_err(|e| e.to_string())?;
        Store::init(conn)
    }

    /// An empty database in memory, holding nothing: what the app shows
    /// while its real database waits to be unlocked with the recovery words.
    pub fn placeholder() -> Result<Store, String> {
        Store::init(Connection::open_in_memory().map_err(|e| e.to_string())?)
    }

    #[cfg(any(test, feature = "test-support"))]
    pub fn in_memory() -> Store {
        Store::init(Connection::open_in_memory().unwrap()).unwrap()
    }

    fn init(conn: Connection) -> Result<Store, String> {
        conn.execute_batch(
            "PRAGMA foreign_keys = ON;
             CREATE TABLE IF NOT EXISTS requests (
                 id INTEGER PRIMARY KEY,
                 company TEXT NOT NULL,
                 address TEXT NOT NULL,
                 kind TEXT NOT NULL CHECK (kind IN ('access', 'erasure')),
                 sent_on TEXT NOT NULL,
                 message_id TEXT NOT NULL UNIQUE,
                 subject TEXT NOT NULL DEFAULT '',
                 id_proof_supplied_on TEXT
             );
             CREATE TABLE IF NOT EXISTS replies (
                 id INTEGER PRIMARY KEY,
                 request_id INTEGER NOT NULL REFERENCES requests(id),
                 dedupe_key TEXT NOT NULL UNIQUE,
                 received_on TEXT NOT NULL,
                 sender TEXT NOT NULL,
                 subject TEXT NOT NULL,
                 matched_by TEXT NOT NULL,
                 status TEXT NOT NULL,
                 evidence TEXT NOT NULL,
                 decided_by TEXT NOT NULL,
                 flags TEXT NOT NULL,
                 classification TEXT NOT NULL,
                 confirmed INTEGER NOT NULL DEFAULT 0,
                 corrected_status TEXT,
                 raw BLOB NOT NULL
             );
             CREATE TABLE IF NOT EXISTS accounts (
                 id INTEGER PRIMARY KEY,
                 label TEXT NOT NULL UNIQUE,
                 from_name TEXT NOT NULL,
                 postal_address TEXT NOT NULL,
                 from_address TEXT NOT NULL,
                 username TEXT NOT NULL,
                 imap_host TEXT NOT NULL,
                 imap_port INTEGER NOT NULL,
                 smtp_host TEXT NOT NULL,
                 smtp_port INTEGER NOT NULL,
                 smtp_security TEXT NOT NULL CHECK (smtp_security IN ('tls', 'starttls')),
                 remote_allowed INTEGER NOT NULL DEFAULT 0
             );
             CREATE TABLE IF NOT EXISTS mailbox_state (
                 account_id INTEGER NOT NULL REFERENCES accounts(id),
                 mailbox TEXT NOT NULL,
                 uid_validity INTEGER NOT NULL,
                 last_uid INTEGER NOT NULL,
                 PRIMARY KEY (account_id, mailbox)
             );
             CREATE TABLE IF NOT EXISTS drafts (
                 id INTEGER PRIMARY KEY,
                 account_id INTEGER NOT NULL REFERENCES accounts(id),
                 kind TEXT NOT NULL,
                 language TEXT NOT NULL,
                 request_id INTEGER REFERENCES requests(id),
                 company TEXT NOT NULL,
                 to_address TEXT NOT NULL,
                 subject TEXT NOT NULL,
                 body TEXT NOT NULL,
                 template TEXT NOT NULL,
                 in_reply_to TEXT,
                 created_on TEXT NOT NULL,
                 sent_on TEXT,
                 message_id TEXT
             );
             CREATE TABLE IF NOT EXISTS profile (
                 id INTEGER PRIMARY KEY,
                 kind TEXT NOT NULL CHECK (kind IN ('name', 'email', 'address', 'phone', 'birthdate')),
                 value TEXT NOT NULL,
                 note TEXT NOT NULL DEFAULT ''
             );
             CREATE TABLE IF NOT EXISTS found_companies (
                 slug TEXT NOT NULL,
                 account_id INTEGER NOT NULL REFERENCES accounts(id) ON DELETE CASCADE,
                 last_seen TEXT,
                 messages INTEGER NOT NULL,
                 PRIMARY KEY (slug, account_id)
             );
             CREATE TABLE IF NOT EXISTS found_addresses (
                 slug TEXT NOT NULL,
                 account_id INTEGER NOT NULL REFERENCES accounts(id) ON DELETE CASCADE,
                 address TEXT NOT NULL,
                 messages INTEGER NOT NULL,
                 PRIMARY KEY (slug, account_id, address)
             );
             CREATE TABLE IF NOT EXISTS settings (
                 key TEXT PRIMARY KEY,
                 value TEXT NOT NULL
             );
             CREATE TABLE IF NOT EXISTS sent_messages (
                 id INTEGER PRIMARY KEY,
                 request_id INTEGER NOT NULL REFERENCES requests(id),
                 draft_id INTEGER REFERENCES drafts(id),
                 kind TEXT NOT NULL,
                 message_id TEXT NOT NULL UNIQUE,
                 sent_on TEXT NOT NULL,
                 to_address TEXT NOT NULL
             );",
        )
        .map_err(|e| e.to_string())?;
        // Stores made before accounts existed lack one column.
        let version: i64 = conn.query_row("PRAGMA user_version", [], |row| row.get(0)).map_err(|e| e.to_string())?;
        if version < 2 {
            let has_column = conn.prepare("SELECT account_id FROM requests LIMIT 1").is_ok();
            if !has_column {
                conn.execute("ALTER TABLE requests ADD COLUMN account_id INTEGER", []).map_err(|e| e.to_string())?;
            }
            conn.execute_batch("PRAGMA user_version = 2;").map_err(|e| e.to_string())?;
        }
        if version < 3 {
            for table in ["requests", "drafts"] {
                let has_column = conn.prepare(&format!("SELECT address_source FROM {table} LIMIT 1")).is_ok();
                if !has_column {
                    conn.execute(&format!("ALTER TABLE {table} ADD COLUMN address_source TEXT NOT NULL DEFAULT ''"), [])
                        .map_err(|e| e.to_string())?;
                }
            }
            conn.execute_batch("PRAGMA user_version = 3;").map_err(|e| e.to_string())?;
        }
        if version < 4 {
            // Browser sign-in (OAuth): which provider, the app's client ID,
            // where fresh tokens come from and what they allow.
            for column in ["oauth_provider", "oauth_client_id", "oauth_token_url", "oauth_scopes"] {
                let has_column = conn.prepare(&format!("SELECT {column} FROM accounts LIMIT 1")).is_ok();
                if !has_column {
                    conn.execute(&format!("ALTER TABLE accounts ADD COLUMN {column} TEXT NOT NULL DEFAULT ''"), [])
                        .map_err(|e| e.to_string())?;
                }
            }
            conn.execute_batch("PRAGMA user_version = 4;").map_err(|e| e.to_string())?;
        }
        if version < 5 {
            // Which of the person's details a letter carries: profile ids,
            // comma-separated.
            let has_column = conn.prepare("SELECT details FROM drafts LIMIT 1").is_ok();
            if !has_column {
                conn.execute("ALTER TABLE drafts ADD COLUMN details TEXT NOT NULL DEFAULT ''", []).map_err(|e| e.to_string())?;
            }
            conn.execute_batch("PRAGMA user_version = 5;").map_err(|e| e.to_string())?;
        }
        if version < 6 {
            // Letters on paper, for companies without an e-mail address.
            let has_column = conn.prepare("SELECT by_post FROM drafts LIMIT 1").is_ok();
            if !has_column {
                conn.execute("ALTER TABLE drafts ADD COLUMN by_post INTEGER NOT NULL DEFAULT 0", []).map_err(|e| e.to_string())?;
            }
            conn.execute_batch("PRAGMA user_version = 6;").map_err(|e| e.to_string())?;
        }
        Ok(Store { conn })
    }

    /// The person's details that companies may know them by: names,
    /// e-mail addresses (also old ones), postal addresses, phone numbers.
    /// Kept only here; a letter carries only what the person picks.
    pub fn profile(&self) -> Result<Vec<ProfileItem>, String> {
        let mut statement = self.conn.prepare("SELECT id, kind, value, note FROM profile ORDER BY kind, id").map_err(|e| e.to_string())?;
        let rows = statement
            .query_map([], |row| Ok(ProfileItem { id: row.get(0)?, kind: row.get(1)?, value: row.get(2)?, note: row.get(3)? }))
            .map_err(|e| e.to_string())?;
        rows.collect::<Result<_, _>>().map_err(|e| e.to_string())
    }

    pub fn add_profile_item(&self, kind: &str, value: &str, note: &str) -> Result<i64, String> {
        let value = value.trim();
        if value.is_empty() {
            return Err("nothing to add".to_string());
        }
        if !PROFILE_KINDS.contains(&kind) {
            return Err(format!("`{kind}` is not one of: {}", PROFILE_KINDS.join(", ")));
        }
        if kind == "email" && (value.matches('@').count() != 1 || value.contains(char::is_whitespace)) {
            return Err(format!("`{value}` is not an e-mail address"));
        }
        if self.profile()?.iter().any(|p| p.kind == kind && p.value.eq_ignore_ascii_case(value)) {
            return Err(format!("`{value}` is there already"));
        }
        self.conn
            .execute("INSERT INTO profile (kind, value, note) VALUES (?1, ?2, ?3)", params![kind, value, note.trim()])
            .map_err(|e| e.to_string())?;
        Ok(self.conn.last_insert_rowid())
    }

    /// Forgets one stored reply: its text, label and confirmation. The
    /// original stays in the person's mailbox; it is not read again
    /// (reading continues after the last message read).
    pub fn delete_reply(&self, id: i64) -> Result<(), String> {
        let changed = self.conn.execute("DELETE FROM replies WHERE id = ?1", params![id]).map_err(|e| e.to_string())?;
        if changed == 1 { Ok(()) } else { Err(format!("no reply with number {id}")) }
    }

    /// Deletes a request that was never sent (nor saved for a mail
    /// program). A sent one is a record and stays.
    pub fn delete_draft(&self, id: i64) -> Result<(), String> {
        let changed = self
            .conn
            .execute("DELETE FROM drafts WHERE id = ?1 AND sent_on IS NULL AND message_id IS NULL", params![id])
            .map_err(|e| e.to_string())?;
        if changed == 1 { Ok(()) } else { Err(format!("draft #{id} does not exist or was already sent")) }
    }

    /// Forgets every stored reply. Requests, letters and deadlines stay.
    /// Returns how many were deleted.
    pub fn delete_all_replies(&self) -> Result<usize, String> {
        self.conn.execute("DELETE FROM replies", []).map_err(|e| e.to_string())
    }

    pub fn remove_profile_item(&self, id: i64) -> Result<(), String> {
        self.conn.execute("DELETE FROM profile WHERE id = ?1", params![id]).map(|_| ()).map_err(|e| e.to_string())
    }

    /// Companies found in the person's mailboxes (see `discover.rs`):
    /// replaces what an earlier search found in this mailbox.
    pub fn replace_found(&self, account_id: i64, hits: &[crate::discover::Hit]) -> Result<(), String> {
        let tx = self.conn.unchecked_transaction().map_err(|e| e.to_string())?;
        tx.execute("DELETE FROM found_companies WHERE account_id = ?1", params![account_id]).map_err(|e| e.to_string())?;
        tx.execute("DELETE FROM found_addresses WHERE account_id = ?1", params![account_id]).map_err(|e| e.to_string())?;
        for hit in hits {
            for (address, messages) in &hit.addresses {
                tx.execute(
                    "INSERT OR REPLACE INTO found_addresses (slug, account_id, address, messages) VALUES (?1, ?2, ?3, ?4)",
                    params![hit.slug, account_id, address, *messages as i64],
                )
                .map_err(|e| e.to_string())?;
            }
            tx.execute(
                "INSERT INTO found_companies (slug, account_id, last_seen, messages) VALUES (?1, ?2, ?3, ?4)",
                params![hit.slug, account_id, hit.last_seen.map(|d| d.to_string()), hit.messages as i64],
            )
            .map_err(|e| e.to_string())?;
        }
        tx.commit().map_err(|e| e.to_string())
    }

    /// Everything found, as (slug, account id, newest date, messages).
    pub fn found(&self) -> Result<Vec<FoundRow>, String> {
        let mut statement = self
            .conn
            .prepare("SELECT slug, account_id, last_seen, messages FROM found_companies ORDER BY last_seen DESC, slug")
            .map_err(|e| e.to_string())?;
        let rows = statement
            .query_map([], |row| {
                let seen: Option<String> = row.get(2)?;
                Ok((row.get(0)?, row.get(1)?, seen.map(date).transpose()?, row.get(3)?))
            })
            .map_err(|e| e.to_string())?;
        rows.collect::<Result<_, _>>().map_err(|e| e.to_string())
    }

    /// The addresses a company wrote from, across all mailboxes, with how
    /// many messages came from each, most first.
    pub fn found_addresses(&self, slug: &str) -> Result<Vec<(String, i64)>, String> {
        let mut statement = self
            .conn
            .prepare("SELECT address, SUM(messages) AS n FROM found_addresses WHERE slug = ?1 GROUP BY address ORDER BY n DESC, address")
            .map_err(|e| e.to_string())?;
        let rows = statement.query_map(params![slug], |row| Ok((row.get(0)?, row.get(1)?))).map_err(|e| e.to_string())?;
        rows.collect::<Result<_, _>>().map_err(|e| e.to_string())
    }

    /// Deletes everything found in the mailboxes.
    pub fn clear_found(&self) -> Result<(), String> {
        self.conn.execute("DELETE FROM found_addresses", []).map_err(|e| e.to_string())?;
        self.conn.execute("DELETE FROM found_companies", []).map(|_| ()).map_err(|e| e.to_string())
    }

    /// One setting, if it was ever set. See `settings.rs`.
    pub fn setting(&self, key: &str) -> Result<Option<String>, String> {
        match self.conn.query_row("SELECT value FROM settings WHERE key = ?1", params![key], |row| row.get(0)) {
            Ok(value) => Ok(Some(value)),
            Err(rusqlite::Error::QueryReturnedNoRows) => Ok(None),
            Err(e) => Err(e.to_string()),
        }
    }

    pub fn set_setting(&self, key: &str, value: &str) -> Result<(), String> {
        self.conn
            .execute(
                "INSERT INTO settings (key, value) VALUES (?1, ?2) ON CONFLICT(key) DO UPDATE SET value = excluded.value",
                params![key, value],
            )
            .map(|_| ())
            .map_err(|e| e.to_string())
    }

    pub fn delete_setting(&self, key: &str) -> Result<(), String> {
        self.conn.execute("DELETE FROM settings WHERE key = ?1", params![key]).map(|_| ()).map_err(|e| e.to_string())
    }

    pub fn add_request(&self, request: &NewRequest) -> Result<i64, String> {
        let message_id = bare_message_id(&request.message_id);
        if message_id.is_empty() {
            return Err("the request needs its Message-ID".to_string());
        }
        self.conn
            .execute(
                "INSERT INTO requests (company, address, kind, sent_on, message_id, subject, account_id, address_source)
                 VALUES (?1, ?2, ?3, ?4, ?5, ?6, ?7, ?8)",
                params![
                    request.company,
                    stored_address(&request.address),
                    request.kind.as_str(),
                    request.sent_on.to_string(),
                    message_id,
                    request.subject.trim(),
                    request.account_id,
                    request.address_source.trim(),
                ],
            )
            .map_err(|e| format!("could not store the request: {e}"))?;
        Ok(self.conn.last_insert_rowid())
    }

    pub fn requests(&self) -> Result<Vec<Request>, String> {
        let mut statement = self
            .conn
            .prepare(
                "SELECT id, company, address, kind, sent_on, message_id, subject, id_proof_supplied_on, account_id, address_source,
                        (SELECT d.template FROM drafts d WHERE d.message_id = requests.message_id LIMIT 1),
                        (SELECT d.by_post FROM drafts d WHERE d.message_id = requests.message_id LIMIT 1)
                 FROM requests ORDER BY sent_on, id",
            )
            .map_err(|e| e.to_string())?;
        let rows = statement
            .query_map([], |row| {
                let kind: String = row.get(3)?;
                let proof: Option<String> = row.get(7)?;
                Ok(Request {
                    id: row.get(0)?,
                    company: row.get(1)?,
                    address: row.get(2)?,
                    kind: Kind::parse(&kind).unwrap_or(Kind::Access),
                    sent_on: date(row.get(4)?)?,
                    message_id: row.get(5)?,
                    subject: row.get(6)?,
                    id_proof_supplied_on: proof.map(date).transpose()?,
                    account_id: row.get(8)?,
                    address_source: row.get(9)?,
                    template: row.get::<_, Option<String>>(10)?.unwrap_or_default(),
                    by_post: row.get::<_, Option<bool>>(11)?.unwrap_or(false),
                    thread_ids: Vec::new(),
                })
            })
            .map_err(|e| e.to_string())?;
        let mut requests: Vec<Request> = rows.collect::<Result<_, _>>().map_err(|e| e.to_string())?;
        for request in &mut requests {
            request.thread_ids = vec![request.message_id.clone()];
            for sent in self.sent_messages(request.id)? {
                if !request.thread_ids.contains(&sent.message_id) {
                    request.thread_ids.push(sent.message_id);
                }
            }
        }
        Ok(requests)
    }

    /// Records the day the person supplied the proof of identity.
    pub fn set_id_proof(&self, request_id: i64, on: NaiveDate) -> Result<(), String> {
        let changed = self
            .conn
            .execute("UPDATE requests SET id_proof_supplied_on = ?1 WHERE id = ?2", params![on.to_string(), request_id])
            .map_err(|e| e.to_string())?;
        if changed == 0 {
            return Err(format!("no request with number {request_id}"));
        }
        Ok(())
    }

    pub fn has_reply(&self, dedupe_key: &str) -> Result<bool, String> {
        self.conn
            .query_row("SELECT 1 FROM replies WHERE dedupe_key = ?1", params![dedupe_key], |_| Ok(()))
            .optional()
            .map(|found| found.is_some())
            .map_err(|e| e.to_string())
    }

    /// Stores a matched reply with the engine's label. The label starts out
    /// unconfirmed.
    #[allow(clippy::too_many_arguments)]
    pub fn add_reply(
        &self,
        request_id: i64,
        dedupe_key: &str,
        received_on: NaiveDate,
        sender: &str,
        subject: &str,
        matched_by: MatchedBy,
        classification: &Classification,
        raw: &[u8],
    ) -> Result<i64, String> {
        self.conn
            .execute(
                "INSERT INTO replies (request_id, dedupe_key, received_on, sender, subject, matched_by,
                                      status, evidence, decided_by, flags, classification, raw)
                 VALUES (?1, ?2, ?3, ?4, ?5, ?6, ?7, ?8, ?9, ?10, ?11, ?12)",
                params![
                    request_id,
                    dedupe_key,
                    received_on.to_string(),
                    sender,
                    subject,
                    matched_by.as_str(),
                    classification.status.as_str(),
                    classification.evidence,
                    decided_by_str(classification.decided_by),
                    serde_json::to_string(&classification.flags).unwrap_or_else(|_| "[]".into()),
                    serde_json::to_string(classification).map_err(|e| e.to_string())?,
                    raw,
                ],
            )
            .map_err(|e| format!("could not store the reply: {e}"))?;
        Ok(self.conn.last_insert_rowid())
    }

    /// Replies in the order they arrived. `request_id` narrows to one request.
    pub fn replies(&self, request_id: Option<i64>) -> Result<Vec<StoredReply>, String> {
        let mut statement = self
            .conn
            .prepare(
                "SELECT id, request_id, received_on, sender, subject, matched_by, status, evidence,
                        decided_by, flags, confirmed, corrected_status, classification, dedupe_key
                 FROM replies WHERE (?1 IS NULL OR request_id = ?1) ORDER BY received_on, id",
            )
            .map_err(|e| e.to_string())?;
        let rows = statement
            .query_map(params![request_id], |row| {
                let status: String = row.get(6)?;
                let decided_by: String = row.get(8)?;
                let flags: String = row.get(9)?;
                let corrected: Option<String> = row.get(11)?;
                let classification: String = row.get(12)?;
                let suggestion = serde_json::from_str::<Classification>(&classification).ok().and_then(|c| c.suggestion);
                Ok(StoredReply {
                    id: row.get(0)?,
                    request_id: row.get(1)?,
                    received_on: date(row.get(2)?)?,
                    sender: row.get(3)?,
                    subject: row.get(4)?,
                    message_id: {
                        let key: String = row.get(13)?;
                        if key.contains('|') { String::new() } else { key }
                    },
                    matched_by: row.get(5)?,
                    status: Status::parse(&status).unwrap_or(Status::Unclear),
                    evidence: row.get(7)?,
                    decided_by: parse_decided_by(&decided_by),
                    flags: serde_json::from_str(&flags).unwrap_or_default(),
                    confirmed: row.get::<_, i64>(10)? != 0,
                    corrected_status: corrected.as_deref().and_then(Status::parse),
                    suggestion,
                })
            })
            .map_err(|e| e.to_string())?;
        rows.collect::<Result<_, _>>().map_err(|e| e.to_string())
    }

    /// The reply as it was received.
    pub fn reply_raw(&self, reply_id: i64) -> Result<Vec<u8>, String> {
        self.conn
            .query_row("SELECT raw FROM replies WHERE id = ?1", params![reply_id], |row| row.get(0))
            .optional()
            .map_err(|e| e.to_string())?
            .ok_or_else(|| format!("no reply with number {reply_id}"))
    }

    /// Records that a person looked at the reply and confirmed its label,
    /// or chose another one from the fixed list.
    pub fn confirm(&self, reply_id: i64, corrected: Option<Status>) -> Result<(), String> {
        let changed = self
            .conn
            .execute(
                "UPDATE replies SET confirmed = 1, corrected_status = ?1 WHERE id = ?2",
                params![corrected.map(|s| s.as_str()), reply_id],
            )
            .map_err(|e| e.to_string())?;
        if changed == 0 {
            return Err(format!("no reply with number {reply_id}"));
        }
        Ok(())
    }
}

/// The kinds of detail the person can give about themselves.
pub const PROFILE_KINDS: [&str; 5] = ["name", "email", "address", "phone", "birthdate"];

#[derive(Debug, Clone, PartialEq, Eq, serde::Serialize)]
pub struct ProfileItem {
    pub id: i64,
    pub kind: String,
    pub value: String,
    /// The person's own note, e.g. "old address, no access any more".
    pub note: String,
}

/// A mail account as the person enters it. The password is not part of it;
/// that lives in the keychain only.
#[derive(Debug, Clone, PartialEq, Eq)]
pub struct NewAccount {
    /// Short name to refer to the account on the command line.
    pub label: String,
    /// The person's name, as it goes into letters and the From line.
    pub from_name: String,
    /// The person's postal address, as it goes into letters.
    pub postal_address: String,
    pub from_address: String,
    pub username: String,
    pub imap_host: String,
    pub imap_port: u16,
    pub smtp_host: String,
    pub smtp_port: u16,
    pub smtp_security: SmtpSecurity,
    /// True only if the person passed `--allow-remote-host`.
    pub remote_allowed: bool,
    /// Set for an account that signs in through the provider's page in the
    /// browser; its keychain entry then holds a refresh token.
    pub oauth: Option<crate::oauth::OAuthLink>,
}

#[derive(Debug, Clone, PartialEq, Eq)]
pub struct Account {
    pub id: i64,
    pub label: String,
    pub from_name: String,
    pub postal_address: String,
    pub from_address: String,
    pub username: String,
    pub imap_host: String,
    pub imap_port: u16,
    pub smtp_host: String,
    pub smtp_port: u16,
    pub smtp_security: SmtpSecurity,
    pub remote_allowed: bool,
    pub oauth: Option<crate::oauth::OAuthLink>,
}

impl Account {
    /// The name under which this account's password sits in the keychain.
    pub fn secret_key(&self) -> String {
        crate::secret::account_key(&self.username, &self.imap_host, self.imap_port)
    }

    /// False for an account that only names the sender: letters are then
    /// handed to the person's own mail program instead of being sent.
    pub fn can_connect(&self) -> bool {
        !self.imap_host.is_empty() && !self.smtp_host.is_empty()
    }

    /// True if both servers are on this machine.
    pub fn is_local(&self) -> bool {
        crate::tls::is_loopback_host(&self.imap_host) && crate::tls::is_loopback_host(&self.smtp_host)
    }
}

/// A letter that has been written from a template and not yet sent, or
/// that has been sent.
#[derive(Debug, Clone, PartialEq, Eq)]
pub struct NewDraft {
    pub account_id: i64,
    pub kind: LetterKind,
    pub language: Language,
    /// The request a reminder or ID reply belongs to.
    pub request_id: Option<i64>,
    pub company: String,
    pub to_address: String,
    pub subject: String,
    pub body: String,
    /// Which template and version the text came from.
    pub template: String,
    /// Message id this letter answers, if any.
    pub in_reply_to: Option<String>,
    pub created_on: NaiveDate,
    /// Where the recipient's address came from.
    pub address_source: String,
    /// A letter on paper (see `Draft::by_post`).
    pub by_post: bool,
}

#[derive(Debug, Clone, PartialEq, Eq)]
pub struct Draft {
    pub id: i64,
    pub account_id: i64,
    pub kind: LetterKind,
    pub language: Language,
    pub request_id: Option<i64>,
    pub company: String,
    pub to_address: String,
    pub subject: String,
    pub body: String,
    pub template: String,
    pub in_reply_to: Option<String>,
    pub created_on: NaiveDate,
    pub sent_on: Option<NaiveDate>,
    pub message_id: Option<String>,
    pub address_source: String,
    /// The profile items the person picked for this letter, by id.
    pub details: Vec<i64>,
    /// A letter on paper: `to_address` is the postal address; the letter
    /// is printed from a PDF and posted by the person, never e-mailed.
    pub by_post: bool,
}

/// One message the tool sent for a request.
#[derive(Debug, Clone, PartialEq, Eq, Serialize)]
pub struct SentMessage {
    pub kind: String,
    pub message_id: String,
    pub sent_on: NaiveDate,
    pub to_address: String,
}

/// An e-mail address is kept in lower case; a postal address (no `@`) as
/// written, line by line.
fn stored_address(address: &str) -> String {
    if address.contains('@') {
        address.trim().to_ascii_lowercase()
    } else {
        address.lines().map(str::trim).filter(|l| !l.is_empty()).collect::<Vec<_>>().join("\n")
    }
}

/// One company found in the mailboxes: slug, account id, newest date, messages.
pub type FoundRow = (String, i64, Option<NaiveDate>, i64);

impl Store {
    /// Gives mailboxes added before the person's name or address were
    /// known that name and address. A sender already set stays as it is.
    pub fn fill_empty_senders(&self, name: &str, address: &str) -> Result<usize, String> {
        self.conn
            .execute(
                "UPDATE accounts SET
                    from_name = CASE WHEN TRIM(from_name) = '' THEN ?1 ELSE from_name END,
                    postal_address = CASE WHEN TRIM(postal_address) = '' THEN ?2 ELSE postal_address END
                 WHERE TRIM(from_name) = '' OR TRIM(postal_address) = ''",
                params![name.trim(), address.trim()],
            )
            .map_err(|e| e.to_string())
    }

    /// Sets every mailbox's sender name and postal address to the person's
    /// current ones. An empty value leaves that part as it is.
    pub fn set_senders(&self, name: &str, address: &str) -> Result<usize, String> {
        self.conn
            .execute(
                "UPDATE accounts SET
                    from_name = CASE WHEN ?1 = '' THEN from_name ELSE ?1 END,
                    postal_address = CASE WHEN ?2 = '' THEN postal_address ELSE ?2 END",
                params![name.trim(), address.trim()],
            )
            .map_err(|e| e.to_string())
    }

    pub fn add_account(&self, account: &NewAccount) -> Result<i64, String> {
        if account.label.trim().is_empty() {
            return Err("the account needs a label".to_string());
        }
        self.conn
            .execute(
                "INSERT INTO accounts (label, from_name, postal_address, from_address, username,
                                       imap_host, imap_port, smtp_host, smtp_port, smtp_security, remote_allowed,
                                       oauth_provider, oauth_client_id, oauth_token_url, oauth_scopes)
                 VALUES (?1, ?2, ?3, ?4, ?5, ?6, ?7, ?8, ?9, ?10, ?11, ?12, ?13, ?14, ?15)",
                params![
                    account.label.trim(),
                    account.from_name.trim(),
                    account.postal_address.trim(),
                    account.from_address.trim().to_ascii_lowercase(),
                    account.username.trim(),
                    account.imap_host.trim().to_ascii_lowercase(),
                    account.imap_port,
                    account.smtp_host.trim().to_ascii_lowercase(),
                    account.smtp_port,
                    account.smtp_security.as_str(),
                    account.remote_allowed,
                    account.oauth.as_ref().map(|o| o.provider.as_str()).unwrap_or(""),
                    account.oauth.as_ref().map(|o| o.client_id.as_str()).unwrap_or(""),
                    account.oauth.as_ref().map(|o| o.token_url.as_str()).unwrap_or(""),
                    account.oauth.as_ref().map(|o| o.scopes.as_str()).unwrap_or(""),
                ],
            )
            .map_err(|e| format!("could not store the account: {e}"))?;
        Ok(self.conn.last_insert_rowid())
    }

    pub fn accounts(&self) -> Result<Vec<Account>, String> {
        let mut statement = self
            .conn
            .prepare(
                "SELECT id, label, from_name, postal_address, from_address, username, imap_host,
                        imap_port, smtp_host, smtp_port, smtp_security, remote_allowed,
                        oauth_provider, oauth_client_id, oauth_token_url, oauth_scopes
                 FROM accounts ORDER BY id",
            )
            .map_err(|e| e.to_string())?;
        let rows = statement
            .query_map([], |row| {
                let security: String = row.get(10)?;
                Ok(Account {
                    id: row.get(0)?,
                    label: row.get(1)?,
                    from_name: row.get(2)?,
                    postal_address: row.get(3)?,
                    from_address: row.get(4)?,
                    username: row.get(5)?,
                    imap_host: row.get(6)?,
                    imap_port: row.get(7)?,
                    smtp_host: row.get(8)?,
                    smtp_port: row.get(9)?,
                    smtp_security: SmtpSecurity::parse(&security).unwrap_or(SmtpSecurity::Tls),
                    remote_allowed: row.get::<_, i64>(11)? != 0,
                    oauth: {
                        let provider: String = row.get(12)?;
                        (!provider.is_empty())
                            .then(|| -> rusqlite::Result<crate::oauth::OAuthLink> {
                                Ok(crate::oauth::OAuthLink {
                                    provider,
                                    client_id: row.get(13)?,
                                    token_url: row.get(14)?,
                                    scopes: row.get(15)?,
                                })
                            })
                            .transpose()?
                    },
                })
            })
            .map_err(|e| e.to_string())?;
        rows.collect::<Result<_, _>>().map_err(|e| e.to_string())
    }

    pub fn account(&self, label: &str) -> Result<Account, String> {
        self.accounts()?
            .into_iter()
            .find(|a| a.label == label)
            .ok_or_else(|| format!("no account called `{label}`; see `setaright account list`"))
    }

    pub fn account_by_id(&self, id: i64) -> Result<Account, String> {
        self.accounts()?.into_iter().find(|a| a.id == id).ok_or_else(|| format!("account #{id} no longer exists"))
    }

    /// Removes an account. Returns false if drafts or sent letters refer to
    /// it; the entry is then kept as the record of what was sent, and only
    /// the reading position is forgotten.
    pub fn remove_account(&self, label: &str) -> Result<bool, String> {
        let account = self.account(label)?;
        self.conn.execute("DELETE FROM mailbox_state WHERE account_id = ?1", params![account.id]).map_err(|e| e.to_string())?;
        // What was found in this mailbox goes with it, also when the entry
        // itself is kept for the letters that refer to it.
        self.conn.execute("DELETE FROM found_companies WHERE account_id = ?1", params![account.id]).map_err(|e| e.to_string())?;
        self.conn.execute("DELETE FROM found_addresses WHERE account_id = ?1", params![account.id]).map_err(|e| e.to_string())?;
        Ok(self.conn.execute("DELETE FROM accounts WHERE id = ?1", params![account.id]).is_ok())
    }

    /// Where reading the mailbox stopped last time.
    pub fn cursor(&self, account_id: i64, mailbox: &str) -> Result<Option<Cursor>, String> {
        self.conn
            .query_row(
                "SELECT uid_validity, last_uid FROM mailbox_state WHERE account_id = ?1 AND mailbox = ?2",
                params![account_id, mailbox],
                |row| Ok(Cursor { uid_validity: row.get(0)?, last_uid: row.get(1)? }),
            )
            .optional()
            .map_err(|e| e.to_string())
    }

    pub fn set_cursor(&self, account_id: i64, mailbox: &str, cursor: Cursor) -> Result<(), String> {
        self.conn
            .execute(
                "INSERT INTO mailbox_state (account_id, mailbox, uid_validity, last_uid)
                 VALUES (?1, ?2, ?3, ?4)
                 ON CONFLICT (account_id, mailbox) DO UPDATE SET uid_validity = ?3, last_uid = ?4",
                params![account_id, mailbox, cursor.uid_validity, cursor.last_uid],
            )
            .map(|_| ())
            .map_err(|e| e.to_string())
    }

    /// Forgets where reading stopped, so the next fetch starts over.
    pub fn clear_cursor(&self, account_id: i64, mailbox: &str) -> Result<(), String> {
        self.conn
            .execute("DELETE FROM mailbox_state WHERE account_id = ?1 AND mailbox = ?2", params![account_id, mailbox])
            .map(|_| ())
            .map_err(|e| e.to_string())
    }

    pub fn add_draft(&self, draft: &NewDraft) -> Result<i64, String> {
        self.conn
            .execute(
                "INSERT INTO drafts (account_id, kind, language, request_id, company, to_address,
                                     subject, body, template, in_reply_to, created_on, address_source, by_post)
                 VALUES (?1, ?2, ?3, ?4, ?5, ?6, ?7, ?8, ?9, ?10, ?11, ?12, ?13)",
                params![
                    draft.account_id,
                    draft.kind.as_str(),
                    draft.language.as_str(),
                    draft.request_id,
                    draft.company,
                    stored_address(&draft.to_address),
                    draft.subject,
                    draft.body,
                    draft.template,
                    draft.in_reply_to,
                    draft.created_on.to_string(),
                    draft.address_source,
                    draft.by_post,
                ],
            )
            .map_err(|e| format!("could not store the draft: {e}"))?;
        Ok(self.conn.last_insert_rowid())
    }

    pub fn drafts(&self) -> Result<Vec<Draft>, String> {
        let mut statement = self
            .conn
            .prepare(
                "SELECT id, account_id, kind, language, request_id, company, to_address, subject, body,
                        template, in_reply_to, created_on, sent_on, message_id, address_source, details, by_post
                 FROM drafts ORDER BY id",
            )
            .map_err(|e| e.to_string())?;
        let rows = statement
            .query_map([], |row| {
                let kind: String = row.get(2)?;
                let language: String = row.get(3)?;
                let sent: Option<String> = row.get(12)?;
                Ok(Draft {
                    id: row.get(0)?,
                    account_id: row.get(1)?,
                    kind: LetterKind::parse(&kind).unwrap_or(LetterKind::Access),
                    language: Language::parse(&language).unwrap_or(Language::German),
                    request_id: row.get(4)?,
                    company: row.get(5)?,
                    to_address: row.get(6)?,
                    subject: row.get(7)?,
                    body: row.get(8)?,
                    template: row.get(9)?,
                    in_reply_to: row.get(10)?,
                    created_on: date(row.get(11)?)?,
                    sent_on: sent.map(date).transpose()?,
                    message_id: row.get(13)?,
                    address_source: row.get(14)?,
                    details: row.get::<_, String>(15)?.split(',').filter_map(|id| id.trim().parse().ok()).collect(),
                    by_post: row.get(16)?,
                })
            })
            .map_err(|e| e.to_string())?;
        rows.collect::<Result<_, _>>().map_err(|e| e.to_string())
    }

    pub fn draft(&self, id: i64) -> Result<Draft, String> {
        self.drafts()?.into_iter().find(|d| d.id == id).ok_or_else(|| format!("no draft with number {id}; see `setaright drafts`"))
    }

    /// Replaces the text of a draft that has not been sent.
    pub fn update_draft_text(&self, draft_id: i64, subject: &str, body: &str, template: &str) -> Result<(), String> {
        let changed = self
            .conn
            .execute(
                "UPDATE drafts SET subject = ?1, body = ?2, template = ?3 WHERE id = ?4 AND sent_on IS NULL",
                params![subject, body, template, draft_id],
            )
            .map_err(|e| e.to_string())?;
        if changed == 1 { Ok(()) } else { Err(format!("draft #{draft_id} does not exist or was already sent")) }
    }

    /// Replaces the text of a request letter together with the details it
    /// now carries. Only before it was sent or saved for a mail program.
    /// A draft written again in another language (subject, text, language
    /// and the name of the text change; the picked details stay).
    pub fn update_draft_language(
        &self,
        draft_id: i64,
        language: Language,
        subject: &str,
        body: &str,
        template: &str,
    ) -> Result<(), String> {
        let changed = self
            .conn
            .execute(
                "UPDATE drafts SET language = ?1, subject = ?2, body = ?3, template = ?4 WHERE id = ?5 AND sent_on IS NULL AND message_id IS NULL",
                params![language.as_str(), subject, body, template, draft_id],
            )
            .map_err(|e| e.to_string())?;
        if changed == 1 {
            Ok(())
        } else {
            Err(format!("draft #{draft_id} does not exist, was already sent, or was saved for your mail program"))
        }
    }

    pub fn update_draft_details(&self, draft_id: i64, body: &str, details: &[i64]) -> Result<(), String> {
        let ids = details.iter().map(|id| id.to_string()).collect::<Vec<_>>().join(",");
        let changed = self
            .conn
            .execute(
                "UPDATE drafts SET body = ?1, details = ?2 WHERE id = ?3 AND sent_on IS NULL AND message_id IS NULL",
                params![body, ids, draft_id],
            )
            .map_err(|e| e.to_string())?;
        if changed == 1 {
            Ok(())
        } else {
            Err(format!("draft #{draft_id} does not exist, was already sent, or was saved for your mail program"))
        }
    }

    /// Records that a draft went out: when, and under which message id.
    /// Remembers the Message-ID a draft was exported with, so that a letter
    /// the person sends from their own mail program can be recorded with it.
    pub fn set_draft_exported_id(&self, draft_id: i64, message_id: &str) -> Result<(), String> {
        self.conn
            .execute("UPDATE drafts SET message_id = ?1 WHERE id = ?2 AND sent_on IS NULL", params![bare_message_id(message_id), draft_id])
            .map(|_| ())
            .map_err(|e| e.to_string())
    }

    pub fn mark_draft_sent(&self, draft_id: i64, sent_on: NaiveDate, message_id: &str) -> Result<(), String> {
        self.conn
            .execute(
                "UPDATE drafts SET sent_on = ?1, message_id = ?2 WHERE id = ?3 AND sent_on IS NULL",
                params![sent_on.to_string(), bare_message_id(message_id), draft_id],
            )
            .map_err(|e| e.to_string())
            .and_then(|changed| if changed == 1 { Ok(()) } else { Err(format!("draft #{draft_id} was already sent")) })
    }

    /// Ties a draft to the request it started, once that request exists.
    pub fn set_draft_request(&self, draft_id: i64, request_id: i64) -> Result<(), String> {
        self.conn
            .execute("UPDATE drafts SET request_id = ?1 WHERE id = ?2", params![request_id, draft_id])
            .map(|_| ())
            .map_err(|e| e.to_string())
    }

    pub fn record_sent(
        &self,
        request_id: i64,
        draft_id: Option<i64>,
        kind: LetterKind,
        message_id: &str,
        sent_on: NaiveDate,
        to_address: &str,
    ) -> Result<(), String> {
        self.conn
            .execute(
                "INSERT INTO sent_messages (request_id, draft_id, kind, message_id, sent_on, to_address)
                 VALUES (?1, ?2, ?3, ?4, ?5, ?6)",
                params![request_id, draft_id, kind.as_str(), bare_message_id(message_id), sent_on.to_string(), to_address],
            )
            .map(|_| ())
            .map_err(|e| format!("could not record the sent message: {e}"))
    }

    /// Everything the tool sent for a request, oldest first.
    pub fn sent_messages(&self, request_id: i64) -> Result<Vec<SentMessage>, String> {
        let mut statement = self
            .conn
            .prepare(
                "SELECT kind, message_id, sent_on, to_address FROM sent_messages
                 WHERE request_id = ?1 ORDER BY sent_on, id",
            )
            .map_err(|e| e.to_string())?;
        let rows = statement
            .query_map(params![request_id], |row| {
                Ok(SentMessage { kind: row.get(0)?, message_id: row.get(1)?, sent_on: date(row.get(2)?)?, to_address: row.get(3)? })
            })
            .map_err(|e| e.to_string())?;
        rows.collect::<Result<_, _>>().map_err(|e| e.to_string())
    }
}

#[cfg(test)]
mod tests {
    use super::*;
    use setaright_reply::labels::Fields;

    fn request() -> NewRequest {
        NewRequest {
            company: "Nordlicht Versand GmbH".into(),
            address: "Datenschutz@nordlicht-versand.example".into(),
            kind: Kind::Access,
            sent_on: NaiveDate::from_ymd_opt(2026, 10, 1).unwrap(),
            message_id: "<req-1@example.org>".into(),
            subject: "Auskunft nach Art. 15 DSGVO".into(),
            account_id: None,
            address_source: String::new(),
        }
    }

    fn label(status: Status) -> Classification {
        Classification {
            status,
            evidence: "Wir bestätigen den Eingang.".into(),
            evidence_source: None,
            decided_by: DecidedBy::Rules,
            rule: Some("ack.eingang_bestaetigen".into()),
            fields: Fields::default(),
            flags: vec![],
            downgraded_from: None,
            downgrade_reason: None,
            suggestion: None,
        }
    }

    #[test]
    fn a_suggestion_is_stored_and_stays_open_until_the_person_decides() {
        let store = Store::in_memory();
        let request_id = store.add_request(&request()).unwrap();
        let mut proposal = label(Status::Unclear);
        proposal.evidence.clear();
        proposal.decided_by = DecidedBy::Model;
        proposal.suggestion = Some(Suggestion {
            status: Status::Deleted,
            evidence: "wiped your details".into(),
            evidence_source: setaright_reply::EvidenceSource::Body,
            backed_by_phrase: false,
        });
        let reply_id = store
            .add_reply(
                request_id,
                "m2@x.example",
                NaiveDate::from_ymd_opt(2026, 10, 3).unwrap(),
                "a@x.example",
                "Re: x",
                MatchedBy::InReplyTo,
                &proposal,
                b"raw",
            )
            .unwrap();
        let reply = &store.replies(None).unwrap()[0];
        assert_eq!(reply.effective_status(), Status::Unclear);
        assert_eq!(reply.open_suggestion().map(|s| s.status), Some(Status::Deleted));

        store.confirm(reply_id, Some(Status::Deleted)).unwrap();
        let reply = &store.replies(None).unwrap()[0];
        assert_eq!(reply.effective_status(), Status::Deleted);
        assert!(reply.open_suggestion().is_none());
    }

    #[test]
    fn requests_round_trip_and_message_ids_are_unique() {
        let store = Store::in_memory();
        let id = store.add_request(&request()).unwrap();
        let stored = store.requests().unwrap();
        assert_eq!(stored.len(), 1);
        assert_eq!(stored[0].id, id);
        assert_eq!(stored[0].message_id, "req-1@example.org");
        assert_eq!(stored[0].address, "datenschutz@nordlicht-versand.example");
        assert_eq!(stored[0].kind, Kind::Access);
        assert!(store.add_request(&request()).is_err());
    }

    #[test]
    fn replies_start_unconfirmed_and_can_be_confirmed_or_corrected() {
        let store = Store::in_memory();
        let request_id = store.add_request(&request()).unwrap();
        let day = NaiveDate::from_ymd_opt(2026, 10, 2).unwrap();
        let reply_id = store
            .add_reply(request_id, "m1@x.example", day, "a@x.example", "Re: x", MatchedBy::InReplyTo, &label(Status::Acknowledged), b"raw")
            .unwrap();
        assert!(store.has_reply("m1@x.example").unwrap());
        assert!(!store.has_reply("other").unwrap());
        let replies = store.replies(Some(request_id)).unwrap();
        assert!(!replies[0].confirmed);
        assert_eq!(replies[0].effective_status(), Status::Acknowledged);

        store.confirm(reply_id, Some(Status::IdRequested)).unwrap();
        let replies = store.replies(None).unwrap();
        assert!(replies[0].confirmed);
        assert_eq!(replies[0].status, Status::Acknowledged);
        assert_eq!(replies[0].effective_status(), Status::IdRequested);
        assert!(store.confirm(999, None).is_err());
    }

    #[test]
    fn a_mailbox_added_before_the_details_takes_them_later() {
        let store = Store::in_memory();
        let account = |label: &str, name: &str, address: &str| NewAccount {
            label: label.into(),
            from_name: name.into(),
            postal_address: address.into(),
            from_address: format!("{label}@example.org"),
            username: label.into(),
            imap_host: "127.0.0.1".into(),
            imap_port: 1,
            smtp_host: "127.0.0.1".into(),
            smtp_port: 2,
            smtp_security: SmtpSecurity::Tls,
            remote_allowed: false,
            oauth: None,
        };
        let empty = store.add_account(&account("empty", "", "")).unwrap();
        let set = store.add_account(&account("set", "Erika Beispiel", "Altweg 2")).unwrap();
        assert_eq!(store.fill_empty_senders("Erika Mustermann", "Musterweg 1\n12345 Musterstadt").unwrap(), 1);
        let filled = store.account_by_id(empty).unwrap();
        assert_eq!((filled.from_name.as_str(), filled.postal_address.as_str()), ("Erika Mustermann", "Musterweg 1\n12345 Musterstadt"));
        // A sender already set is not overwritten.
        let kept = store.account_by_id(set).unwrap();
        assert_eq!((kept.from_name.as_str(), kept.postal_address.as_str()), ("Erika Beispiel", "Altweg 2"));
    }

    #[test]
    fn companies_found_in_a_mailbox_go_when_the_mailbox_is_removed() {
        use crate::discover::Hit;
        let store = Store::in_memory();
        let account = |label: &str| NewAccount {
            label: label.into(),
            from_name: "Erika Mustermann".into(),
            postal_address: String::new(),
            from_address: format!("{label}@example.org"),
            username: label.into(),
            imap_host: "127.0.0.1".into(),
            imap_port: 1,
            smtp_host: "127.0.0.1".into(),
            smtp_port: 2,
            smtp_security: SmtpSecurity::Tls,
            remote_allowed: false,
            oauth: None,
        };
        let a = store.add_account(&account("a")).unwrap();
        let b = store.add_account(&account("b")).unwrap();
        let hit = |slug: &str| Hit {
            slug: slug.into(),
            last_seen: NaiveDate::from_ymd_opt(2026, 11, 1),
            messages: 2,
            addresses: vec![(format!("news@{slug}.example"), 2)],
        };
        store.replace_found(a, &[hit("shop"), hit("bank")]).unwrap();
        store.replace_found(b, &[hit("shop")]).unwrap();
        assert_eq!(store.found().unwrap().len(), 3);
        assert_eq!(store.found_addresses("shop").unwrap(), vec![("news@shop.example".to_string(), 4)]);
        // Removed outright: its rows go (the foreign key cascades).
        assert!(store.remove_account("a").unwrap());
        assert_eq!(store.found().unwrap().iter().map(|f| f.1).collect::<Vec<_>>(), vec![b]);
        assert_eq!(store.found_addresses("bank").unwrap(), vec![]);
        // Kept because a letter refers to it: its rows go all the same.
        store
            .add_draft(&NewDraft {
                account_id: b,
                kind: LetterKind::Access,
                language: Language::German,
                request_id: None,
                company: "Shop".into(),
                to_address: "ds@shop.example".into(),
                subject: "Auskunft".into(),
                body: "Text".into(),
                template: "access-de-v1".into(),
                in_reply_to: None,
                created_on: NaiveDate::from_ymd_opt(2026, 11, 2).unwrap(),
                address_source: String::new(),
                by_post: false,
            })
            .unwrap();
        assert!(!store.remove_account("b").unwrap());
        assert!(store.found().unwrap().is_empty());
        store.replace_found(b, &[hit("shop")]).unwrap();
        store.clear_found().unwrap();
        assert!(store.found().unwrap().is_empty());
    }

    #[test]
    fn id_proof_date_is_stored() {
        let store = Store::in_memory();
        let id = store.add_request(&request()).unwrap();
        let day = NaiveDate::from_ymd_opt(2026, 10, 12).unwrap();
        store.set_id_proof(id, day).unwrap();
        assert_eq!(store.requests().unwrap()[0].id_proof_supplied_on, Some(day));
        assert!(store.set_id_proof(42, day).is_err());
    }
}
