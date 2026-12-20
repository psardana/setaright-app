// SPDX-License-Identifier: GPL-3.0-or-later
//! Mail server settings from Thunderbird's ISPDB (`third_party/ispdb`,
//! MPL-2.0, commit 8950b3e of 5 November 2026), embedded unchanged.
//!
//! Only safe settings are taken: IMAP over TLS (port 993 style; the mail
//! reader does not do STARTTLS for IMAP), SMTP over TLS or STARTTLS, and a
//! password login. Entries with only unencrypted connections, POP only, or
//! OAuth only give nothing here. Nothing is looked up online: no question to
//! `autoconfig.thunderbird.net`, no DNS lookup of the provider. The values
//! are Thunderbird's, not checked by Setaright; the login check when a
//! mailbox is added decides whether they work.

use crate::providers::SmtpSecurity;
use std::sync::OnceLock;

include!(concat!(env!("OUT_DIR"), "/ispdb_files.rs"));

/// What the provider wants as the login name.
#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub enum Login {
    /// The whole e-mail address (`%EMAILADDRESS%`).
    Address,
    /// The part before the `@` (`%EMAILLOCALPART%`).
    LocalPart,
}

/// One provider's safe settings, as read from its file.
#[derive(Debug, Clone, PartialEq, Eq)]
pub struct Entry {
    /// The ISPDB file it came from.
    pub file: &'static str,
    pub name: String,
    /// Address endings, in lower case.
    pub domains: Vec<String>,
    /// Host names; `%EMAILDOMAIN%` stands for the address's domain.
    pub imap_host: String,
    pub imap_port: u16,
    pub smtp_host: String,
    pub smtp_port: u16,
    pub smtp_security: SmtpSecurity,
    pub login: Login,
    /// The provider's own help page, if the file names one.
    pub help: Option<String>,
}

/// Settings for one address, ready for an account.
#[derive(Debug, Clone, PartialEq, Eq)]
pub struct Servers {
    pub name: String,
    pub imap_host: String,
    pub imap_port: u16,
    pub smtp_host: String,
    pub smtp_port: u16,
    pub smtp_security: SmtpSecurity,
    pub username: String,
    pub help: Option<String>,
    pub file: &'static str,
}

fn text<'a>(node: roxmltree::Node<'a, '_>, tag: &str) -> Option<&'a str> {
    node.children().find(|c| c.has_tag_name(tag)).and_then(|c| c.text()).map(str::trim)
}

fn login_of(node: roxmltree::Node<'_, '_>) -> Option<Login> {
    match text(node, "username")? {
        "%EMAILADDRESS%" => Some(Login::Address),
        "%EMAILLOCALPART%" => Some(Login::LocalPart),
        _ => None,
    }
}

/// A server entry is usable if it logs in with a password in the clear
/// (inside the encrypted connection) and its host name is plain.
fn password_login(node: roxmltree::Node<'_, '_>) -> bool {
    node.children().any(|c| c.has_tag_name("authentication") && c.text().map(str::trim) == Some("password-cleartext"))
}

fn plain_host(host: &str) -> bool {
    let host = host.replace("%EMAILDOMAIN%", "example.org");
    host.contains('.') && host.chars().all(|c| c.is_ascii_alphanumeric() || c == '.' || c == '-')
}

/// The providers in one ISPDB file whose settings are safe to use.
pub fn parse(file: &'static str, xml: &str) -> Vec<Entry> {
    let Ok(doc) = roxmltree::Document::parse(xml) else {
        return Vec::new();
    };
    let mut entries = Vec::new();
    for provider in doc.descendants().filter(|n| n.has_tag_name("emailProvider")) {
        let domains: Vec<String> = provider
            .children()
            .filter(|c| c.has_tag_name("domain"))
            .filter_map(|c| c.text())
            .map(|d| d.trim().to_ascii_lowercase())
            .filter(|d| d.contains('.'))
            .collect();
        let imap = provider.children().find(|c| {
            c.has_tag_name("incomingServer")
                && c.attribute("type") == Some("imap")
                && text(*c, "socketType") == Some("SSL")
                && password_login(*c)
                && login_of(*c).is_some()
        });
        let smtp_with = |socket: &str| {
            provider.children().find(|c| {
                c.has_tag_name("outgoingServer")
                    && c.attribute("type") == Some("smtp")
                    && text(*c, "socketType") == Some(socket)
                    && password_login(*c)
                    && login_of(*c).is_some()
            })
        };
        // TLS from the first byte where the provider offers it, else STARTTLS.
        let smtp = smtp_with("SSL").map(|n| (n, SmtpSecurity::Tls)).or_else(|| smtp_with("STARTTLS").map(|n| (n, SmtpSecurity::StartTls)));
        let (Some(imap), Some((smtp, security))) = (imap, smtp) else { continue };
        let (Some(imap_host), Some(smtp_host)) = (text(imap, "hostname"), text(smtp, "hostname")) else { continue };
        let (Some(imap_port), Some(smtp_port)) =
            (text(imap, "port").and_then(|p| p.parse::<u16>().ok()), text(smtp, "port").and_then(|p| p.parse::<u16>().ok()))
        else {
            continue;
        };
        // One login name for reading and sending, as accounts here have one.
        let login = login_of(imap).unwrap();
        if login_of(smtp) != Some(login) || domains.is_empty() || !plain_host(imap_host) || !plain_host(smtp_host) {
            continue;
        }
        let name = text(provider, "displayShortName").or_else(|| text(provider, "displayName")).unwrap_or(file).to_string();
        let help = provider
            .children()
            .find(|c| c.has_tag_name("documentation"))
            .and_then(|c| c.attribute("url"))
            .filter(|u| u.starts_with("https://"))
            .map(str::to_string);
        entries.push(Entry {
            file,
            name,
            domains,
            imap_host: imap_host.to_ascii_lowercase(),
            imap_port,
            smtp_host: smtp_host.to_ascii_lowercase(),
            smtp_port,
            smtp_security: security,
            login,
            help,
        });
    }
    entries
}

/// Every safe entry in the embedded files, read once.
pub fn entries() -> &'static [Entry] {
    static ENTRIES: OnceLock<Vec<Entry>> = OnceLock::new();
    ENTRIES.get_or_init(|| FILES.iter().flat_map(|(file, xml)| parse(file, xml)).collect())
}

/// The ISPDB's settings for this address, if it has safe ones.
pub fn for_address(address: &str) -> Option<Servers> {
    let address = address.trim().to_ascii_lowercase();
    let (local, domain) = address.rsplit_once('@')?;
    if local.is_empty() || !domain.contains('.') {
        return None;
    }
    let entry = entries().iter().find(|e| e.domains.iter().any(|d| d == domain))?;
    let host = |h: &str| h.replace("%emaildomain%", domain);
    Some(Servers {
        name: entry.name.clone(),
        imap_host: host(&entry.imap_host),
        imap_port: entry.imap_port,
        smtp_host: host(&entry.smtp_host),
        smtp_port: entry.smtp_port,
        smtp_security: entry.smtp_security,
        username: match entry.login {
            Login::Address => address.clone(),
            Login::LocalPart => local.to_string(),
        },
        help: entry.help.clone(),
        file: entry.file,
    })
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn all_files_are_embedded_and_read() {
        assert_eq!(FILES.len(), 163);
        // Counted with a separate reader when the files were taken: 109
        // providers offer IMAP over TLS and SMTP with TLS or STARTTLS with a
        // password; a few of those use other login names and are left out.
        let n = entries().len();
        assert!((100..=110).contains(&n), "{n}");
        assert!(entries().iter().all(|e| e.imap_port != 143 && e.smtp_port != 25));
    }

    #[test]
    fn known_providers_get_their_settings_and_login_name() {
        let web = for_address("Erika.Muster@Web.de").unwrap();
        assert_eq!(
            (web.imap_host.as_str(), web.imap_port, web.smtp_host.as_str(), web.smtp_port),
            ("imap.web.de", 993, "smtp.web.de", 465)
        );
        assert_eq!(web.smtp_security, SmtpSecurity::Tls);
        assert_eq!(web.username, "erika.muster", "WEB.DE wants the part before the @");
        let gmx = for_address("erika@gmx.de").unwrap();
        assert_eq!((gmx.imap_host.as_str(), gmx.username.as_str()), ("imap.gmx.net", "erika@gmx.de"));
        for address in ["a@orange.fr", "a@libero.it", "a@wp.pl", "a@seznam.cz", "a@a1.net", "a@bluewin.ch", "a@free.fr", "a@laposte.net"] {
            let s = for_address(address).unwrap_or_else(|| panic!("{address}"));
            assert!(s.imap_port == 993 || s.imap_port > 900, "{address}: {s:?}");
        }
        assert!(for_address("a@interia.pl").is_none());
        assert!(for_address("a@nowhere.example").is_none());
        assert!(for_address("not an address").is_none());
    }

    #[test]
    fn unsafe_settings_are_never_taken() {
        let xml = r#"<clientConfig version="1.1"><emailProvider id="x.example">
            <domain>x.example</domain><displayName>X</displayName>
            <incomingServer type="imap"><hostname>imap.x.example</hostname><port>143</port><socketType>plain</socketType>
              <username>%EMAILADDRESS%</username><authentication>password-cleartext</authentication></incomingServer>
            <outgoingServer type="smtp"><hostname>smtp.x.example</hostname><port>465</port><socketType>SSL</socketType>
              <username>%EMAILADDRESS%</username><authentication>password-cleartext</authentication></outgoingServer>
          </emailProvider></clientConfig>"#;
        assert!(parse("x.xml", xml).is_empty(), "IMAP without TLS");
        let oauth_only = xml
            .replace("<port>143</port><socketType>plain</socketType>", "<port>993</port><socketType>SSL</socketType>")
            .replacen("password-cleartext", "OAuth2", 1);
        assert!(parse("x.xml", &oauth_only).is_empty(), "IMAP with OAuth only");
        let fine = xml.replace("<port>143</port><socketType>plain</socketType>", "<port>993</port><socketType>SSL</socketType>");
        assert_eq!(parse("x.xml", &fine).len(), 1);
        let odd_host = fine.replace("imap.x.example", "imap.x.example evil");
        assert!(parse("x.xml", &odd_host).is_empty());
        assert!(parse("x.xml", "not xml").is_empty());
    }
}

#[cfg(test)]
mod compare {
    /// Where both have a provider, the servers agree with the presets read on
    /// the providers' own pages (11 November 2026). The one difference: for
    /// WEB.DE the ISPDB logs in with the part before the @, the preset with
    /// the whole address. The preset is used first, so it decides.
    #[test]
    fn the_ispdb_agrees_with_the_checked_presets_on_servers() {
        for p in crate::providers::PRESETS {
            for d in p.domains {
                let Some(s) = super::for_address(&format!("a@{d}")) else { continue };
                assert_eq!(
                    (s.imap_host.as_str(), s.imap_port, s.smtp_host.as_str(), s.smtp_port, s.smtp_security),
                    (p.imap_host, p.imap_port, p.smtp_host, p.smtp_port, p.smtp_security),
                    "{d}"
                );
                assert_eq!(s.username == format!("a@{d}"), *d != "web.de", "{d}: {}", s.username);
            }
        }
    }

    /// Providers that take no password from a mail program keep their hint
    /// and never get settings from the ISPDB, even where it has some.
    #[test]
    fn providers_without_password_access_never_get_ispdb_settings() {
        use crate::providers::password_allowed;
        for address in ["a@hotmail.com", "a@outlook.com", "a@tuta.com", "a@proton.me"] {
            assert!(!password_allowed(address), "{address}");
        }
        for address in ["a@orange.fr", "a@wp.pl", "a@seznam.cz", "a@nowhere.example"] {
            assert!(password_allowed(address), "{address}");
        }
    }
}
