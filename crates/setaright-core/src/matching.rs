// SPDX-License-Identifier: GPL-3.0-or-later
//! Ties an incoming message to a stored request. Plain code, no model.
//!
//! Order of the checks:
//! 1. `In-Reply-To` names the request's message id.
//! 2. `References` names it.
//! 3. The message is a delivery report (bounce) that quotes it.
//! 4. Fallback: the sender's domain is the domain the request was written
//!    to (or a subdomain of it, or the other way round), the subject is the
//!    request's subject apart from "Re:"-style prefixes and added text, the
//!    message is not older than the request, and exactly one request fits.
//!
//! A message that fits no request, or fits several in the fallback, is left
//! unmatched. Nothing is guessed.

use crate::store::{MatchedBy, Request};
use setaright_reply::Email;

fn domain_of(address: &str) -> &str {
    address.rsplit_once('@').map(|(_, d)| d).unwrap_or("")
}

/// True if the two domains are the same or one is a subdomain of the other.
fn domains_related(a: &str, b: &str) -> bool {
    if a.is_empty() || b.is_empty() {
        return false;
    }
    let (a, b) = (a.to_ascii_lowercase(), b.to_ascii_lowercase());
    a == b || a.ends_with(&format!(".{b}")) || b.ends_with(&format!(".{a}"))
}

const REPLY_PREFIXES: &[&str] = &[
    "re:",
    "aw:",
    "wg:",
    "fw:",
    "fwd:",
    "antwort:",
    "antw:",
    "sv:",
    "tr:",
    "automatische antwort:",
    "automatic reply:",
    "out of office:",
    "abwesenheitsnotiz:",
];

/// Subject in lower case without reply prefixes and repeated spaces.
fn core_subject(subject: &str) -> String {
    let mut text = subject.split_whitespace().collect::<Vec<_>>().join(" ").to_lowercase();
    loop {
        let before = text.len();
        for prefix in REPLY_PREFIXES {
            if let Some(rest) = text.strip_prefix(prefix) {
                text = rest.trim_start().to_string();
            }
        }
        if text.len() == before {
            return text;
        }
    }
}

/// The shortest request subject that still identifies a thread.
const MIN_SUBJECT_CHARS: usize = 8;

fn subjects_related(reply: &str, request: &str) -> bool {
    let (reply, request) = (core_subject(reply), core_subject(request));
    request.chars().count() >= MIN_SUBJECT_CHARS && reply.contains(&request)
}

fn is_delivery_report(email: &Email) -> bool {
    email.header("Content-Type").is_some_and(|value| {
        let lower = value.to_ascii_lowercase();
        lower.contains("multipart/report") && lower.contains("delivery-status")
    })
}

/// True if the headers alone say the message may belong to a stored request:
/// it references one, comes from a company written to with a matching
/// subject, or is a delivery report (whose body has to be read to know).
/// Used to decide which messages are fetched whole from a mailbox.
pub fn may_belong(headers: &Email, requests: &[Request]) -> bool {
    is_delivery_report(headers) || match_request(headers, b"", requests).is_some()
}

/// Finds the request a message belongs to. `raw` is the message as received.
pub fn match_request<'a>(email: &Email, raw: &[u8], requests: &'a [Request]) -> Option<(&'a Request, MatchedBy)> {
    let in_reply_to = email.message_ids("In-Reply-To");
    let names = |ids: &[String], request: &Request| request.thread_ids.iter().any(|id| ids.contains(id));
    if let Some(request) = requests.iter().find(|r| names(&in_reply_to, r)) {
        return Some((request, MatchedBy::InReplyTo));
    }
    let references = email.message_ids("References");
    if let Some(request) = requests.iter().find(|r| names(&references, r)) {
        return Some((request, MatchedBy::References));
    }
    if is_delivery_report(email) {
        let text = String::from_utf8_lossy(raw);
        if let Some(request) = requests.iter().find(|r| r.thread_ids.iter().any(|id| text.contains(&format!("<{id}>")))) {
            return Some((request, MatchedBy::DeliveryReport));
        }
    }

    let sender_domain = domain_of(&email.from_address);
    let mut candidates = requests.iter().filter(|request| {
        domains_related(sender_domain, domain_of(&request.address))
            && subjects_related(&email.subject, &request.subject)
            && email.date.is_none_or(|date| date >= request.sent_on)
    });
    let first = candidates.next()?;
    if candidates.next().is_some() {
        return None;
    }
    Some((first, MatchedBy::SenderDomainAndSubject))
}

#[cfg(test)]
mod tests {
    use super::*;
    use crate::store::Kind;
    use chrono::NaiveDate;

    fn request(id: i64, address: &str, message_id: &str, subject: &str) -> Request {
        Request {
            id,
            company: format!("Company {id}"),
            address: address.into(),
            kind: Kind::Access,
            sent_on: NaiveDate::from_ymd_opt(2026, 10, 1).unwrap(),
            message_id: message_id.into(),
            subject: subject.into(),
            id_proof_supplied_on: None,
            account_id: None,
            address_source: String::new(),
            template: String::new(),
            by_post: false,
            thread_ids: vec![message_id.into()],
        }
    }

    fn parse(raw: &str) -> Email {
        Email::parse(raw.as_bytes())
    }

    fn matched(raw: &str, requests: &[Request]) -> Option<(i64, MatchedBy)> {
        match_request(&parse(raw), raw.as_bytes(), requests).map(|(r, by)| (r.id, by))
    }

    fn requests() -> Vec<Request> {
        vec![
            request(1, "datenschutz@firma.example", "req-1@example.org", "Auskunft nach Art. 15 DSGVO"),
            request(2, "privacy@shop.example", "req-2@example.org", "Subject access request"),
        ]
    }

    #[test]
    fn in_reply_to_wins_even_from_another_domain() {
        let raw = "From: tickets@helpdesk-vendor.example\nTo: me@example.org\nSubject: [#4711] Your ticket\nDate: Fri, 02 Oct 2026 10:00:00 +0200\nIn-Reply-To: <req-2@example.org>\n\nHello";
        assert_eq!(matched(raw, &requests()), Some((2, MatchedBy::InReplyTo)));
    }

    #[test]
    fn references_are_used_when_in_reply_to_points_elsewhere() {
        let raw = "From: a@firma.example\nTo: me@example.org\nSubject: Re: x\nIn-Reply-To: <other@firma.example>\nReferences: <req-1@example.org> <other@firma.example>\n\nHello";
        assert_eq!(matched(raw, &requests()), Some((1, MatchedBy::References)));
    }

    #[test]
    fn fallback_needs_domain_and_subject() {
        let ok = "From: noreply@mail.firma.example\nTo: me@example.org\nSubject: AW: Auskunft nach Art. 15 DSGVO [Vorgang 88]\nDate: Fri, 02 Oct 2026 10:00:00 +0200\n\nHallo";
        assert_eq!(matched(ok, &requests()), Some((1, MatchedBy::SenderDomainAndSubject)));
        let other_subject =
            "From: news@firma.example\nTo: me@example.org\nSubject: Unsere Herbstangebote\nDate: Fri, 02 Oct 2026 10:00:00 +0200\n\nHallo";
        assert_eq!(matched(other_subject, &requests()), None);
        let other_domain = "From: someone@firma-support.example\nTo: me@example.org\nSubject: AW: Auskunft nach Art. 15 DSGVO\nDate: Fri, 02 Oct 2026 10:00:00 +0200\n\nHallo";
        assert_eq!(matched(other_domain, &requests()), None);
        let too_old = "From: a@firma.example\nTo: me@example.org\nSubject: AW: Auskunft nach Art. 15 DSGVO\nDate: Tue, 01 Sep 2026 10:00:00 +0200\n\nHallo";
        assert_eq!(matched(too_old, &requests()), None);
    }

    #[test]
    fn fallback_refuses_to_choose_between_two_requests() {
        let mut two = requests();
        two.push(request(3, "kundenservice@firma.example", "req-3@example.org", "Auskunft nach Art. 15 DSGVO"));
        let raw = "From: a@firma.example\nTo: me@example.org\nSubject: AW: Auskunft nach Art. 15 DSGVO\nDate: Fri, 02 Oct 2026 10:00:00 +0200\n\nHallo";
        assert_eq!(matched(raw, &two), None);
    }

    #[test]
    fn a_bounce_is_matched_through_the_quoted_message_id() {
        let raw = "From: Mail Delivery System <MAILER-DAEMON@mx.example.org>\nTo: me@example.org\nSubject: Undelivered Mail Returned to Sender\nContent-Type: multipart/report; report-type=delivery-status; boundary=\"b\"\n\n--b\nContent-Type: text/plain\n\nCould not be delivered.\n--b\nContent-Type: text/rfc822-headers\n\nMessage-ID: <req-2@example.org>\nSubject: Subject access request\n--b--\n";
        assert_eq!(matched(raw, &requests()), Some((2, MatchedBy::DeliveryReport)));
    }

    #[test]
    fn a_reply_to_a_reminder_belongs_to_the_request_and_headers_alone_can_tell() {
        let mut list = requests();
        list[0].thread_ids.push("reminder-1@example.org".into());
        let raw = "From: a@elsewhere.example\nTo: me@example.org\nSubject: Ticket\nIn-Reply-To: <reminder-1@example.org>\n\n";
        assert_eq!(matched(raw, &list), Some((1, MatchedBy::InReplyTo)));
        assert!(may_belong(&parse(raw), &list));
        let unrelated = "From: news@other.example\nTo: me@example.org\nSubject: Offers\n\n";
        assert!(!may_belong(&parse(unrelated), &list));
        let bounce_headers = "From: MAILER-DAEMON@mx.example.org\nSubject: Undelivered\nContent-Type: multipart/report; report-type=delivery-status; boundary=\"b\"\n\n";
        assert!(may_belong(&parse(bounce_headers), &list));
    }

    #[test]
    fn subject_prefixes_are_ignored_and_short_subjects_do_not_count() {
        assert_eq!(core_subject("AW: Re:  WG: Auskunft"), "auskunft");
        assert!(subjects_related("Re: Subject access request (Case 7)", "Subject access request"));
        assert!(!subjects_related("Re: Hi", "Hi"));
    }
}
