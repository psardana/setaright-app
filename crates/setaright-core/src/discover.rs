// SPDX-License-Identifier: GPL-3.0-or-later
//! Finding companies in the person's own mailboxes, when they ask for it.
//!
//! Only the sender address and the date of each message are read (see
//! [`imap_reader::senders`]): no subject, no other header field, no text.
//! A sender's domain is looked up among the domains of the directory's
//! records for the person's countries. What is found stays in the local
//! database until the person deletes it. Nothing is drafted or sent here;
//! the screen drafts a letter only for a company the person ticks.

use crate::companies::{Company, Directory};
use crate::imap_reader::{self, ImapTarget};
use crate::secret::SecretStore;
use crate::store::{Account, Store};
use chrono::NaiveDate;
use std::collections::HashMap;
use std::path::Path;

/// Mail services that many people and some small firms use for their
/// address. A record whose address is at one of these says nothing about
/// who a sender is, so these domains are never matched.
const SHARED_MAIL_DOMAINS: &[&str] = &[
    "gmail.com",
    "googlemail.com",
    "gmx.net",
    "gmx.de",
    "gmx.at",
    "gmx.ch",
    "gmx.com",
    "web.de",
    "t-online.de",
    "outlook.com",
    "outlook.de",
    "hotmail.com",
    "hotmail.de",
    "live.com",
    "live.de",
    "msn.com",
    "yahoo.com",
    "yahoo.de",
    "aol.com",
    "aol.de",
    "icloud.com",
    "me.com",
    "mac.com",
    "posteo.de",
    "mailbox.org",
    "freenet.de",
    "arcor.de",
    "proton.me",
    "protonmail.com",
    "tuta.com",
    "tutanota.com",
    "orange.fr",
    "wanadoo.fr",
    "free.fr",
    "sfr.fr",
    "laposte.net",
    "libero.it",
    "virgilio.it",
    "wp.pl",
    "o2.pl",
    "onet.pl",
    "interia.pl",
    "seznam.cz",
    "email.cz",
];

/// One company found in one mailbox.
#[derive(Debug, Clone, PartialEq, Eq)]
pub struct Hit {
    pub slug: String,
    /// Date of the newest message from the company, if any had a date.
    pub last_seen: Option<NaiveDate>,
    /// How many messages came from the company.
    pub messages: usize,
    /// The company's own addresses these messages came from, with how many
    /// came from each, most first; at most five. Offered when the
    /// directory has no address to write to.
    pub addresses: Vec<(String, usize)>,
}

/// The host of a web address: no scheme, path, port or leading `www.`.
fn host_of(url: &str) -> Option<String> {
    let rest = url.trim().split_once("://").map_or(url.trim(), |(_, r)| r);
    let host = rest.split(['/', '?', '#']).next()?.split(':').next()?.trim().to_lowercase();
    let host = host.strip_prefix("www.").unwrap_or(&host).to_string();
    host.contains('.').then_some(host)
}

/// `Shop <News@Shop.example>` → `news@shop.example`.
fn bare_address(sender: &str) -> String {
    let inner = sender.rsplit_once('<').map_or(sender, |(_, r)| r);
    inner.trim().trim_end_matches('>').trim().to_lowercase()
}

fn domain_of_address(address: &str) -> Option<String> {
    address.rsplit_once('@').map(|(_, d)| d.trim().trim_end_matches('>').to_lowercase()).filter(|d| d.contains('.'))
}

fn record_domains(company: &Company) -> Vec<String> {
    let mut domains: Vec<String> = company
        .email
        .as_deref()
        .and_then(domain_of_address)
        .into_iter()
        .chain(company.web.as_deref().and_then(host_of))
        .filter(|d| !SHARED_MAIL_DOMAINS.contains(&d.as_str()))
        .collect();
    domains.sort();
    domains.dedup();
    domains
}

/// Domain → the one record it belongs to. A domain claimed by two records
/// is left out: a sender there could be either.
fn domain_index<'a>(directory: &'a Directory, countries: &'a [String]) -> HashMap<String, &'a str> {
    let mut claims: HashMap<String, Vec<&str>> = HashMap::new();
    for company in directory.in_countries(countries) {
        for domain in record_domains(company) {
            let slugs = claims.entry(domain).or_default();
            if !slugs.contains(&company.slug.as_str()) {
                slugs.push(&company.slug);
            }
        }
    }
    claims.into_iter().filter(|(_, s)| s.len() == 1).map(|(d, s)| (d, s[0])).collect()
}

/// The record a sender belongs to: its domain, or a domain above it
/// (`news.shop.example` belongs to `shop.example`), never a bare ending.
fn company_for<'a>(sender: &str, index: &HashMap<String, &'a str>) -> Option<&'a str> {
    let mut domain = domain_of_address(sender)?;
    loop {
        if let Some(slug) = index.get(&domain) {
            return Some(slug);
        }
        let (_, parent) = domain.split_once('.')?;
        if !parent.contains('.') {
            return None;
        }
        domain = parent.to_string();
    }
}

/// The directory's companies among these senders, newest first.
pub fn match_senders(directory: &Directory, countries: &[String], senders: &[(String, Option<NaiveDate>)]) -> Vec<Hit> {
    let index = domain_index(directory, countries);
    let mut hits: HashMap<&str, Hit> = HashMap::new();
    for (sender, date) in senders {
        let Some(slug) = company_for(sender, &index) else { continue };
        let hit = hits.entry(slug).or_insert_with(|| Hit { slug: slug.to_string(), last_seen: None, messages: 0, addresses: Vec::new() });
        hit.messages += 1;
        hit.last_seen = hit.last_seen.max(*date);
        let address = bare_address(sender);
        match hit.addresses.iter_mut().find(|(a, _)| *a == address) {
            Some((_, n)) => *n += 1,
            None => hit.addresses.push((address, 1)),
        }
    }
    let mut hits: Vec<Hit> = hits.into_values().collect();
    for hit in &mut hits {
        hit.addresses.sort_by(|a, b| b.1.cmp(&a.1).then_with(|| a.0.cmp(&b.0)));
        hit.addresses.truncate(5);
    }
    hits.sort_by(|a, b| b.last_seen.cmp(&a.last_seen).then_with(|| a.slug.cmp(&b.slug)));
    hits
}

/// What one mailbox gave.
#[derive(Debug, Clone, Default)]
pub struct Scan {
    /// Messages whose sender was looked at.
    pub senders: usize,
    pub hits: Vec<Hit>,
}

/// Reads sender and date of every message in the account's inbox, matches
/// them against the directory and stores the result for this account
/// (replacing an earlier one).
pub fn scan_account(
    store: &Store,
    secrets: &dyn SecretStore,
    account: &Account,
    directory: &Directory,
    countries: &[String],
    local_test_ca: Option<&Path>,
) -> Result<Scan, String> {
    if !account.can_connect() {
        return Err(format!("the account `{}` has no mail connection", account.label));
    }
    let password = crate::oauth::login_secret(account, secrets, local_test_ca)?;
    let senders = imap_reader::senders(
        &ImapTarget {
            host: &account.imap_host,
            port: account.imap_port,
            username: &account.username,
            mailbox: "INBOX",
            remote_allowed: account.remote_allowed,
            local_test_ca,
            bearer: account.oauth.is_some(),
        },
        &password,
        None,
    )?;
    drop(password);
    let hits = match_senders(directory, countries, &senders);
    store.replace_found(account.id, &hits)?;
    Ok(Scan { senders: senders.len(), hits })
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn hosts_and_domains_are_read_plainly() {
        assert_eq!(host_of("https://www.Shop.example/datenschutz?x=1").as_deref(), Some("shop.example"));
        assert_eq!(host_of("shop.example:8443/x").as_deref(), Some("shop.example"));
        assert_eq!(host_of("localhost"), None);
        assert_eq!(domain_of_address("News <info@Mail.Shop.example>").as_deref(), Some("mail.shop.example"));
        assert_eq!(domain_of_address("nobody"), None);
    }

    #[test]
    fn senders_are_matched_by_domain_and_never_by_a_shared_mail_service() {
        let mut index = HashMap::new();
        index.insert("shop.example".to_string(), "shop");
        index.insert("bank.example".to_string(), "bank");
        assert_eq!(company_for("info@shop.example", &index), Some("shop"));
        assert_eq!(company_for("news@mail.shop.example", &index), Some("shop"));
        assert_eq!(company_for("x@notshop.example", &index), None);
        assert_eq!(company_for("x@example", &index), None);
        assert_eq!(company_for("friend@gmail.com", &index), None);
    }

    #[test]
    fn the_addresses_a_company_wrote_from_are_kept_most_first() {
        assert_eq!(bare_address("Shop News <News@Shop.example>"), "news@shop.example");
        let mut index = HashMap::new();
        index.insert("shop.example".to_string(), "shop");
        let senders = ["no-reply@shop.example", "Shop <NO-REPLY@shop.example>", "help@shop.example", "friend@gmail.com"];
        let mut hits: HashMap<&str, Hit> = HashMap::new();
        for sender in senders {
            let Some(slug) = company_for(sender, &index) else {
                continue;
            };
            let hit = hits.entry(slug).or_insert_with(|| Hit { slug: slug.into(), last_seen: None, messages: 0, addresses: Vec::new() });
            hit.messages += 1;
            let address = bare_address(sender);
            match hit.addresses.iter_mut().find(|(a, _)| *a == address) {
                Some((_, n)) => *n += 1,
                None => hit.addresses.push((address, 1)),
            }
        }
        let shop = &hits["shop"];
        assert_eq!(shop.messages, 3);
        assert!(shop.addresses.contains(&("no-reply@shop.example".to_string(), 2)));
        assert!(shop.addresses.contains(&("help@shop.example".to_string(), 1)));
    }
}
