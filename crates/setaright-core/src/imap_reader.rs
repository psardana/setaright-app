// SPDX-License-Identifier: GPL-3.0-or-later
//! Reads new messages from a mailbox over IMAP without changing anything.
//!
//! Read-only is enforced by what this file sends. The mailbox is opened with
//! `EXAMINE` (the read-only form of `SELECT`); messages are found with
//! `UID SEARCH` and fetched with `BODY.PEEK[...]`, which does not set the
//! `\Seen` flag. Those are the only mailbox commands in this file: no
//! `SELECT`, `STORE`, `COPY`, `MOVE`, `EXPUNGE`, `APPEND`, `DELETE`. The test
//! server records every command it receives and the tests check that list.
//!
//! The connection is always TLS, with the certificate checked (see `tls.rs`).
//! Protocol handling is the `async-imap` crate, the IMAP library of the
//! Delta Chat project; this file only decides which commands are sent.
//!
//! Reading is incremental: the caller passes the mailbox's `UIDVALIDITY` and
//! the highest UID seen last time, and only messages above it are looked
//! at. Headers come first; a full message is fetched only when its headers
//! say it may belong to a stored request.

use crate::secret::Secret;
use crate::tls;
use chrono::{Datelike, NaiveDate};
use futures_util::TryStreamExt;
use setaright_reply::Email;
use std::path::Path;
use std::time::Duration;

pub struct ImapTarget<'a> {
    pub host: &'a str,
    pub port: u16,
    pub username: &'a str,
    pub mailbox: &'a str,
    /// True only if the person lifted the this-machine-only guard for the
    /// account.
    pub remote_allowed: bool,
    /// Certificate authority of the local test servers; refused for any
    /// host but this machine.
    pub local_test_ca: Option<&'a Path>,
    /// True if the secret is an OAuth access token (login with XOAUTH2),
    /// false if it is a password (LOGIN).
    pub bearer: bool,
}

/// The SASL XOAUTH2 answer: user and access token, nothing else.
struct XOAuth2<'a> {
    user: &'a str,
    token: &'a str,
}

impl async_imap::Authenticator for XOAuth2<'_> {
    type Response = String;
    fn process(&mut self, _challenge: &[u8]) -> String {
        format!("user={}\x01auth=Bearer {}\x01\x01", self.user, self.token)
    }
}

/// Where reading stopped last time.
#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub struct Cursor {
    pub uid_validity: u32,
    pub last_uid: u32,
}

#[derive(Debug, Default)]
pub struct NewMail {
    /// The cursor to store for next time.
    pub cursor: Option<Cursor>,
    /// True if the server's `UIDVALIDITY` differed from the stored one, so
    /// the mailbox was read from the start.
    pub restarted: bool,
    /// How many new messages had their headers looked at.
    pub headers_seen: usize,
    /// Full messages whose headers passed `wanted`.
    pub messages: Vec<Vec<u8>>,
}

const MONTHS: [&str; 12] = ["Jan", "Feb", "Mar", "Apr", "May", "Jun", "Jul", "Aug", "Sep", "Oct", "Nov", "Dec"];

fn imap_date(date: NaiveDate) -> String {
    format!("{}-{}-{}", date.day(), MONTHS[date.month0() as usize], date.year())
}

fn uid_list(uids: &[u32]) -> String {
    uids.iter().map(u32::to_string).collect::<Vec<_>>().join(",")
}

/// Logs in and out again, reading nothing. For checking a new account.
pub fn check_login(target: &ImapTarget<'_>, password: &Secret) -> Result<(), String> {
    tls::check_host_allowed(target.host, target.remote_allowed)?;
    let config = tls::client_config(target.host, target.local_test_ca)?;
    let server_name = tls::server_name(target.host)?;
    let runtime = tokio::runtime::Builder::new_current_thread().enable_all().build().map_err(|e| e.to_string())?;
    let work = async {
        let address = (target.host.trim_matches(['[', ']']), target.port);
        let tcp =
            tokio::net::TcpStream::connect(address).await.map_err(|e| format!("could not reach {}:{}: {e}", target.host, target.port))?;
        let stream = tokio_rustls::TlsConnector::from(config)
            .connect(server_name, tcp)
            .await
            .map_err(|e| format!("TLS with {} failed: {e}", target.host))?;
        let mut client = async_imap::Client::new(stream);
        client
            .read_response()
            .await
            .map_err(|e| format!("no IMAP greeting: {e}"))?
            .ok_or_else(|| "the server closed the connection before greeting".to_string())?;
        let mut session = if target.bearer {
            client
                .authenticate("XOAUTH2", XOAuth2 { user: target.username, token: password.expose() })
                .await
                .map_err(|(e, _)| format!("reading: sign-in refused: {e}"))?
        } else {
            client.login(target.username, password.expose()).await.map_err(|(e, _)| format!("reading: login refused: {e}"))?
        };
        let _ = session.logout().await;
        Ok(())
    };
    runtime.block_on(async {
        tokio::time::timeout(Duration::from_secs(60), work).await.map_err(|_| "the mailbox did not answer in time".to_string())?
    })
}

/// Reads what is new. `since` limits the search to messages from that day
/// on; `wanted` sees a message's headers and says whether to fetch it whole.
pub fn read_new(
    target: &ImapTarget<'_>,
    password: &Secret,
    previous: Option<Cursor>,
    since: Option<NaiveDate>,
    wanted: impl Fn(&Email) -> bool,
) -> Result<NewMail, String> {
    tls::check_host_allowed(target.host, target.remote_allowed)?;
    let config = tls::client_config(target.host, target.local_test_ca)?;
    let server_name = tls::server_name(target.host)?;
    let runtime = tokio::runtime::Builder::new_current_thread().enable_all().build().map_err(|e| e.to_string())?;

    let work = async {
        let address = (target.host.trim_matches(['[', ']']), target.port);
        let tcp =
            tokio::net::TcpStream::connect(address).await.map_err(|e| format!("could not reach {}:{}: {e}", target.host, target.port))?;
        let stream = tokio_rustls::TlsConnector::from(config)
            .connect(server_name, tcp)
            .await
            .map_err(|e| format!("TLS with {} failed: {e}", target.host))?;

        let mut client = async_imap::Client::new(stream);
        client
            .read_response()
            .await
            .map_err(|e| format!("no IMAP greeting: {e}"))?
            .ok_or_else(|| "the server closed the connection before greeting".to_string())?;
        let mut session = if target.bearer {
            client
                .authenticate("XOAUTH2", XOAuth2 { user: target.username, token: password.expose() })
                .await
                .map_err(|(e, _)| format!("sign-in refused: {e}"))?
        } else {
            client.login(target.username, password.expose()).await.map_err(|(e, _)| format!("login refused: {e}"))?
        };

        let result: Result<NewMail, String> = async {
            let mailbox = session.examine(target.mailbox).await.map_err(|e| format!("could not open {} read-only: {e}", target.mailbox))?;
            let uid_validity = mailbox.uid_validity.ok_or_else(|| "the server did not report UIDVALIDITY".to_string())?;
            let restarted = previous.is_some_and(|c| c.uid_validity != uid_validity);
            let last_uid = match previous {
                Some(cursor) if cursor.uid_validity == uid_validity => cursor.last_uid,
                _ => 0,
            };
            let mut mail = NewMail { cursor: Some(Cursor { uid_validity, last_uid }), restarted, ..NewMail::default() };
            // Nothing above the last UID: done without a search.
            if mailbox.uid_next.is_some_and(|next| next <= last_uid + 1) {
                return Ok(mail);
            }

            let mut query = format!("UID {}:*", last_uid + 1);
            if let Some(since) = since {
                query.push_str(&format!(" SINCE {}", imap_date(since)));
            }
            let found = session.uid_search(&query).await.map_err(|e| format!("search failed: {e}"))?;
            // `n:*` also names the highest message when n is above it.
            let mut uids: Vec<u32> = found.into_iter().filter(|uid| *uid > last_uid).collect();
            uids.sort_unstable();

            let mut candidates = Vec::new();
            for chunk in uids.chunks(200) {
                let fetched: Vec<_> = session
                    .uid_fetch(uid_list(chunk), "(UID BODY.PEEK[HEADER])")
                    .await
                    .map_err(|e| format!("could not fetch headers: {e}"))?
                    .try_collect()
                    .await
                    .map_err(|e| format!("could not fetch headers: {e}"))?;
                for message in &fetched {
                    let (Some(uid), Some(header)) = (message.uid, message.header()) else {
                        continue;
                    };
                    mail.headers_seen += 1;
                    if wanted(&Email::parse(header)) {
                        candidates.push(uid);
                    }
                }
            }
            for chunk in candidates.chunks(20) {
                let fetched: Vec<_> = session
                    .uid_fetch(uid_list(chunk), "(UID BODY.PEEK[])")
                    .await
                    .map_err(|e| format!("could not fetch messages: {e}"))?
                    .try_collect()
                    .await
                    .map_err(|e| format!("could not fetch messages: {e}"))?;
                for message in &fetched {
                    if let Some(body) = message.body() {
                        mail.messages.push(body.to_vec());
                    }
                }
            }

            // Next time start above everything that exists now, also above
            // messages the date limit skipped.
            let highest = uids
                .last()
                .copied()
                .into_iter()
                .chain(mailbox.uid_next.map(|next| next.saturating_sub(1)))
                .max()
                .unwrap_or(last_uid)
                .max(last_uid);
            mail.cursor = Some(Cursor { uid_validity, last_uid: highest });
            Ok(mail)
        }
        .await;
        let _ = session.logout().await;
        result
    };

    runtime.block_on(async {
        tokio::time::timeout(Duration::from_secs(180), work).await.map_err(|_| "the mailbox did not answer in time".to_string())?
    })
}

/// The fetch item for finding companies: the `From` and `Date` header
/// fields and nothing else, without marking anything as read.
pub const SENDERS_ONLY: &str = "(UID BODY.PEEK[HEADER.FIELDS (FROM DATE)])";

/// Sender address and date of every message in the mailbox (from `since`
/// on, if given). Only the `From` and `Date` fields are fetched: no subject,
/// no other header, no text. Read-only like everything in this file.
pub fn senders(target: &ImapTarget<'_>, password: &Secret, since: Option<NaiveDate>) -> Result<Vec<(String, Option<NaiveDate>)>, String> {
    tls::check_host_allowed(target.host, target.remote_allowed)?;
    let config = tls::client_config(target.host, target.local_test_ca)?;
    let server_name = tls::server_name(target.host)?;
    let runtime = tokio::runtime::Builder::new_current_thread().enable_all().build().map_err(|e| e.to_string())?;
    let work = async {
        let address = (target.host.trim_matches(['[', ']']), target.port);
        let tcp =
            tokio::net::TcpStream::connect(address).await.map_err(|e| format!("could not reach {}:{}: {e}", target.host, target.port))?;
        let stream = tokio_rustls::TlsConnector::from(config)
            .connect(server_name, tcp)
            .await
            .map_err(|e| format!("TLS with {} failed: {e}", target.host))?;
        let mut client = async_imap::Client::new(stream);
        client
            .read_response()
            .await
            .map_err(|e| format!("no IMAP greeting: {e}"))?
            .ok_or_else(|| "the server closed the connection before greeting".to_string())?;
        let mut session = if target.bearer {
            client
                .authenticate("XOAUTH2", XOAuth2 { user: target.username, token: password.expose() })
                .await
                .map_err(|(e, _)| format!("sign-in refused: {e}"))?
        } else {
            client.login(target.username, password.expose()).await.map_err(|(e, _)| format!("login refused: {e}"))?
        };
        let result: Result<Vec<(String, Option<NaiveDate>)>, String> = async {
            session.examine(target.mailbox).await.map_err(|e| format!("could not open {} read-only: {e}", target.mailbox))?;
            let query = match since {
                Some(since) => format!("SINCE {}", imap_date(since)),
                None => "ALL".to_string(),
            };
            let mut uids: Vec<u32> = session.uid_search(&query).await.map_err(|e| format!("search failed: {e}"))?.into_iter().collect();
            uids.sort_unstable();
            let mut out = Vec::with_capacity(uids.len());
            for chunk in uids.chunks(500) {
                let fetched: Vec<_> = session
                    .uid_fetch(uid_list(chunk), SENDERS_ONLY)
                    .await
                    .map_err(|e| format!("could not fetch senders: {e}"))?
                    .try_collect()
                    .await
                    .map_err(|e| format!("could not fetch senders: {e}"))?;
                for message in &fetched {
                    if let Some(fields) = message.header() {
                        let email = Email::parse(fields);
                        if !email.from_address.is_empty() {
                            out.push((email.from_address, email.date));
                        }
                    }
                }
            }
            Ok(out)
        }
        .await;
        let _ = session.logout().await;
        result
    };
    runtime.block_on(async {
        tokio::time::timeout(Duration::from_secs(900), work).await.map_err(|_| "the mailbox did not answer in time".to_string())?
    })
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn imap_dates_and_uid_lists() {
        assert_eq!(imap_date(NaiveDate::from_ymd_opt(2026, 10, 1).unwrap()), "1-Oct-2026");
        assert_eq!(imap_date(NaiveDate::from_ymd_opt(2027, 1, 20).unwrap()), "20-Jan-2027");
        assert_eq!(uid_list(&[101, 102, 110]), "101,102,110");
    }

    #[test]
    fn a_remote_host_is_refused_before_any_connection() {
        let target = ImapTarget {
            host: "imap.example.com",
            port: 993,
            username: "someone",
            mailbox: "INBOX",
            remote_allowed: false,
            local_test_ca: None,
            bearer: false,
        };
        let error = read_new(&target, &Secret::new("x".into()), None, None, |_| true).unwrap_err();
        assert!(error.contains("--allow-remote-host"), "{error}");
    }
}
