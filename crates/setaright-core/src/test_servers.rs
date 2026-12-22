// SPDX-License-Identifier: GPL-3.0-or-later
//! Throwaway IMAP and SMTP servers for tests and demos. Both run on
//! 127.0.0.1 only, speak TLS with a certificate made on the spot, and record
//! every command they receive so a test can check what the tool really sent.
//!
//! - The IMAP server serves the `.eml` files of one folder as INBOX. It is
//!   read-only: it refuses `SELECT`, any fetch that would mark a message as
//!   read, and every command that changes a mailbox. It re-reads the folder
//!   each time the mailbox is opened, so a file dropped in later shows up as
//!   new mail with a higher UID.
//! - The SMTP server accepts mail after login and writes it to a folder. It
//!   never passes anything on.
//!
//! Both speak just enough of their protocol for this tool. They were written
//! for this prototype by the same author as the code they test.

use crate::tls::LocalTestIdentity;
use rustls::{ServerConnection, StreamOwned};
use setaright_reply::Email;
use std::io::{self, Read, Write};
use std::net::{TcpListener, TcpStream};
use std::path::{Path, PathBuf};
use std::sync::{Arc, Mutex};

type Tls = StreamOwned<ServerConnection, TcpStream>;

pub struct TestServerConfig {
    /// Folder whose `.eml` files are the INBOX, in name order.
    pub mailbox: PathBuf,
    /// Folder where the SMTP server writes what it receives.
    pub outbox: PathBuf,
    pub username: String,
    pub password: String,
    pub uid_validity: u32,
    pub imap_port: Option<u16>,
    pub smtp_port: Option<u16>,
    /// Print each command as it arrives.
    pub verbose: bool,
    /// An OAuth access token the servers accept with XOAUTH2, in place of
    /// the password. `None`: XOAUTH2 is refused.
    pub bearer_token: Option<String>,
}

pub struct TestServers {
    pub imap_port: u16,
    /// SMTP with TLS from the first byte.
    pub smtp_port: u16,
    /// SMTP that starts in plain text and requires STARTTLS before login.
    pub smtp_starttls_port: u16,
    /// Certificate authority the servers' certificate is signed by, as PEM.
    pub ca_pem: String,
    #[cfg_attr(not(any(test, feature = "test-support")), allow(dead_code))]
    log: Arc<Mutex<Vec<String>>>,
}

struct Shared {
    config: TestServerConfig,
    log: Arc<Mutex<Vec<String>>>,
}

impl Shared {
    fn record(&self, line: String) {
        if self.config.verbose {
            println!("  received: {line}");
        }
        self.log.lock().unwrap().push(line);
    }
}

/// UIDs start here so that a UID is never equal to a sequence number.
const UID_OFFSET: u32 = 100;

impl TestServers {
    /// Binds both servers on 127.0.0.1 and serves in background threads
    /// until the process ends.
    pub fn start(config: TestServerConfig) -> Result<TestServers, String> {
        let identity = LocalTestIdentity::generate()?;
        let imap = TcpListener::bind(("127.0.0.1", config.imap_port.unwrap_or(0))).map_err(|e| format!("IMAP test server: {e}"))?;
        let smtp = TcpListener::bind(("127.0.0.1", config.smtp_port.unwrap_or(0))).map_err(|e| format!("SMTP test server: {e}"))?;
        let ports = |l: &TcpListener| l.local_addr().map(|a| a.port()).map_err(|e| e.to_string());
        let (imap_port, smtp_port) = (ports(&imap)?, ports(&smtp)?);
        let starttls = TcpListener::bind(("127.0.0.1", 0)).map_err(|e| format!("SMTP STARTTLS test server: {e}"))?;
        let smtp_starttls_port = ports(&starttls)?;
        std::fs::create_dir_all(&config.outbox).map_err(|e| e.to_string())?;

        let log = Arc::new(Mutex::new(Vec::new()));
        let shared = Arc::new(Shared { config, log: Arc::clone(&log) });
        for (listener, is_imap) in [(imap, true), (smtp, false)] {
            let shared = Arc::clone(&shared);
            let tls_config = Arc::clone(&identity.server_config);
            std::thread::spawn(move || {
                for tcp in listener.incoming().flatten() {
                    let shared = Arc::clone(&shared);
                    let tls_config = Arc::clone(&tls_config);
                    std::thread::spawn(move || {
                        let Ok(connection) = ServerConnection::new(tls_config) else {
                            return;
                        };
                        let stream = StreamOwned::new(connection, tcp);
                        let result = if is_imap { serve_imap(stream, &shared) } else { serve_smtp(stream, &shared) };
                        if let Err(error) = result {
                            // A client that gives up on the certificate ends here.
                            shared.record(format!("{} connection ended: {error}", if is_imap { "IMAP" } else { "SMTP" }));
                        }
                    });
                }
            });
        }
        {
            let shared = Arc::clone(&shared);
            let tls_config = Arc::clone(&identity.server_config);
            std::thread::spawn(move || {
                for tcp in starttls.incoming().flatten() {
                    let shared = Arc::clone(&shared);
                    let tls_config = Arc::clone(&tls_config);
                    std::thread::spawn(move || {
                        if let Err(error) = serve_smtp_starttls(tcp, tls_config, &shared) {
                            shared.record(format!("SMTP connection ended: {error}"));
                        }
                    });
                }
            });
        }
        Ok(TestServers { imap_port, smtp_port, smtp_starttls_port, ca_pem: identity.ca_pem, log })
    }

    /// Every command received so far, passwords left out.
    #[cfg(any(test, feature = "test-support"))]
    pub fn commands(&self) -> Vec<String> {
        self.log.lock().unwrap().clone()
    }
}

fn read_line(stream: &mut Tls) -> io::Result<Option<String>> {
    let mut bytes = Vec::new();
    let mut byte = [0u8; 1];
    loop {
        match stream.read(&mut byte) {
            Ok(0) => {
                return Ok((!bytes.is_empty()).then(|| String::from_utf8_lossy(&bytes).into_owned()));
            }
            Ok(_) => {
                if byte[0] == b'\n' {
                    let text = String::from_utf8_lossy(&bytes);
                    return Ok(Some(text.trim_end_matches('\r').to_string()));
                }
                bytes.push(byte[0]);
            }
            Err(e) if e.kind() == io::ErrorKind::UnexpectedEof => return Ok(None),
            Err(e) => return Err(e),
        }
    }
}

fn send(stream: &mut Tls, text: &str) -> io::Result<()> {
    stream.write_all(text.as_bytes())?;
    stream.flush()
}

/// Splits IMAP arguments: quoted strings (with backslash escapes),
/// parenthesised lists and atoms.
/// The `From` and `Date` fields of a header, with their folded lines,
/// followed by the empty line that ends a header.
fn from_and_date(header: &[u8]) -> Vec<u8> {
    let text = String::from_utf8_lossy(header);
    let mut out = String::new();
    let mut keep = false;
    for line in text.split_inclusive('\n') {
        if line.starts_with(' ') || line.starts_with('\t') {
            if keep {
                out.push_str(line);
            }
            continue;
        }
        let name = line.split(':').next().unwrap_or("").trim().to_ascii_lowercase();
        keep = name == "from" || name == "date";
        if keep {
            out.push_str(line);
        }
    }
    out.push_str("\r\n");
    out.into_bytes()
}

fn arguments(text: &str) -> Vec<String> {
    let mut out = Vec::new();
    let mut chars = text.trim().chars().peekable();
    while let Some(&c) = chars.peek() {
        if c == ' ' {
            chars.next();
        } else if c == '"' {
            chars.next();
            let mut value = String::new();
            while let Some(c) = chars.next() {
                match c {
                    '\\' => value.extend(chars.next()),
                    '"' => break,
                    _ => value.push(c),
                }
            }
            out.push(value);
        } else if c == '(' {
            let mut value = String::new();
            for c in chars.by_ref() {
                value.push(c);
                if c == ')' {
                    break;
                }
            }
            out.push(value);
        } else {
            let mut value = String::new();
            while let Some(&c) = chars.peek() {
                if c == ' ' {
                    break;
                }
                value.push(c);
                chars.next();
            }
            out.push(value);
        }
    }
    out
}

/// UIDs named by a set such as `101:*`, `103`, `101:102,105`. As in IMAP,
/// `*` is the highest UID, so `200:*` still names the last message.
fn uid_set(set: &str, uids: &[u32]) -> Vec<u32> {
    let Some(&max) = uids.iter().max() else {
        return Vec::new();
    };
    let mut out = Vec::new();
    for part in set.split(',') {
        let bound = |s: &str| match s {
            "*" => Some(max),
            other => other.parse::<u32>().ok(),
        };
        let (from, to) = match part.split_once(':') {
            Some((a, b)) => (bound(a), bound(b)),
            None => (bound(part), bound(part)),
        };
        if let (Some(a), Some(b)) = (from, to) {
            let (low, high) = (a.min(b), a.max(b));
            for &uid in uids {
                if uid >= low && uid <= high && !out.contains(&uid) {
                    out.push(uid);
                }
            }
        }
    }
    out.sort_unstable();
    out
}

fn header_of(message: &[u8]) -> &[u8] {
    let find = |needle: &[u8]| message.windows(needle.len()).position(|w| w == needle);
    match (find(b"\r\n\r\n"), find(b"\n\n")) {
        (Some(a), Some(b)) if a < b => &message[..a + 4],
        (_, Some(b)) => &message[..b + 2],
        (Some(a), None) => &message[..a + 4],
        (None, None) => message,
    }
}

fn load_mailbox(folder: &Path) -> Vec<(u32, Vec<u8>)> {
    let mut paths: Vec<PathBuf> = std::fs::read_dir(folder)
        .into_iter()
        .flatten()
        .flatten()
        .map(|entry| entry.path())
        .filter(|path| path.extension().is_some_and(|e| e.eq_ignore_ascii_case("eml")))
        .collect();
    paths.sort();
    paths
        .iter()
        .enumerate()
        .filter_map(|(index, path)| std::fs::read(path).ok().map(|bytes| (UID_OFFSET + index as u32 + 1, bytes)))
        .collect()
}

const MONTHS: [&str; 12] = ["jan", "feb", "mar", "apr", "may", "jun", "jul", "aug", "sep", "oct", "nov", "dec"];

/// An IMAP date such as `1-Oct-2026`.
fn imap_date(text: &str) -> Option<chrono::NaiveDate> {
    let mut parts = text.trim_matches('"').split('-');
    let day = parts.next()?.parse().ok()?;
    let month_name = parts.next()?.to_ascii_lowercase();
    let month = MONTHS.iter().position(|m| *m == month_name)? as u32 + 1;
    let year = parts.next()?.parse().ok()?;
    chrono::NaiveDate::from_ymd_opt(year, month, day)
}

fn serve_imap(mut stream: Tls, shared: &Shared) -> io::Result<()> {
    send(&mut stream, "* OK [CAPABILITY IMAP4rev1] Setaright test mailbox ready, read-only\r\n")?;
    let mut logged_in = false;
    let mut mailbox: Option<Vec<(u32, Vec<u8>)>> = None;
    while let Some(line) = read_line(&mut stream)? {
        let (tag, rest) = line.split_once(' ').unwrap_or((line.as_str(), ""));
        let (command, args) = rest.split_once(' ').unwrap_or((rest, ""));
        let mut command = command.to_ascii_uppercase();
        let mut args = args.to_string();
        if command == "UID" {
            let (sub, sub_args) = args.split_once(' ').unwrap_or((args.as_str(), ""));
            command = format!("UID {}", sub.to_ascii_uppercase());
            args = sub_args.to_string();
        }
        if command == "LOGIN" {
            let user = arguments(&args).into_iter().next().unwrap_or_default();
            shared.record(format!("IMAP LOGIN {user} ***"));
        } else if command == "AUTHENTICATE" {
            shared.record(format!("IMAP AUTHENTICATE {} ***", args.split(' ').next().unwrap_or("").to_ascii_uppercase()));
        } else {
            shared.record(format!("IMAP {command} {args}").trim_end().to_string());
        }

        let reply = |stream: &mut Tls, text: &str| send(stream, &format!("{tag} {text}\r\n"));
        match command.as_str() {
            "CAPABILITY" => {
                send(&mut stream, "* CAPABILITY IMAP4rev1\r\n")?;
                reply(&mut stream, "OK CAPABILITY completed")?;
            }
            "NOOP" => reply(&mut stream, "OK NOOP completed")?,
            "LOGOUT" => {
                send(&mut stream, "* BYE Setaright test mailbox closing\r\n")?;
                reply(&mut stream, "OK LOGOUT completed")?;
                return Ok(());
            }
            "AUTHENTICATE" => {
                let mechanism = args.split(' ').next().unwrap_or("").to_ascii_uppercase();
                if mechanism != "XOAUTH2" {
                    reply(&mut stream, "NO unsupported mechanism")?;
                    continue;
                }
                send(&mut stream, "+ \r\n")?;
                let answer = read_line(&mut stream)?.unwrap_or_default();
                if xoauth2_ok(&answer, shared) {
                    logged_in = true;
                    reply(&mut stream, "OK AUTHENTICATE completed")?;
                } else {
                    reply(&mut stream, "NO AUTHENTICATE failed")?;
                }
            }
            "LOGIN" => {
                let given = arguments(&args);
                if given.len() == 2 && given[0] == shared.config.username && given[1] == shared.config.password {
                    logged_in = true;
                    reply(&mut stream, "OK LOGIN completed")?;
                } else {
                    reply(&mut stream, "NO LOGIN failed")?;
                }
            }
            "EXAMINE" if logged_in => {
                let name = arguments(&args).into_iter().next().unwrap_or_default();
                if name.eq_ignore_ascii_case("INBOX") {
                    let messages = load_mailbox(&shared.config.mailbox);
                    let next = UID_OFFSET + messages.len() as u32 + 1;
                    send(
                        &mut stream,
                        &format!(
                            "* {} EXISTS\r\n* 0 RECENT\r\n* OK [UIDVALIDITY {}] UIDs valid\r\n* OK [UIDNEXT {next}] Predicted next UID\r\n* FLAGS (\\Seen)\r\n* OK [PERMANENTFLAGS ()] No permanent flags permitted\r\n",
                            messages.len(),
                            shared.config.uid_validity
                        ),
                    )?;
                    mailbox = Some(messages);
                    reply(&mut stream, "OK [READ-ONLY] EXAMINE completed")?;
                } else {
                    reply(&mut stream, "NO no such mailbox")?;
                }
            }
            "UID SEARCH" if mailbox.is_some() => {
                let messages = mailbox.as_ref().unwrap();
                let all: Vec<u32> = messages.iter().map(|(uid, _)| *uid).collect();
                let mut hits = all.clone();
                let criteria = arguments(&args);
                let mut index = 0;
                let mut understood = true;
                while index < criteria.len() {
                    match criteria[index].to_ascii_uppercase().as_str() {
                        "ALL" => {}
                        "UID" => {
                            index += 1;
                            let wanted = uid_set(criteria.get(index).map_or("", String::as_str), &all);
                            hits.retain(|uid| wanted.contains(uid));
                        }
                        "SINCE" => {
                            index += 1;
                            match criteria.get(index).and_then(|d| imap_date(d)) {
                                Some(since) => hits.retain(|uid| {
                                    messages
                                        .iter()
                                        .find(|(u, _)| u == uid)
                                        .and_then(|(_, raw)| Email::parse(header_of(raw)).date)
                                        .is_none_or(|date| date >= since)
                                }),
                                None => understood = false,
                            }
                        }
                        _ => understood = false,
                    }
                    index += 1;
                }
                if understood {
                    let list: Vec<String> = hits.iter().map(u32::to_string).collect();
                    send(&mut stream, &format!("* SEARCH {}\r\n", list.join(" ")).replace("SEARCH \r\n", "SEARCH\r\n"))?;
                    reply(&mut stream, "OK SEARCH completed")?;
                } else {
                    reply(&mut stream, "BAD search criteria not supported by the test mailbox")?;
                }
            }
            "UID FETCH" if mailbox.is_some() => {
                let messages = mailbox.as_ref().unwrap();
                let parts = arguments(&args);
                let set = parts.first().cloned().unwrap_or_default();
                let items = parts.get(1).cloned().unwrap_or_default().to_ascii_uppercase();
                let all: Vec<u32> = messages.iter().map(|(uid, _)| *uid).collect();
                // A body fetch without PEEK would mark the message as read.
                let marks_read = items.contains("BODY[") || items.contains("RFC822");
                if marks_read {
                    reply(&mut stream, "NO fetch without PEEK is not permitted on the read-only test mailbox")?;
                    continue;
                }
                for uid in uid_set(&set, &all) {
                    let (seq, (_, raw)) = messages.iter().enumerate().find(|(_, (u, _))| *u == uid).map(|(i, m)| (i + 1, m)).unwrap();
                    let fields;
                    let (label, data): (&str, &[u8]) = if items.contains("BODY.PEEK[HEADER.FIELDS (FROM DATE)") {
                        // Only the From and Date fields, as a real server answers.
                        fields = from_and_date(header_of(raw));
                        ("BODY[HEADER.FIELDS (FROM DATE)]", fields.as_slice())
                    } else if items.contains("BODY.PEEK[HEADER]") {
                        ("BODY[HEADER]", header_of(raw))
                    } else if items.contains("BODY.PEEK[]") {
                        ("BODY[]", raw)
                    } else {
                        ("", b"")
                    };
                    if label.is_empty() {
                        send(&mut stream, &format!("* {seq} FETCH (UID {uid})\r\n"))?;
                    } else {
                        send(&mut stream, &format!("* {seq} FETCH (UID {uid} {label} {{{}}}\r\n", data.len()))?;
                        stream.write_all(data)?;
                        send(&mut stream, ")\r\n")?;
                    }
                }
                reply(&mut stream, "OK FETCH completed")?;
            }
            // SELECT would open the mailbox for writing; everything else
            // here would change it or is not needed. All are refused.
            _ => reply(&mut stream, "NO not permitted on the read-only test mailbox")?,
        }
    }
    Ok(())
}

/// Checks a base64 XOAUTH2 answer: `user=…\x01auth=Bearer TOKEN\x01\x01`.
fn xoauth2_ok(answer: &str, shared: &Shared) -> bool {
    let Some(expected) = &shared.config.bearer_token else {
        return false;
    };
    let decoded = base64_decode(answer.trim()).unwrap_or_default();
    decoded == format!("user={}\x01auth=Bearer {expected}\x01\x01", shared.config.username).into_bytes()
}

/// A stand-in for a provider's sign-in and token addresses, on this
/// machine over plain HTTP. It checks what a real provider checks: the
/// client ID, the return address, the state is echoed, and the PKCE
/// verifier matches the challenge. Refresh tokens are rotated on each use.
pub struct FakeOAuth {
    pub port: u16,
    #[cfg_attr(not(any(test, feature = "test-support")), allow(dead_code))]
    log: Arc<Mutex<Vec<String>>>,
}

#[derive(Default)]
struct OAuthState {
    challenge: String,
    redirect_uri: String,
    code: String,
    refresh: String,
    issued: u32,
}

impl FakeOAuth {
    pub fn start(client_id: &str, access_token: &str) -> Result<FakeOAuth, String> {
        let listener = TcpListener::bind(("127.0.0.1", 0)).map_err(|e| format!("OAuth test server: {e}"))?;
        let port = listener.local_addr().map_err(|e| e.to_string())?.port();
        let log = Arc::new(Mutex::new(Vec::new()));
        let state = Arc::new(Mutex::new(OAuthState::default()));
        let (client_id, access_token) = (client_id.to_string(), access_token.to_string());
        let thread_log = Arc::clone(&log);
        std::thread::spawn(move || {
            for mut tcp in listener.incoming().flatten() {
                let _ = fake_oauth_answer(&mut tcp, &client_id, &access_token, &state, &thread_log);
            }
        });
        Ok(FakeOAuth { port, log })
    }

    pub fn authorize_url(&self) -> String {
        format!("http://127.0.0.1:{}/authorize", self.port)
    }

    pub fn token_url(&self) -> String {
        format!("http://127.0.0.1:{}/token", self.port)
    }

    #[cfg(any(test, feature = "test-support"))]
    pub fn log(&self) -> Vec<String> {
        self.log.lock().unwrap().clone()
    }
}

fn fake_oauth_answer(
    tcp: &mut std::net::TcpStream,
    client_id: &str,
    access_token: &str,
    state: &Mutex<OAuthState>,
    log: &Mutex<Vec<String>>,
) -> io::Result<()> {
    use std::io::{Read, Write};
    tcp.set_read_timeout(Some(std::time::Duration::from_secs(5)))?;
    let mut raw = Vec::new();
    let mut byte = [0u8; 1];
    while !raw.ends_with(b"\r\n\r\n") && raw.len() < 65536 {
        if tcp.read(&mut byte)? == 0 {
            break;
        }
        raw.push(byte[0]);
    }
    let head = String::from_utf8_lossy(&raw).to_string();
    let length: usize = head
        .lines()
        .find_map(|l| l.to_ascii_lowercase().strip_prefix("content-length:").map(|v| v.trim().parse().unwrap_or(0)))
        .unwrap_or(0);
    let mut body = vec![0u8; length.min(65536)];
    tcp.read_exact(&mut body)?;
    let mut first = head.lines().next().unwrap_or("").split_whitespace();
    let (method, target) = (first.next().unwrap_or(""), first.next().unwrap_or("/"));
    let url = url::Url::parse(&format!("http://localhost{target}")).map_err(|e| io::Error::other(e.to_string()))?;
    let query: Vec<(String, String)> = url.query_pairs().into_owned().collect();
    let form: Vec<(String, String)> = form_urlencoded::parse(&body).into_owned().collect();
    let get = |pairs: &[(String, String)], name: &str| pairs.iter().find(|(k, _)| k == name).map(|(_, v)| v.clone()).unwrap_or_default();
    let json = |tcp: &mut std::net::TcpStream, status: &str, text: String, chunked: bool| -> io::Result<()> {
        if chunked {
            write!(
                tcp,
                "HTTP/1.1 {status}\r\nContent-Type: application/json\r\nTransfer-Encoding: chunked\r\nConnection: close\r\n\r\n{:x}\r\n{text}\r\n0\r\n\r\n",
                text.len()
            )
        } else {
            write!(
                tcp,
                "HTTP/1.1 {status}\r\nContent-Type: application/json\r\nContent-Length: {}\r\nConnection: close\r\n\r\n{text}",
                text.len()
            )
        }
    };
    let mut st = state.lock().unwrap();
    match (method, url.path()) {
        ("GET", "/authorize") => {
            log.lock().unwrap().push(format!(
                "authorize client_id={} scope={} method={}",
                get(&query, "client_id"),
                get(&query, "scope"),
                get(&query, "code_challenge_method")
            ));
            if get(&query, "client_id") != client_id || get(&query, "code_challenge_method") != "S256" {
                return json(tcp, "400 Bad Request", "{\"error\":\"invalid_request\"}".into(), false);
            }
            st.challenge = get(&query, "code_challenge");
            st.redirect_uri = get(&query, "redirect_uri");
            st.issued += 1;
            st.code = format!("code-{}", st.issued);
            let mut back = url::Url::parse(&st.redirect_uri).map_err(|e| io::Error::other(e.to_string()))?;
            back.query_pairs_mut().append_pair("code", &st.code).append_pair("state", &get(&query, "state"));
            write!(tcp, "HTTP/1.1 302 Found\r\nLocation: {back}\r\nContent-Length: 0\r\nConnection: close\r\n\r\n")
        }
        ("POST", "/token") => {
            let grant = get(&form, "grant_type");
            log.lock().unwrap().push(format!("token grant_type={grant}"));
            if !get(&form, "client_secret").is_empty() {
                log.lock().unwrap().push(format!("token client_secret={}", get(&form, "client_secret")));
            }
            let ok = get(&form, "client_id") == client_id
                && match grant.as_str() {
                    "authorization_code" => {
                        !st.code.is_empty()
                            && get(&form, "code") == st.code
                            && get(&form, "redirect_uri") == st.redirect_uri
                            && crate::oauth::pkce_challenge(&get(&form, "code_verifier")) == st.challenge
                    }
                    "refresh_token" => !st.refresh.is_empty() && get(&form, "refresh_token") == st.refresh,
                    _ => false,
                };
            if !ok {
                return json(
                    tcp,
                    "400 Bad Request",
                    "{\"error\":\"invalid_grant\",\"error_description\":\"AADSTS70000: The provided grant is invalid.\"}".into(),
                    false,
                );
            }
            st.code.clear();
            st.issued += 1;
            st.refresh = format!("refresh-{}", st.issued);
            // Asked for the address (OpenID Connect): an ID token naming it.
            let id_token = if get(&form, "scope").split_whitespace().any(|s| s == "openid") {
                use base64::Engine;
                let claims = format!("{{\"aud\":\"{client_id}\",\"email\":\"{FAKE_SIGNED_IN}\"}}");
                format!(",\"id_token\":\"e30.{}.c2ln\"", base64::engine::general_purpose::URL_SAFE_NO_PAD.encode(claims))
            } else {
                String::new()
            };
            let text = format!(
                "{{\"token_type\":\"Bearer\",\"expires_in\":3600,\"access_token\":\"{access_token}\",\"refresh_token\":\"{}\"{id_token}}}",
                st.refresh
            );
            json(tcp, "200 OK", text, grant == "refresh_token")
        }
        _ => json(tcp, "404 Not Found", "{}".into(), false),
    }
}

/// The address the stand-in sign-in server says was signed in to.
pub const FAKE_SIGNED_IN: &str = "erika.signed-in@example.org";

fn base64_decode(text: &str) -> Option<Vec<u8>> {
    const ALPHABET: &[u8; 64] = b"ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/";
    let mut out = Vec::new();
    let mut buffer = 0u32;
    let mut bits = 0;
    for c in text.trim().bytes().filter(|c| *c != b'=') {
        let value = ALPHABET.iter().position(|a| *a == c)? as u32;
        buffer = (buffer << 6) | value;
        bits += 6;
        if bits >= 8 {
            bits -= 8;
            out.push((buffer >> bits) as u8);
            buffer &= (1 << bits) - 1;
        }
    }
    Some(out)
}

/// The plain-text opening of an SMTP session on the STARTTLS port. Nothing
/// but EHLO, STARTTLS and QUIT is accepted before the connection is
/// encrypted; a login or a message in plain text is refused.
fn serve_smtp_starttls(mut tcp: TcpStream, tls_config: Arc<rustls::ServerConfig>, shared: &Shared) -> io::Result<()> {
    let plain_line = |tcp: &mut TcpStream| -> io::Result<Option<String>> {
        let mut bytes = Vec::new();
        let mut byte = [0u8; 1];
        loop {
            if tcp.read(&mut byte)? == 0 {
                return Ok(None);
            }
            if byte[0] == b'\n' {
                return Ok(Some(String::from_utf8_lossy(&bytes).trim_end_matches('\r').to_string()));
            }
            bytes.push(byte[0]);
        }
    };
    tcp.write_all(b"220 localhost Setaright test SMTP (STARTTLS required)\r\n")?;
    while let Some(line) = plain_line(&mut tcp)? {
        let upper = line.to_ascii_uppercase();
        shared.record(format!("SMTP (plain) {}", line.split(' ').next().unwrap_or("")));
        if upper.starts_with("EHLO") {
            tcp.write_all(b"250-localhost\r\n250 STARTTLS\r\n")?;
        } else if upper == "STARTTLS" {
            tcp.write_all(b"220 2.0.0 Ready to start TLS\r\n")?;
            let connection = ServerConnection::new(tls_config).map_err(|e| io::Error::other(e.to_string()))?;
            return serve_smtp_session(StreamOwned::new(connection, tcp), shared, false);
        } else if upper == "QUIT" {
            tcp.write_all(b"221 2.0.0 Bye\r\n")?;
            return Ok(());
        } else {
            tcp.write_all(b"530 5.7.0 Must issue a STARTTLS command first\r\n")?;
        }
    }
    Ok(())
}

fn serve_smtp(stream: Tls, shared: &Shared) -> io::Result<()> {
    serve_smtp_session(stream, shared, true)
}

/// An SMTP session over TLS. `greet` is false after STARTTLS, where the
/// client speaks first.
fn serve_smtp_session(mut stream: Tls, shared: &Shared, greet: bool) -> io::Result<()> {
    if greet {
        send(&mut stream, "220 localhost Setaright test SMTP, stores mail and passes nothing on\r\n")?;
    }
    let mut logged_in = false;
    let mut from = String::new();
    let mut recipients: Vec<String> = Vec::new();
    let check = |user: &[u8], pass: &[u8]| user == shared.config.username.as_bytes() && pass == shared.config.password.as_bytes();
    while let Some(line) = read_line(&mut stream)? {
        let upper = line.to_ascii_uppercase();
        if upper.starts_with("AUTH") {
            shared.record(format!("SMTP AUTH {} ***", line.split(' ').nth(1).unwrap_or("").to_ascii_uppercase()));
        } else {
            shared.record(format!("SMTP {line}"));
        }
        if upper.starts_with("EHLO") || upper.starts_with("HELO") {
            send(&mut stream, "250-localhost\r\n250-8BITMIME\r\n250-SMTPUTF8\r\n250 AUTH PLAIN LOGIN XOAUTH2\r\n")?;
        } else if upper.starts_with("AUTH XOAUTH2") {
            let mut payload = line.split(' ').nth(2).unwrap_or("").to_string();
            if payload.is_empty() {
                send(&mut stream, "334 \r\n")?;
                payload = read_line(&mut stream)?.unwrap_or_default();
            }
            logged_in = xoauth2_ok(&payload, shared);
            send(&mut stream, if logged_in { "235 2.7.0 Authentication successful\r\n" } else { "535 5.7.8 Authentication failed\r\n" })?;
        } else if upper.starts_with("AUTH PLAIN") {
            let mut payload = line.split(' ').nth(2).unwrap_or("").to_string();
            if payload.is_empty() {
                send(&mut stream, "334 \r\n")?;
                payload = read_line(&mut stream)?.unwrap_or_default();
            }
            let decoded = base64_decode(&payload).unwrap_or_default();
            let fields: Vec<&[u8]> = decoded.split(|b| *b == 0).collect();
            logged_in = fields.len() == 3 && check(fields[1], fields[2]);
            send(&mut stream, if logged_in { "235 2.7.0 Authentication successful\r\n" } else { "535 5.7.8 Authentication failed\r\n" })?;
        } else if upper.starts_with("AUTH LOGIN") {
            send(&mut stream, "334 VXNlcm5hbWU6\r\n")?;
            let user = base64_decode(&read_line(&mut stream)?.unwrap_or_default()).unwrap_or_default();
            send(&mut stream, "334 UGFzc3dvcmQ6\r\n")?;
            let pass = base64_decode(&read_line(&mut stream)?.unwrap_or_default()).unwrap_or_default();
            logged_in = check(&user, &pass);
            send(&mut stream, if logged_in { "235 2.7.0 Authentication successful\r\n" } else { "535 5.7.8 Authentication failed\r\n" })?;
        } else if upper.starts_with("MAIL FROM:") {
            if !logged_in {
                send(&mut stream, "530 5.7.0 Authentication required\r\n")?;
                continue;
            }
            from = line[10..].trim().to_string();
            recipients.clear();
            send(&mut stream, "250 2.1.0 OK\r\n")?;
        } else if upper.starts_with("RCPT TO:") {
            if !logged_in || from.is_empty() {
                send(&mut stream, "503 5.5.1 MAIL first\r\n")?;
                continue;
            }
            recipients.push(line[8..].trim().to_string());
            send(&mut stream, "250 2.1.5 OK\r\n")?;
        } else if upper == "DATA" {
            if recipients.is_empty() {
                send(&mut stream, "503 5.5.1 RCPT first\r\n")?;
                continue;
            }
            send(&mut stream, "354 End data with <CR><LF>.<CR><LF>\r\n")?;
            let mut message = String::new();
            while let Some(data_line) = read_line(&mut stream)? {
                if data_line == "." {
                    break;
                }
                // Undo dot-stuffing.
                message.push_str(data_line.strip_prefix('.').unwrap_or(&data_line));
                message.push_str("\r\n");
            }
            let count = std::fs::read_dir(&shared.config.outbox).map(|d| d.count()).unwrap_or(0);
            let path = shared.config.outbox.join(format!("sent-{:03}.eml", count + 1));
            std::fs::write(&path, &message)?;
            shared.record(format!("SMTP (message of {} bytes stored, not passed on)", message.len()));
            from.clear();
            recipients.clear();
            send(&mut stream, "250 2.0.0 OK stored by the test server\r\n")?;
        } else if upper == "QUIT" {
            send(&mut stream, "221 2.0.0 Bye\r\n")?;
            return Ok(());
        } else if upper == "RSET" || upper == "NOOP" {
            send(&mut stream, "250 2.0.0 OK\r\n")?;
        } else {
            send(&mut stream, "502 5.5.1 Command not implemented by the test server\r\n")?;
        }
    }
    Ok(())
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn argument_set_and_date_parsing() {
        assert_eq!(arguments(r#""a b" "p\"w" INBOX"#), vec!["a b", "p\"w", "INBOX"]);
        assert_eq!(arguments("101:* (UID BODY.PEEK[])"), vec!["101:*", "(UID BODY.PEEK[])"]);
        let uids = [101, 102, 103];
        assert_eq!(uid_set("101:*", &uids), vec![101, 102, 103]);
        assert_eq!(uid_set("102", &uids), vec![102]);
        assert_eq!(uid_set("101:102,103,999", &uids), vec![101, 102, 103]);
        // The IMAP quirk: `*` is the highest UID, so this names the last message.
        assert_eq!(uid_set("200:*", &uids), vec![103]);
        assert!(uid_set("1:*", &[]).is_empty());
        assert_eq!(imap_date("1-Oct-2026"), chrono::NaiveDate::from_ymd_opt(2026, 10, 1));
        assert_eq!(imap_date("soon"), None);
    }

    #[test]
    fn base64_and_header_helpers() {
        assert_eq!(base64_decode("AHRlc3RlcgBwdw==").unwrap(), b"\0tester\0pw");
        assert_eq!(header_of(b"A: 1\r\nB: 2\r\n\r\nbody"), b"A: 1\r\nB: 2\r\n\r\n");
        assert_eq!(header_of(b"A: 1\nB: 2\n\nbody"), b"A: 1\nB: 2\n\n");
    }
}
