// SPDX-License-Identifier: GPL-3.0-or-later
//! Server settings for common mail providers, as data only. Nothing here
//! connects anywhere. A preset fills in host names and ports for
//! `setaright account add`; a remote host still needs `--allow-remote-host`.
//!
//! Every value was read on the provider's own help page on 11 November 2026
//! unless the entry says `confirmed: false`. Providers change these pages;
//! check the page named in `source` before relying on a value.

/// How the SMTP connection is secured.
#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub enum SmtpSecurity {
    /// TLS from the first byte (usually port 465).
    Tls,
    /// Plain connection upgraded with STARTTLS before login (usually port
    /// 587). The upgrade is required; without it nothing is sent.
    StartTls,
}

impl SmtpSecurity {
    pub fn as_str(self) -> &'static str {
        match self {
            SmtpSecurity::Tls => "tls",
            SmtpSecurity::StartTls => "starttls",
        }
    }

    pub fn parse(text: &str) -> Option<SmtpSecurity> {
        match text {
            "tls" => Some(SmtpSecurity::Tls),
            "starttls" => Some(SmtpSecurity::StartTls),
            _ => None,
        }
    }
}

pub struct Preset {
    pub key: &'static str,
    /// The address endings this preset is for.
    pub domains: &'static [&'static str],
    pub name: &'static str,
    pub imap_host: &'static str,
    pub imap_port: u16,
    pub smtp_host: &'static str,
    pub smtp_port: u16,
    pub smtp_security: SmtpSecurity,
    /// What the person has to switch on or create at the provider.
    pub note: &'static str,
    /// False if a value could not be read on the provider's own page.
    pub confirmed: bool,
    /// What exactly is not confirmed, if anything.
    pub unconfirmed: &'static str,
    pub source: &'static str,
}

pub const PRESETS: &[Preset] = &[
    Preset {
        key: "gmx",
        domains: &["gmx.net", "gmx.de", "gmx.at", "gmx.ch"],
        name: "GMX",
        imap_host: "imap.gmx.net",
        imap_port: 993,
        smtp_host: "mail.gmx.net",
        smtp_port: 465,
        smtp_security: SmtpSecurity::Tls,
        note: "Switch on POP3/IMAP access in the GMX settings first.",
        confirmed: true,
        unconfirmed: "Whether an account with two-step login needs an app-specific password is not stated on the page read.",
        source: "https://hilfe.gmx.net/pop-imap/imap/imap-serverdaten.html",
    },
    Preset {
        key: "webde",
        domains: &["web.de"],
        name: "WEB.DE",
        imap_host: "imap.web.de",
        imap_port: 993,
        smtp_host: "smtp.web.de",
        smtp_port: 465,
        smtp_security: SmtpSecurity::Tls,
        note: "Switch on POP3/IMAP access in the WEB.DE settings first.",
        confirmed: true,
        unconfirmed: "Whether an account with two-step login needs an app-specific password is not stated on the page read.",
        source: "https://hilfe.web.de/pop-imap/imap/imap-serverdaten.html",
    },
    Preset {
        key: "gmail",
        domains: &["gmail.com", "googlemail.com"],
        name: "Gmail",
        imap_host: "imap.gmail.com",
        imap_port: 993,
        smtp_host: "smtp.gmail.com",
        smtp_port: 465,
        smtp_security: SmtpSecurity::Tls,
        note: "IMAP is always on. Signing in with a password needs 2-Step Verification and an app password; Google says app passwords are not recommended.",
        confirmed: true,
        unconfirmed: "",
        source: "https://developers.google.com/workspace/gmail/imap/imap-smtp and https://support.google.com/mail/answer/7126229",
    },
    Preset {
        key: "icloud",
        domains: &["icloud.com", "me.com", "mac.com"],
        name: "iCloud Mail",
        imap_host: "imap.mail.me.com",
        imap_port: 993,
        smtp_host: "smtp.mail.me.com",
        smtp_port: 587,
        smtp_security: SmtpSecurity::StartTls,
        note: "Generate an app-specific password for your Apple Account and use it here.",
        confirmed: true,
        unconfirmed: "",
        source: "https://support.apple.com/en-us/102525",
    },
    Preset {
        key: "t-online",
        domains: &["t-online.de", "magenta.de"],
        name: "T-Online (Telekom Mail)",
        imap_host: "secureimap.t-online.de",
        imap_port: 993,
        smtp_host: "securesmtp.t-online.de",
        smtp_port: 465,
        smtp_security: SmtpSecurity::Tls,
        note: "Mail programs need the separate \"Passwort für E-Mail-Programme\", set in the Telekom customer centre. From abroad, Telekom allows only its own app and webmail.",
        confirmed: true,
        unconfirmed: "",
        source: "https://www.telekom.de/hilfe/apps-dienste/e-mail/posteingang-postausgang-server and https://www.telekom.de/hilfe/apps-dienste/e-mail/programm-passwort-verwalten (read 15 December 2026)",
    },
    Preset {
        key: "mailbox",
        domains: &["mailbox.org"],
        name: "mailbox.org",
        imap_host: "imap.mailbox.org",
        imap_port: 993,
        smtp_host: "smtp.mailbox.org",
        smtp_port: 465,
        smtp_security: SmtpSecurity::Tls,
        note: "User name is the main address. With two-factor login an application password is needed.",
        confirmed: true,
        unconfirmed: "The application-password requirement with two-factor login comes from a search summary, not from the page read.",
        source: "https://kb.mailbox.org/de/privat/e-mail/e-mail-konfiguration/",
    },
    Preset {
        key: "posteo",
        domains: &["posteo.de", "posteo.net", "posteo.at", "posteo.ch", "posteo.eu"],
        name: "Posteo",
        imap_host: "posteo.de",
        imap_port: 993,
        smtp_host: "posteo.de",
        smtp_port: 465,
        smtp_security: SmtpSecurity::Tls,
        note: "User name is the full Posteo address. Create an app password and use it for both servers.",
        confirmed: true,
        unconfirmed: "",
        source: "https://posteo.de/en/help/how-do-i-set-up-posteo-in-an-email-client-pop3-imap-and-smtp",
    },
];

fn domain_of(address: &str) -> String {
    address.rsplit_once('@').map(|(_, d)| d.trim().to_ascii_lowercase()).unwrap_or_default()
}

/// The preset for an e-mail address, by its domain.
pub fn for_address(address: &str) -> Option<&'static Preset> {
    let domain = domain_of(address);
    PRESETS.iter().find(|p| p.domains.contains(&domain.as_str()))
}

/// What to do at a provider that has no preset here (server names not
/// confirmed), or that cannot be used with a password at all.
pub struct Hint {
    /// Short name, also used to find the hint's text in the language files
    /// (`provider-hint-KEY`).
    pub key: &'static str,
    pub name: &'static str,
    pub domains: &'static [&'static str],
    pub text: &'static str,
    /// How this account has to be added.
    pub way: Way,
}

#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub enum Way {
    /// Password or app password; server names have to be typed in.
    Password,
    /// Only browser sign-in works (`--oauth`).
    BrowserOnly,
    /// No access for programs at all: letters are handed to the person's
    /// own mail program (`--hand-only`).
    HandOnly,
}

/// From the provider research of 11 November 2026 (mail-providers-eu.md in
/// the shared notes). Marked there as primary source, secondary or
/// unconfirmed; the texts say "reportedly" where it was not confirmed.
pub const HINTS: &[Hint] = &[
    Hint {
        key: "microsoft",
        name: "Outlook.com, Hotmail, Live",
        domains: &[
            "outlook.com",
            "outlook.de",
            "hotmail.com",
            "hotmail.de",
            "hotmail.fr",
            "hotmail.it",
            "hotmail.es",
            "hotmail.co.uk",
            "live.com",
            "live.de",
            "live.fr",
            "live.nl",
            "msn.com",
        ],
        text: "Microsoft no longer accepts passwords from mail programs (since 16 September 2024). Add this account with browser sign-in: --oauth microsoft.",
        way: Way::BrowserOnly,
    },
    Hint {
        key: "yahoo",
        name: "Yahoo, AOL",
        domains: &["yahoo.com", "yahoo.de", "yahoo.fr", "yahoo.it", "yahoo.es", "yahoo.co.uk", "aol.com", "aol.de"],
        text: "Create an app password in your Yahoo/AOL account security settings and use it here.",
        way: Way::Password,
    },
    Hint {
        key: "orange",
        name: "Orange",
        domains: &["orange.fr", "wanadoo.fr"],
        text: "Reportedly: switch on POP/IMAP access in the account security settings (may need the home Livebox network) and create the password for third-party mail programs.",
        way: Way::Password,
    },
    Hint {
        key: "libero",
        name: "Libero, Virgilio",
        domains: &["libero.it", "inwind.it", "iol.it", "blu.it", "giallo.it", "virgilio.it"],
        text: "With two-step login, Libero needs an app-specific password (\"Password Sicura specifica per app\"). Reportedly IMAP can be limited on free accounts.",
        way: Way::Password,
    },
    Hint {
        key: "wp",
        name: "WP, o2",
        domains: &["wp.pl", "o2.pl"],
        text: "Reportedly: switch on IMAP under Opcje > IMAP/POP; with two-step login use the password for mail programs.",
        way: Way::Password,
    },
    Hint {
        key: "onet",
        name: "Onet",
        domains: &["onet.pl", "op.pl"],
        text: "Reportedly: switch on IMAP in Ustawienia > Konto; with two-step login use an app password.",
        way: Way::Password,
    },
    Hint {
        key: "interia",
        name: "Interia",
        domains: &["interia.pl"],
        text: "Reportedly: set \"korzystam z programu pocztowego\" to TAK. Two-step login reportedly blocks mail programs completely.",
        way: Way::Password,
    },
    Hint {
        key: "seznam",
        name: "Seznam",
        domains: &["seznam.cz", "email.cz", "post.cz"],
        text: "With two-step login Seznam needs a separate access password for mail programs. Browser sign-in exists at Seznam but is not built here yet.",
        way: Way::Password,
    },
    Hint {
        key: "tuta",
        name: "Tuta",
        domains: &["tuta.com", "tutanota.com", "tutanota.de", "tuta.io", "keemail.me"],
        text: "Tuta lets no mail program into the mailbox. Add the account with --hand-only: Setaright prepares each letter and you send it from Tuta.",
        way: Way::HandOnly,
    },
    Hint {
        key: "proton",
        name: "Proton",
        domains: &["proton.me", "protonmail.com", "protonmail.ch", "pm.me"],
        text: "Proton lets mail programs in only through Proton Bridge on paid plans. Without it, add the account with --hand-only.",
        way: Way::HandOnly,
    },
];

/// The hint for an address: a preset's note, or a hint from the list.
/// The provider's name and the key of its hint (a preset's or a hint's
/// `key`), for screens that say the hint in the person's language.
pub fn hint_key_for(address: &str) -> Option<(&'static str, &'static str)> {
    if let Some(p) = for_address(address) {
        return Some((p.name, p.key));
    }
    let domain = domain_of(address);
    HINTS.iter().find(|h| h.domains.contains(&domain.as_str())).map(|h| (h.name, h.key))
}

pub fn hint_for(address: &str) -> Option<(&'static str, &'static str, Way)> {
    if let Some(p) = for_address(address) {
        return Some((p.name, p.note, Way::Password));
    }
    let domain = domain_of(address);
    HINTS.iter().find(|h| h.domains.contains(&domain.as_str())).map(|h| (h.name, h.text, h.way))
}

/// False for providers that take no password from a mail program at all
/// (browser sign-in only, or no access for programs). Server settings from
/// elsewhere (the ISPDB) are never used for them.
pub fn password_allowed(address: &str) -> bool {
    !matches!(hint_for(address).map(|h| h.2), Some(Way::BrowserOnly | Way::HandOnly))
}

pub fn preset(key: &str) -> Option<&'static Preset> {
    PRESETS.iter().find(|p| p.key.eq_ignore_ascii_case(key))
}

/// The presets as text for `setaright providers`.
pub fn table() -> String {
    let mut out = String::from("Server settings read on the providers' own help pages on 2026-11-11. Data only; nothing connects.\n\n");
    for p in PRESETS {
        out.push_str(&format!(
            "{} (--preset {})\n  IMAP  {}:{}  TLS\n  SMTP  {}:{}  {}\n  You:  {}\n",
            p.name,
            p.key,
            p.imap_host,
            p.imap_port,
            p.smtp_host,
            p.smtp_port,
            match p.smtp_security {
                SmtpSecurity::Tls => "TLS",
                SmtpSecurity::StartTls => "STARTTLS (required)",
            },
            p.note
        ));
        if !p.confirmed {
            out.push_str("  UNCONFIRMED: ");
            out.push_str(p.unconfirmed);
            out.push('\n');
        } else if !p.unconfirmed.is_empty() {
            out.push_str("  Not confirmed: ");
            out.push_str(p.unconfirmed);
            out.push('\n');
        }
        out.push_str(&format!("  Source: {}\n\n", p.source));
    }
    out
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn presets_are_complete_and_use_encrypted_ports() {
        let keys: Vec<&str> = PRESETS.iter().map(|p| p.key).collect();
        assert_eq!(keys, ["gmx", "webde", "gmail", "icloud", "t-online", "mailbox", "posteo"]);
        for p in PRESETS {
            assert_eq!(p.imap_port, 993, "{}", p.key);
            assert!(matches!(p.smtp_port, 465 | 587), "{}", p.key);
            assert_eq!(p.smtp_port == 465, p.smtp_security == SmtpSecurity::Tls, "{}", p.key);
            assert!(!p.note.is_empty() && p.source.starts_with("https://"), "{}", p.key);
            if !p.confirmed {
                assert!(!p.unconfirmed.is_empty(), "{} must say what is unconfirmed", p.key);
            }
        }
        assert!(preset("t-online").unwrap().confirmed);
        assert!(preset("GMX").is_some());
        assert!(preset("yahoo").is_none());
        assert!(table().contains("Not confirmed"));
    }

    #[test]
    fn an_address_finds_its_preset_or_hint() {
        assert_eq!(for_address("Erika@GMX.de").unwrap().key, "gmx");
        assert_eq!(for_address("x@googlemail.com").unwrap().key, "gmail");
        assert!(for_address("x@example.org").is_none());
        assert_eq!(hint_for("x@hotmail.de").unwrap().2, Way::BrowserOnly);
        assert_eq!(hint_for("x@tuta.com").unwrap().2, Way::HandOnly);
        assert_eq!(hint_for("x@web.de").unwrap().0, "WEB.DE");
        assert!(hint_for("x@example.org").is_none());
        let mut seen = std::collections::HashSet::new();
        for d in PRESETS.iter().flat_map(|p| p.domains.iter()).chain(HINTS.iter().flat_map(|h| h.domains.iter())) {
            assert!(seen.insert(*d), "{d} listed twice");
        }
    }
}
