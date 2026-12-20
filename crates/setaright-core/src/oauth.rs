// SPDX-License-Identifier: GPL-3.0-or-later
//! Sign-in through the provider's own page in the browser (OAuth 2.0), so
//! the person never types a mail password into this program.
//!
//! The flow is the one for native apps (RFC 8252) with PKCE (RFC 7636):
//! 1. A one-time listener opens on this machine (127.0.0.1 and ::1).
//! 2. The provider's sign-in page opens in the person's normal browser.
//! 3. After sign-in the browser comes back to the listener with a code.
//! 4. The code, together with a secret only this run knows, is exchanged
//!    for an access token (short-lived) and a refresh token (long-lived).
//!
//! The refresh token goes into the keychain in place of a password; it is
//! never printed, logged or written to a file. Before each read or send a
//! fresh access token is fetched with it. The person can revoke it at the
//! provider at any time.
//!
//! There is no client secret: a desktop program cannot keep one. All HTTP
//! goes through TLS with the certificate checked, except to this machine
//! (the test servers), and the same this-machine-only guard as for mail
//! applies to the provider's addresses.

use crate::providers::SmtpSecurity;
use crate::secret::{Secret, SecretStore};
use crate::tls;
use base64::Engine;
use base64::engine::general_purpose::URL_SAFE_NO_PAD;
use std::io::{Read, Write};
use std::net::{TcpListener, TcpStream};
use std::path::Path;
use std::time::{Duration, Instant};
use url::Url;

/// A provider that offers browser sign-in for IMAP and SMTP.
pub struct OAuthPreset {
    pub key: &'static str,
    pub name: &'static str,
    /// The provider entry (`providers::PRESETS` or `HINTS`) whose address
    /// endings this sign-in is for.
    pub provider_key: &'static str,
    /// Further fields for the sign-in address (Google wants `access_type`
    /// and `prompt=consent` before it gives a refresh token).
    pub prompt: &'static str,
    pub extra: &'static [(&'static str, &'static str)],
    pub authorize_url: &'static str,
    pub token_url: &'static str,
    pub scopes: &'static str,
    pub imap_host: &'static str,
    pub imap_port: u16,
    pub smtp_host: &'static str,
    pub smtp_port: u16,
    pub smtp_security: SmtpSecurity,
    /// What the person has to switch on at the provider.
    pub note: &'static str,
    pub source: &'static str,
}

pub const PRESETS: &[OAuthPreset] = &[
    OAuthPreset {
        key: "microsoft",
        name: "Outlook.com, Hotmail, Live (Microsoft personal accounts)",
        provider_key: "microsoft",
        prompt: "select_account",
        extra: &[],
        // Setaright's registration is for personal Microsoft accounts only
        // (Outlook.com, Hotmail, Live), so sign-in goes through `consumers`.
        authorize_url: "https://login.microsoftonline.com/consumers/oauth2/v2.0/authorize",
        token_url: "https://login.microsoftonline.com/consumers/oauth2/v2.0/token",
        scopes: "https://outlook.office.com/IMAP.AccessAsUser.All https://outlook.office.com/SMTP.Send offline_access",
        imap_host: "outlook.office365.com",
        imap_port: 993,
        smtp_host: "smtp-mail.outlook.com",
        smtp_port: 587,
        smtp_security: SmtpSecurity::StartTls,
        note: "In Outlook.com: Settings, Mail, Forwarding and IMAP, switch on \"Let devices and apps use IMAP\".",
        source: "https://learn.microsoft.com/en-us/exchange/client-developer/legacy-protocols/how-to-authenticate-an-imap-pop-smtp-application-by-using-oauth",
    },
    OAuthPreset {
        key: "google",
        name: "Gmail",
        provider_key: "gmail",
        // Without `access_type=offline` and `prompt=consent` Google gives no
        // refresh token; `select_account` lets the person pick the account.
        prompt: "consent select_account",
        extra: &[("access_type", "offline")],
        authorize_url: "https://accounts.google.com/o/oauth2/v2/auth",
        token_url: "https://oauth2.googleapis.com/token",
        // Full mail access is the only Google scope that works for IMAP and SMTP.
        scopes: "https://mail.google.com/",
        imap_host: "imap.gmail.com",
        imap_port: 993,
        smtp_host: "smtp.gmail.com",
        smtp_port: 465,
        smtp_security: SmtpSecurity::Tls,
        note: "IMAP is always on in Gmail. While Setaright is in Google's testing mode, only test users added by the maintainer can sign in, and each sign-in lasts 7 days.",
        source: "https://developers.google.com/workspace/gmail/imap/xoauth2-protocol and https://developers.google.com/identity/protocols/oauth2/native-app",
    },
];

pub fn preset(key: &str) -> Option<&'static OAuthPreset> {
    PRESETS.iter().find(|p| p.key == key)
}

/// The browser-sign-in provider for an e-mail address, by the domains the
/// provider hints list for it (`providers::HINTS`).
pub fn preset_for_address(address: &str) -> Option<&'static OAuthPreset> {
    let domain = address.rsplit_once('@')?.1.trim().to_ascii_lowercase();
    let key = crate::providers::HINTS
        .iter()
        .find(|h| h.domains.contains(&domain.as_str()))
        .map(|h| h.key)
        .or_else(|| crate::providers::PRESETS.iter().find(|p| p.domains.contains(&domain.as_str())).map(|p| p.key))?;
    PRESETS.iter().find(|p| p.provider_key == key)
}

/// Setaright's Application (client) ID at Microsoft.
pub const MICROSOFT_CLIENT_ID: &str = "9aa33ba2-f8aa-4085-ade7-814bb20ea1c6";

/// Setaright's client ID at a provider, once the maintainer has registered the
/// app there: built in from `SETARIGHT_<KEY>_CLIENT_ID` at build time, or
/// taken from the same variable at run time (development). It is not a
/// secret. None until the registration exists.
pub fn client_id(key: &str) -> Option<String> {
    let built_in = match key {
        // Setaright's registration at Microsoft (personal accounts only,
        // 12 November 2026). Not a secret: it names the app, nothing more.
        "microsoft" => Some(option_env!("SETARIGHT_MICROSOFT_CLIENT_ID").unwrap_or(MICROSOFT_CLIENT_ID)),
        "google" => option_env!("SETARIGHT_GOOGLE_CLIENT_ID"),
        _ => None,
    };
    setting(&format!("SETARIGHT_{}_CLIENT_ID", key.to_ascii_uppercase()), built_in)
}

/// Google's "client secret" for a desktop app. Google says a desktop app
/// cannot keep it secret, and its token endpoint still asks for it; it
/// is sent next to PKCE. Same sources as [`client_id`]; never in the
/// repository. Microsoft has none.
pub fn client_secret(key: &str) -> Option<String> {
    let built_in = match key {
        "google" => option_env!("SETARIGHT_GOOGLE_CLIENT_SECRET"),
        _ => None,
    };
    setting(&format!("SETARIGHT_{}_CLIENT_SECRET", key.to_ascii_uppercase()), built_in)
}

fn setting(variable: &str, built_in: Option<&str>) -> Option<String> {
    std::env::var(variable).ok().or(built_in.map(str::to_string)).map(|v| v.trim().to_string()).filter(|v| !v.is_empty())
}

/// Where to sign in and what to ask for.
#[derive(Debug, Clone, PartialEq, Eq, Default)]
pub struct Endpoints {
    pub authorize_url: String,
    pub token_url: String,
    pub scopes: String,
    /// The `prompt` field of the sign-in address (default `select_account`).
    pub prompt: String,
    /// Further fields for the sign-in address.
    pub extra: Vec<(String, String)>,
    /// A non-confidential client secret, where the provider wants one.
    pub client_secret: Option<String>,
}

impl OAuthPreset {
    pub fn endpoints(&self) -> Endpoints {
        Endpoints {
            authorize_url: self.authorize_url.to_string(),
            token_url: self.token_url.to_string(),
            scopes: self.scopes.to_string(),
            prompt: self.prompt.to_string(),
            extra: self.extra.iter().map(|(k, v)| (k.to_string(), v.to_string())).collect(),
            client_secret: client_secret(self.key),
        }
    }
}

/// What a token request returned.
pub struct Tokens {
    pub access: Secret,
    /// Present on sign-in; on a refresh only if the provider rotated it.
    pub refresh: Option<Secret>,
    /// The signed-in address, when the sign-in asked for [`ADDRESS_SCOPES`]
    /// and the provider's ID token names one for this app.
    pub email: Option<String>,
}

/// Added to a sign-in that starts without an e-mail address, so the
/// provider says which mailbox the person signed in to (OpenID Connect).
/// Nothing else is read from that answer.
pub const ADDRESS_SCOPES: &str = "openid email";

/// The address in an ID token from the token endpoint, if the token is
/// meant for `client_id`. The token came straight from the provider over
/// a checked TLS connection, which OpenID Connect accepts in place of
/// checking its signature (Core 1.0, section 3.1.3.7). Microsoft personal
/// accounts may give `preferred_username` instead of `email`.
pub fn email_from_id_token(id_token: &str, client_id: &str) -> Option<String> {
    use base64::engine::general_purpose::URL_SAFE_NO_PAD;
    let payload = id_token.split('.').nth(1)?;
    let claims: serde_json::Value = serde_json::from_slice(&URL_SAFE_NO_PAD.decode(payload.trim_end_matches('=')).ok()?).ok()?;
    let audience_ok = match claims.get("aud")? {
        serde_json::Value::String(aud) => aud == client_id.trim(),
        serde_json::Value::Array(list) => list.iter().any(|a| a.as_str() == Some(client_id.trim())),
        _ => false,
    };
    if !audience_ok {
        return None;
    }
    ["email", "preferred_username"]
        .iter()
        .filter_map(|k| claims.get(*k).and_then(|v| v.as_str()))
        .map(|v| v.trim().to_ascii_lowercase())
        .find(|v| v.matches('@').count() == 1 && !v.starts_with('@') && !v.ends_with('@') && !v.contains(char::is_whitespace))
}

fn random(bytes: usize) -> Result<String, String> {
    use ring::rand::SecureRandom;
    let mut buffer = vec![0u8; bytes];
    ring::rand::SystemRandom::new().fill(&mut buffer).map_err(|_| "could not get random bytes".to_string())?;
    Ok(URL_SAFE_NO_PAD.encode(buffer))
}

/// The PKCE challenge for a verifier: base64url(SHA-256(verifier)).
pub fn pkce_challenge(verifier: &str) -> String {
    URL_SAFE_NO_PAD.encode(ring::digest::digest(&ring::digest::SHA256, verifier.as_bytes()))
}

/// A provider address may be used only over TLS, and only if the guard
/// allows its host. Plain HTTP is accepted for this machine alone.
fn check_url(text: &str, remote_allowed: bool) -> Result<Url, String> {
    let url = Url::parse(text).map_err(|e| format!("{text}: {e}"))?;
    let host = url.host_str().ok_or_else(|| format!("{text} has no host"))?;
    tls::check_host_allowed(host, remote_allowed)?;
    match url.scheme() {
        "https" => Ok(url),
        "http" if tls::is_loopback_host(host) => Ok(url),
        _ => Err(format!("{text}: sign-in addresses must use https")),
    }
}

/// Opens the listener the browser comes back to. It listens on 127.0.0.1
/// and, on the same port, on ::1, because browsers differ in which one
/// `localhost` means.
fn listen() -> Result<(Vec<TcpListener>, u16), String> {
    let v4 = TcpListener::bind(("127.0.0.1", 0)).map_err(|e| format!("could not open a local port: {e}"))?;
    let port = v4.local_addr().map_err(|e| e.to_string())?.port();
    let mut listeners = vec![v4];
    if let Ok(v6) = TcpListener::bind(("::1", port)) {
        listeners.push(v6);
    }
    for listener in &listeners {
        listener.set_nonblocking(true).map_err(|e| e.to_string())?;
    }
    Ok((listeners, port))
}

const DONE_PAGE: &str = "<!doctype html><meta charset=utf-8><title>Setaright</title><body style=\"font:16px system-ui;margin:3em\"><h1>Signed in</h1><p>You can close this window and go back to Setaright.</p>";
const FAILED_PAGE: &str = "<!doctype html><meta charset=utf-8><title>Setaright</title><body style=\"font:16px system-ui;margin:3em\"><h1>Sign-in did not finish</h1><p>Go back to Setaright for details.</p>";

fn answer(stream: &mut TcpStream, page: &str) {
    let _ = write!(
        stream,
        "HTTP/1.1 200 OK\r\nContent-Type: text/html; charset=utf-8\r\nContent-Length: {}\r\nCache-Control: no-store\r\nReferrer-Policy: no-referrer\r\nConnection: close\r\n\r\n{page}",
        page.len()
    );
}

/// Waits for the browser's return with `code` and the expected `state`.
fn wait_for_code(listeners: &[TcpListener], state: &str, timeout: Duration) -> Result<String, String> {
    let started = Instant::now();
    loop {
        if started.elapsed() > timeout {
            return Err("sign-in was not finished in time; nothing was stored".to_string());
        }
        let mut accepted = None;
        for listener in listeners {
            if let Ok((stream, peer)) = listener.accept() {
                accepted = Some((stream, peer));
                break;
            }
        }
        let Some((mut stream, peer)) = accepted else {
            std::thread::sleep(Duration::from_millis(50));
            continue;
        };
        if !peer.ip().is_loopback() {
            continue;
        }
        let _ = stream.set_nonblocking(false);
        let _ = stream.set_read_timeout(Some(Duration::from_secs(5)));
        let mut head = Vec::new();
        let mut byte = [0u8; 1];
        while head.len() < 16 * 1024 && !head.ends_with(b"\r\n\r\n") {
            match stream.read(&mut byte) {
                Ok(1) => head.push(byte[0]),
                _ => break,
            }
        }
        let head = String::from_utf8_lossy(&head);
        let target = head.split_whitespace().nth(1).unwrap_or("/").to_string();
        let Ok(url) = Url::parse(&format!("http://localhost{target}")) else {
            answer(&mut stream, FAILED_PAGE);
            continue;
        };
        let param = |name: &str| url.query_pairs().find(|(k, _)| k == name).map(|(_, v)| v.to_string());
        if param("state").is_none() && param("code").is_none() && param("error").is_none() {
            // A request that is not the sign-in return, e.g. a favicon.
            answer(&mut stream, "");
            continue;
        }
        if param("state").as_deref() != Some(state) {
            answer(&mut stream, FAILED_PAGE);
            return Err("the sign-in answer did not belong to this sign-in; nothing was stored".to_string());
        }
        if let Some(error) = param("error") {
            answer(&mut stream, FAILED_PAGE);
            return Err(format!(
                "the provider refused the sign-in: {error}{}",
                param("error_description").map(|d| format!(" ({d})")).unwrap_or_default()
            ));
        }
        let Some(code) = param("code") else {
            answer(&mut stream, FAILED_PAGE);
            return Err("the sign-in answer carried no code".to_string());
        };
        answer(&mut stream, DONE_PAGE);
        return Ok(code);
    }
}

/// Signs in. `open` is given the sign-in address and must show it to the
/// person (open the browser and print it). Returns the tokens; storing the
/// refresh token is the caller's job.
#[allow(clippy::too_many_arguments)]
pub fn sign_in(
    endpoints: &Endpoints,
    client_id: &str,
    login_hint: &str,
    remote_allowed: bool,
    local_test_ca: Option<&Path>,
    timeout: Duration,
    open: impl FnOnce(&str) -> Result<(), String>,
) -> Result<Tokens, String> {
    let mut authorize = check_url(&endpoints.authorize_url, remote_allowed)?;
    check_url(&endpoints.token_url, remote_allowed)?;
    if client_id.trim().is_empty() {
        return Err("a client ID is needed; it comes from the app registration at the provider".to_string());
    }
    let (listeners, port) = listen()?;
    let redirect_uri = format!("http://localhost:{port}/");
    let verifier = random(32)?;
    let state = random(16)?;
    authorize
        .query_pairs_mut()
        .append_pair("client_id", client_id.trim())
        .append_pair("response_type", "code")
        .append_pair("redirect_uri", &redirect_uri)
        .append_pair("response_mode", "query")
        .append_pair("scope", &endpoints.scopes)
        .append_pair("state", &state)
        .append_pair("code_challenge", &pkce_challenge(&verifier))
        .append_pair("code_challenge_method", "S256")
        .append_pair("prompt", if endpoints.prompt.is_empty() { "select_account" } else { &endpoints.prompt });
    // Without an address the person picks the account on the provider's page.
    if !login_hint.trim().is_empty() {
        authorize.query_pairs_mut().append_pair("login_hint", login_hint.trim());
    }
    for (key, value) in &endpoints.extra {
        authorize.query_pairs_mut().append_pair(key, value);
    }
    open(authorize.as_str())?;
    let code = wait_for_code(&listeners, &state, timeout)?;
    let mut fields = vec![
        ("client_id", client_id.trim()),
        ("grant_type", "authorization_code"),
        ("code", code.as_str()),
        ("redirect_uri", redirect_uri.as_str()),
        ("code_verifier", verifier.as_str()),
        ("scope", endpoints.scopes.as_str()),
    ];
    if let Some(secret) = &endpoints.client_secret {
        fields.push(("client_secret", secret.as_str()));
    }
    request_tokens(&endpoints.token_url, &fields, remote_allowed, local_test_ca)
}

/// Gets a fresh access token with a refresh token.
pub fn refresh(
    endpoints: &Endpoints,
    client_id: &str,
    refresh_token: &Secret,
    remote_allowed: bool,
    local_test_ca: Option<&Path>,
) -> Result<Tokens, String> {
    let mut fields = vec![
        ("client_id", client_id),
        ("grant_type", "refresh_token"),
        ("refresh_token", refresh_token.expose()),
        ("scope", endpoints.scopes.as_str()),
    ];
    if let Some(secret) = &endpoints.client_secret {
        fields.push(("client_secret", secret.as_str()));
    }
    request_tokens(&endpoints.token_url, &fields, remote_allowed, local_test_ca)
}

fn request_tokens(token_url: &str, fields: &[(&str, &str)], remote_allowed: bool, local_test_ca: Option<&Path>) -> Result<Tokens, String> {
    let url = check_url(token_url, remote_allowed)?;
    let body: String = form_urlencoded::Serializer::new(String::new()).extend_pairs(fields.iter().copied()).finish();
    let (status, text) = post_form(&url, &body, local_test_ca)?;
    let json: serde_json::Value = serde_json::from_str(&text).map_err(|_| format!("the provider's answer (HTTP {status}) was not JSON"))?;
    if status != 200 {
        // The error code and its description are the provider's words
        // about the request, never a token.
        let error = json.get("error").and_then(|e| e.as_str()).unwrap_or("unknown error");
        let description =
            json.get("error_description").and_then(|e| e.as_str()).map(|d| d.lines().next().unwrap_or("").to_string()).unwrap_or_default();
        return Err(format!("the provider refused the token request: {error} {description}").trim().to_string());
    }
    let access = json
        .get("access_token")
        .and_then(|t| t.as_str())
        .filter(|t| !t.is_empty())
        .ok_or_else(|| "the provider's answer had no access token".to_string())?;
    let refresh = json.get("refresh_token").and_then(|t| t.as_str()).filter(|t| !t.is_empty()).map(|t| Secret::new(t.to_string()));
    let client_id = fields.iter().find(|(k, _)| *k == "client_id").map(|(_, v)| *v).unwrap_or("");
    let email = json.get("id_token").and_then(|t| t.as_str()).and_then(|t| email_from_id_token(t, client_id));
    Ok(Tokens { access: Secret::new(access.to_string()), refresh, email })
}

/// One HTTP POST with a form body. Returns status and body text.
fn post_form(url: &Url, body: &str, local_test_ca: Option<&Path>) -> Result<(u16, String), String> {
    let response = crate::http::send(
        "POST",
        url,
        &[("Content-Type", "application/x-www-form-urlencoded"), ("Accept", "application/json")],
        body.as_bytes(),
        local_test_ca,
        1024 * 1024,
    )?;
    Ok((response.status, String::from_utf8_lossy(&response.body).to_string()))
}

/// How an account signs in to its mail servers.
#[derive(Debug, Clone, PartialEq, Eq)]
pub struct OAuthLink {
    /// Which preset, or `local-test` for the test servers.
    pub provider: String,
    pub client_id: String,
    pub token_url: String,
    pub scopes: String,
}

/// The secret a mail login needs: the password for a password account, a
/// fresh access token for a browser-sign-in account. A rotated refresh
/// token is written back to the keychain at once.
pub fn login_secret(account: &crate::store::Account, secrets: &dyn SecretStore, local_test_ca: Option<&Path>) -> Result<Secret, String> {
    let stored = secrets.get(&account.secret_key())?;
    let Some(link) = &account.oauth else {
        return Ok(stored);
    };
    let endpoints = Endpoints {
        token_url: link.token_url.clone(),
        scopes: link.scopes.clone(),
        client_secret: client_secret(&link.provider),
        ..Endpoints::default()
    };
    let tokens = refresh(&endpoints, &link.client_id, &stored, account.remote_allowed, local_test_ca)
        .map_err(|e| format!("{e}. If the sign-in was revoked, remove the account and add it again."))?;
    if let Some(rotated) = &tokens.refresh {
        secrets.set(&account.secret_key(), rotated)?;
    }
    Ok(tokens.access)
}

/// Opens an address (or a file) with the person's default browser or viewer.
///
/// On macOS (`open`) and Windows (`rundll32`) the opener hands the address
/// over and returns at once, so its exit status is checked. On Linux and
/// other systems `xdg-open` may run the viewer itself and only return when it
/// is closed; there the opener is started and left running, and a thread
/// collects it when it ends, so the caller never waits.
pub fn open_in_browser(address: &str) -> Result<(), String> {
    const FAILED: &str = "could not open the browser; open the address above yourself";
    if cfg!(target_os = "macos") {
        let status = std::process::Command::new("open").arg(address).status();
        return if matches!(status, Ok(s) if s.success()) { Ok(()) } else { Err(FAILED.to_string()) };
    }
    if cfg!(target_os = "windows") {
        let status = std::process::Command::new("rundll32").args(["url.dll,FileProtocolHandler", address]).status();
        return if matches!(status, Ok(s) if s.success()) { Ok(()) } else { Err(FAILED.to_string()) };
    }
    let mut command = std::process::Command::new("xdg-open");
    command.arg(address);
    spawn_detached(command).map_err(|_| FAILED.to_string())
}

/// Starts `command` without waiting for it. Its output goes nowhere, and a
/// thread waits for it so it does not linger as a finished process.
fn spawn_detached(mut command: std::process::Command) -> std::io::Result<()> {
    use std::process::Stdio;
    let mut child = command.stdin(Stdio::null()).stdout(Stdio::null()).stderr(Stdio::null()).spawn()?;
    std::thread::spawn(move || {
        let _ = child.wait();
    });
    Ok(())
}

#[cfg(test)]
mod tests {
    #[cfg(unix)]
    #[test]
    fn a_detached_opener_does_not_make_the_caller_wait() {
        let mut slow = std::process::Command::new("sleep");
        slow.arg("5");
        let started = std::time::Instant::now();
        super::spawn_detached(slow).unwrap();
        assert!(started.elapsed() < std::time::Duration::from_secs(2), "returned only after {:?}", started.elapsed());
        assert!(super::spawn_detached(std::process::Command::new("/no/such/opener")).is_err());
    }

    #[test]
    fn the_address_comes_only_from_an_id_token_for_this_app() {
        use base64::engine::general_purpose::URL_SAFE_NO_PAD;
        let token = |claims: &str| format!("e30.{}.c2ln", URL_SAFE_NO_PAD.encode(claims));
        let f = super::email_from_id_token;
        assert_eq!(f(&token(r#"{"aud":"app-1","email":"Erika@Gmail.com"}"#), "app-1").as_deref(), Some("erika@gmail.com"));
        assert_eq!(
            f(&token(r#"{"aud":["x","app-1"],"preferred_username":"erika@outlook.de"}"#), "app-1").as_deref(),
            Some("erika@outlook.de")
        );
        assert_eq!(f(&token(r#"{"aud":"other-app","email":"erika@gmail.com"}"#), "app-1"), None, "meant for another app");
        assert_eq!(f(&token(r#"{"email":"erika@gmail.com"}"#), "app-1"), None, "no audience");
        assert_eq!(f(&token(r#"{"aud":"app-1","preferred_username":"+4917612345678"}"#), "app-1"), None, "a phone number is no address");
        assert_eq!(f("not a token", "app-1"), None);
    }

    use super::*;

    #[test]
    fn pkce_matches_the_rfc_example() {
        // RFC 7636, appendix B.
        assert_eq!(pkce_challenge("dBjftJeZ4CVP-mB92K27uhbUJU1p1r_wW1gFWFOEjXk"), "E9Melhoa2OwvFrEMTJguCHaoeK1t8URWbuGJSstw-cM");
    }

    #[test]
    fn provider_addresses_need_https_and_the_guard() {
        assert!(check_url("https://login.example.com/token", false).is_err(), "remote host without the switch");
        assert!(check_url("https://login.example.com/token", true).is_ok());
        assert!(check_url("http://login.example.com/token", true).is_err(), "plain http to a remote host");
        assert!(check_url("http://127.0.0.1:9/token", false).is_ok(), "plain http to this machine");
        assert!(check_url("ftp://127.0.0.1/token", false).is_err());
    }

    #[test]
    fn microsoft_addresses_find_their_sign_in() {
        assert_eq!(preset_for_address("a@gmail.com").map(|p| p.key), Some("google"));
        assert_eq!(preset_for_address("a@googlemail.com").map(|p| p.key), Some("google"));
        assert_eq!(preset_for_address("Erika@Hotmail.de").map(|p| p.key), Some("microsoft"));
        assert_eq!(preset_for_address("a@outlook.com").map(|p| p.key), Some("microsoft"));
        assert!(preset_for_address("a@gmx.de").is_none());
        assert!(preset_for_address("no address").is_none());
    }

    #[test]
    fn the_microsoft_preset_asks_for_mail_only() {
        let p = preset("microsoft").unwrap();
        assert!(p.scopes.contains("IMAP.AccessAsUser.All") && p.scopes.contains("SMTP.Send") && p.scopes.contains("offline_access"));
        assert!(!p.scopes.contains("Mail.Read"), "no Graph mail scopes beyond IMAP and SMTP");
        assert!(p.authorize_url.starts_with("https://") && p.token_url.starts_with("https://"));
        // Personal accounts only, as registered.
        assert!(p.authorize_url.contains("/consumers/") && p.token_url.contains("/consumers/"));
        assert_eq!(client_id("microsoft").as_deref(), Some(MICROSOFT_CLIENT_ID));
    }
}
