// SPDX-License-Identifier: GPL-3.0-or-later
//! Helpers shared by the tests of this crate and of the command-line
//! program: throwaway mail servers on this machine and a dummy password.

use crate::imap_reader::ImapTarget;
use crate::providers::SmtpSecurity;
use crate::secret::{MemorySecrets, Secret, SecretStore};
use crate::store::{Account, NewAccount, Store};
use crate::test_servers::{TestServerConfig, TestServers};
use chrono::NaiveDate;
use std::path::{Path, PathBuf};

pub const DUMMY: &str = "dummy-password-for-the-test-servers";
pub const ACCESS_TOKEN: &str = "test-access-token-not-a-real-one";
pub const CLIENT_ID: &str = "00000000-test-client-id";

pub fn d(y: i32, m: u32, day: u32) -> NaiveDate {
    NaiveDate::from_ymd_opt(y, m, day).unwrap()
}

pub struct Bench {
    pub dir: PathBuf,
    pub servers: TestServers,
    pub ca: PathBuf,
}

impl Bench {
    /// A fresh folder, a fresh pair of servers and their certificate authority.
    pub fn new(name: &str, uid_validity: u32) -> Bench {
        let dir = std::env::temp_dir().join(format!("setaright-flow-{}-{name}", std::process::id()));
        let _ = std::fs::remove_dir_all(&dir);
        std::fs::create_dir_all(dir.join("inbox")).unwrap();
        let servers = TestServers::start(TestServerConfig {
            mailbox: dir.join("inbox"),
            outbox: dir.join("outbox"),
            username: "tester".into(),
            password: DUMMY.into(),
            uid_validity,
            imap_port: None,
            smtp_port: None,
            verbose: false,
            bearer_token: Some(ACCESS_TOKEN.into()),
        })
        .unwrap();
        let ca = dir.join("ca.pem");
        std::fs::write(&ca, &servers.ca_pem).unwrap();
        Bench { dir, servers, ca }
    }

    pub fn drop_mail(&self, name: &str, text: &str) {
        std::fs::write(self.dir.join("inbox").join(name), text).unwrap();
    }

    pub fn copy_test_mailbox(&self) {
        let source = Path::new(env!("CARGO_MANIFEST_DIR")).join("../../testset/mailbox");
        for entry in std::fs::read_dir(source).unwrap().flatten() {
            if entry.path().extension().is_some_and(|e| e == "eml") {
                std::fs::copy(entry.path(), self.dir.join("inbox").join(entry.file_name())).unwrap();
            }
        }
    }

    pub fn sent_files(&self) -> Vec<String> {
        let mut files: Vec<PathBuf> = std::fs::read_dir(self.dir.join("outbox")).unwrap().flatten().map(|e| e.path()).collect();
        files.sort();
        files.iter().map(|p| std::fs::read_to_string(p).unwrap()).collect()
    }

    pub fn target(&self) -> ImapTarget<'_> {
        ImapTarget {
            host: "127.0.0.1",
            port: self.servers.imap_port,
            username: "tester",
            mailbox: "INBOX",
            remote_allowed: false,
            local_test_ca: Some(&self.ca),
            bearer: false,
        }
    }

    pub fn account(&self, store: &Store, secrets: &MemorySecrets) -> Account {
        store
            .add_account(&NewAccount {
                label: "test".into(),
                from_name: "Erika Mustermann".into(),
                postal_address: "Musterweg 1\n00000 Musterstadt".into(),
                from_address: "erika.mustermann@example.org".into(),
                username: "tester".into(),
                imap_host: "127.0.0.1".into(),
                imap_port: self.servers.imap_port,
                smtp_host: "127.0.0.1".into(),
                smtp_port: self.servers.smtp_port,
                smtp_security: SmtpSecurity::Tls,
                remote_allowed: false,
                oauth: None,
            })
            .unwrap();
        let account = store.account("test").unwrap();
        secrets.set(&account.secret_key(), &Secret::new(DUMMY.into())).unwrap();
        account
    }

    pub fn imap_commands(&self) -> Vec<String> {
        self.servers
            .commands()
            .into_iter()
            // "connection ended" is the server's note about a client that
            // gave up, not a command; it can arrive at any moment.
            .filter(|c| c.starts_with("IMAP ") && !c.contains("connection ended"))
            .collect()
    }
}

impl Drop for Bench {
    fn drop(&mut self) {
        let _ = std::fs::remove_dir_all(&self.dir);
    }
}

/// Plays the browser for a sign-in at the stand-in sign-in server: opens
/// the sign-in address and follows the redirect back to the listener on
/// this machine.
pub fn play_browser(address: &str) -> Result<(), String> {
    use std::io::{Read, Write};
    let get = |url: &str| -> Result<String, String> {
        let parsed = url::Url::parse(url).map_err(|e| e.to_string())?;
        let target = match parsed.query() {
            Some(q) => format!("{}?{q}", parsed.path()),
            None => parsed.path().to_string(),
        };
        let host = parsed.host_str().unwrap_or("").to_string();
        let host = if host == "localhost" { "127.0.0.1".to_string() } else { host };
        let mut tcp = std::net::TcpStream::connect((host.as_str(), parsed.port().unwrap_or(80))).map_err(|e| e.to_string())?;
        write!(tcp, "GET {target} HTTP/1.1\r\nHost: {host}\r\nConnection: close\r\n\r\n").map_err(|e| e.to_string())?;
        let mut text = String::new();
        tcp.read_to_string(&mut text).map_err(|e| e.to_string())?;
        Ok(text)
    };
    let answer = get(address)?;
    let location = answer.lines().find_map(|l| l.strip_prefix("Location: ")).ok_or_else(|| format!("no redirect: {answer}"))?.to_string();
    get(&location).map(|_| ())
}
