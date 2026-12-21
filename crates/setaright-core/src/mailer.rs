// SPDX-License-Identifier: GPL-3.0-or-later
//! Sends one message over SMTP with TLS. Protocol handling is the `lettre`
//! crate; this file builds the message and decides where it may go.
//!
//! The connection is always encrypted: TLS from the first byte, or STARTTLS
//! that must succeed before login. The certificate is always checked. The
//! same this-machine-only guard as for reading applies.

use crate::providers::SmtpSecurity;
use crate::secret::Secret;
use crate::store::Account;
use crate::tls;
use lettre::message::Mailbox;
use lettre::message::header::ContentType;
use lettre::transport::smtp::authentication::{Credentials, Mechanism};
use lettre::transport::smtp::client::{Certificate, Tls, TlsParameters};
use lettre::transport::smtp::extension::ClientId;
use lettre::{Message, SmtpTransport, Transport};
use std::collections::hash_map::RandomState;
use std::hash::{BuildHasher, Hasher};
use std::net::Ipv4Addr;
use std::path::Path;
use std::time::Duration;

/// A message ready to go out, exactly as the person saw it.
#[derive(Debug, Clone, PartialEq, Eq)]
pub struct Outgoing {
    pub from_name: String,
    pub from_address: String,
    pub to_address: String,
    pub subject: String,
    pub body: String,
    /// Without angle brackets.
    pub message_id: String,
    pub in_reply_to: Option<String>,
    pub references: Vec<String>,
}

/// A fresh message id on the sender's own domain.
pub fn new_message_id(from_address: &str) -> String {
    let random: String = (0..2).map(|_| format!("{:016x}", RandomState::new().build_hasher().finish())).collect();
    let domain = from_address.rsplit_once('@').map(|(_, d)| d).unwrap_or("localhost");
    format!("setaright.{random}@{domain}")
}

/// The complete message as text, for the person to read before sending.
pub fn review_text(message: &Outgoing) -> String {
    let mut out = String::new();
    out.push_str(&format!("From:    {} <{}>\n", message.from_name, message.from_address));
    out.push_str(&format!("To:      {}\n", message.to_address));
    out.push_str(&format!("Subject: {}\n", message.subject));
    if let Some(id) = &message.in_reply_to {
        out.push_str(&format!("In reply to message: <{id}>\n"));
    }
    out.push_str("\n----------------------------------------------------------------\n");
    out.push_str(&message.body);
    out.push_str("\n----------------------------------------------------------------\n");
    out
}

fn build(message: &Outgoing) -> Result<Message, String> {
    let from = Mailbox::new(
        Some(message.from_name.clone()),
        message.from_address.parse().map_err(|e| format!("sender address {}: {e}", message.from_address))?,
    );
    let to: Mailbox = message.to_address.parse().map_err(|e| format!("recipient address {}: {e}", message.to_address))?;
    let mut builder = Message::builder()
        .from(from)
        .to(to)
        .subject(message.subject.clone())
        .message_id(Some(format!("<{}>", message.message_id)))
        .header(ContentType::TEXT_PLAIN);
    if let Some(id) = &message.in_reply_to {
        builder = builder.in_reply_to(format!("<{id}>"));
    }
    if !message.references.is_empty() {
        let list: Vec<String> = message.references.iter().map(|id| format!("<{id}>")).collect();
        builder = builder.references(list.join(" "));
    }
    builder.body(message.body.clone()).map_err(|e| format!("could not build the message: {e}"))
}

/// The message as an e-mail file that mail programs open as a draft to be
/// sent (`X-Unsent: 1`, understood by Thunderbird and classic Outlook).
pub fn eml_bytes(message: &Outgoing) -> Result<Vec<u8>, String> {
    let mut bytes = b"X-Unsent: 1\r\n".to_vec();
    bytes.extend_from_slice(&build(message)?.formatted());
    Ok(bytes)
}

/// Percent-encodes everything but unreserved characters (RFC 3986), so a
/// space becomes `%20` as mail programs expect in a mailto link.
fn percent(text: &str) -> String {
    text.bytes()
        .map(|b| match b {
            b'A'..=b'Z' | b'a'..=b'z' | b'0'..=b'9' | b'-' | b'.' | b'_' | b'~' => (b as char).to_string(),
            _ => format!("%{b:02X}"),
        })
        .collect()
}

/// A mailto link with recipient, subject and body (RFC 6068). Works in
/// every mail program; carries no Message-ID.
pub fn mailto(message: &Outgoing) -> String {
    let body = message.body.replace("\r\n", "\n").replace('\n', "\r\n");
    format!("mailto:{}?subject={}&body={}", percent(&message.to_address), percent(&message.subject), percent(&body))
}

/// Logs in to the SMTP server and out again, sending nothing.
pub fn check_login(account: &Account, password: &Secret, local_test_ca: Option<&Path>) -> Result<(), String> {
    let transport = transport(account, password, local_test_ca)?;
    match transport.test_connection() {
        Ok(true) => Ok(()),
        Ok(false) => Err("the mail server did not answer".to_string()),
        Err(e) => Err(format!("sending: {e}")),
    }
}

/// Sends the message through the account's SMTP server.
pub fn send(account: &Account, password: &Secret, local_test_ca: Option<&Path>, message: &Outgoing) -> Result<(), String> {
    let email = build(message)?;
    transport(account, password, local_test_ca)?
        .send(&email)
        .map(|_| ())
        .map_err(|e| format!("the mail server did not accept the message: {e}"))
}

fn transport(account: &Account, password: &Secret, local_test_ca: Option<&Path>) -> Result<SmtpTransport, String> {
    tls::check_host_allowed(&account.smtp_host, account.remote_allowed)?;

    // Bundled roots, certificate and host name always checked. The local
    // test authority is added only for this machine.
    let mut parameters = TlsParameters::builder(account.smtp_host.clone());
    if let Some(path) = local_test_ca {
        if !tls::is_loopback_host(&account.smtp_host) {
            return Err(format!("a local test certificate authority can only be used with this machine, not with {}", account.smtp_host));
        }
        let pem = std::fs::read(path).map_err(|e| format!("{}: {e}", path.display()))?;
        parameters = parameters.add_root_certificate(Certificate::from_pem(&pem).map_err(|e| format!("{}: {e}", path.display()))?);
    }
    let parameters = parameters.build_rustls().map_err(|e| format!("TLS settings: {e}"))?;
    let security = match account.smtp_security {
        SmtpSecurity::Tls => Tls::Wrapper(parameters),
        SmtpSecurity::StartTls => Tls::Required(parameters),
    };
    // The greeting to the server says `[127.0.0.1]`, as Thunderbird does,
    // and not this computer's name, which often contains the maintainer's name.
    let transport = SmtpTransport::builder_dangerous(account.smtp_host.clone())
        .hello_name(ClientId::Ipv4(Ipv4Addr::LOCALHOST))
        .port(account.smtp_port)
        .tls(security)
        .credentials(Credentials::new(account.username.clone(), password.expose().to_string()))
        // An OAuth account signs in with its access token (XOAUTH2) and
        // never with a password mechanism.
        .authentication(if account.oauth.is_some() { vec![Mechanism::Xoauth2] } else { vec![Mechanism::Plain, Mechanism::Login] })
        .timeout(Some(Duration::from_secs(60)))
        .build();
    Ok(transport)
}

#[cfg(test)]
mod tests {
    use super::*;

    fn message() -> Outgoing {
        Outgoing {
            from_name: "Erika Mustermann".into(),
            from_address: "erika.mustermann@example.org".into(),
            to_address: "datenschutz@firma.example".into(),
            subject: "Auskunft nach Art. 15 DSGVO".into(),
            body: "Sehr geehrte Damen und Herren,\n\nhiermit bitte ich um Auskunft.\n\nMit freundlichen Grüßen".into(),
            message_id: "setaright.abc@example.org".into(),
            in_reply_to: None,
            references: vec![],
        }
    }

    #[test]
    fn message_ids_are_fresh_and_on_the_senders_domain() {
        let a = new_message_id("erika@example.org");
        let b = new_message_id("erika@example.org");
        assert_ne!(a, b);
        assert!(a.starts_with("setaright.") && a.ends_with("@example.org"));
        assert!(!a.contains(['<', '>', ' ']));
    }

    #[test]
    fn the_review_text_shows_everything_that_goes_out() {
        let text = review_text(&message());
        for part in [
            "From:    Erika Mustermann <erika.mustermann@example.org>",
            "To:      datenschutz@firma.example",
            "Subject: Auskunft nach Art. 15 DSGVO",
            "hiermit bitte ich um Auskunft.",
            "Mit freundlichen Grüßen",
        ] {
            assert!(text.contains(part), "{part}");
        }
    }

    #[test]
    fn the_built_message_carries_our_message_id_and_thread_headers() {
        let mut m = message();
        m.in_reply_to = Some("req-1@example.org".into());
        m.references = vec!["req-1@example.org".into()];
        let raw = String::from_utf8(build(&m).unwrap().formatted()).unwrap();
        assert!(raw.contains("Message-ID: <setaright.abc@example.org>"));
        assert!(raw.contains("In-Reply-To: <req-1@example.org>"));
        assert!(raw.contains("References: <req-1@example.org>"));
        assert!(raw.contains("To: datenschutz@firma.example"));
    }
}
