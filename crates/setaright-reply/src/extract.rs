// SPDX-License-Identifier: GPL-3.0-or-later
//! Field extraction in plain code: ticket numbers, dates, kind of ID proof.

use crate::email::Email;
use crate::labels::IdKind;
use chrono::NaiveDate;
use regex::Regex;
use std::sync::LazyLock;

static TICKET_LABELLED: LazyLock<Regex> = LazyLock::new(|| {
    Regex::new(concat!(
        r"(?i)\b(?:ticket(?:nummer|-?nr\.?|[ -]?id| number| no\.?)?|vorgangsnummer|vorgangs-?nr\.?|vorgang|",
        r"aktenzeichen|az\.|referenznummer|referenz|reference number|reference no\.?|reference|ref\.|",
        r"case number|case id|case no\.?|case|request id|request number|fallnummer|bearbeitungsnummer|",
        r"anfragenummer|unser zeichen|our ref(?:erence)?\.?)",
        r"[ \t]*[:#]?[ \t]*#?[ \t]*([A-Za-z0-9][A-Za-z0-9._/\-]{2,30})"
    ))
    .unwrap()
});
static TICKET_BRACKET: LazyLock<Regex> = LazyLock::new(|| {
    // "[Ticket#123]", "[Ticket: 123]", "[Case 123]", "(#123)", "[HB-448120]".
    // The word before the number needs a separator, so that the first letter
    // of "HB-448120" is not taken for such a word.
    Regex::new(r"[\[(](?:[A-Za-z]+[ \t]*[#:][ \t]*|[A-Za-z]+[ \t]+|#[ \t]*)?([A-Z0-9][A-Z0-9\-]{3,30})[\])]").unwrap()
});
static TICKET_HASH: LazyLock<Regex> = LazyLock::new(|| Regex::new(r"#([0-9]{4,})\b").unwrap());

fn plausible_ticket(token: &str) -> Option<String> {
    let token = token.trim_end_matches(['.', ',', ';', ':', ')', '/', '-']);
    let digits = token.chars().filter(|c| c.is_ascii_digit()).count();
    if token.chars().count() < 4 || digits < 3 {
        return None;
    }
    // A bare year or a date is not a ticket number.
    if token.len() == 4 && digits == 4 && (token.starts_with("19") || token.starts_with("20")) {
        return None;
    }
    if parse_date_text(token).is_some() {
        return None;
    }
    Some(token.to_string())
}

/// The company's reference for the case, from the subject first, then the body.
pub fn ticket_number(email: &Email) -> Option<String> {
    for text in [email.subject.as_str(), email.body.as_str()] {
        for re in [&*TICKET_LABELLED, &*TICKET_BRACKET, &*TICKET_HASH] {
            // A rejected match must not swallow the label that follows it
            // ("case reference: 123"), so the search resumes one character
            // after the start of the rejected match.
            let mut at = 0;
            while let Some(caps) = re.captures_at(text, at) {
                if let Some(ticket) = plausible_ticket(&caps[1]) {
                    return Some(ticket);
                }
                let start = caps.get(0).map(|m| m.start()).unwrap_or(at);
                at = start + text[start..].chars().next().map_or(1, char::len_utf8);
            }
        }
    }
    None
}

const MONTHS: &[(&str, u32)] = &[
    ("januar", 1),
    ("january", 1),
    ("jan", 1),
    ("februar", 2),
    ("february", 2),
    ("feb", 2),
    ("märz", 3),
    ("maerz", 3),
    ("march", 3),
    ("mär", 3),
    ("mar", 3),
    ("april", 4),
    ("apr", 4),
    ("mai", 5),
    ("may", 5),
    ("juni", 6),
    ("june", 6),
    ("jun", 6),
    ("juli", 7),
    ("july", 7),
    ("jul", 7),
    ("august", 8),
    ("aug", 8),
    ("september", 9),
    ("sept", 9),
    ("sep", 9),
    ("oktober", 10),
    ("october", 10),
    ("okt", 10),
    ("oct", 10),
    ("november", 11),
    ("nov", 11),
    ("dezember", 12),
    ("december", 12),
    ("dez", 12),
    ("dec", 12),
];

const MONTH_ALT: &str = "januar|january|jan|februar|february|feb|märz|maerz|march|mär|mar|april|apr|mai|may|juni|june|jun|juli|july|jul|august|aug|september|sept|sep|oktober|october|okt|oct|november|nov|dezember|december|dez|dec";

fn month_number(name: &str) -> Option<u32> {
    let name = name.trim_end_matches('.').to_lowercase();
    MONTHS.iter().find(|(m, _)| *m == name).map(|(_, n)| *n)
}

fn date_pattern() -> String {
    format!(
        concat!(
            r"(?:\d{{4}}-\d{{2}}-\d{{2}}",
            r"|\d{{1,2}}\.[ \t]?\d{{1,2}}\.[ \t]?\d{{4}}",
            r"|\d{{1,2}}/\d{{1,2}}/\d{{4}}",
            r"|\d{{1,2}}\.?(?:st|nd|rd|th)?[ \t]+(?:of[ \t]+)?(?:{m})\.?,?[ \t]+\d{{4}}",
            r"|(?:{m})\.?[ \t]+\d{{1,2}}(?:st|nd|rd|th)?,?[ \t]+\d{{4}})"
        ),
        m = MONTH_ALT
    )
}

static ISO: LazyLock<Regex> = LazyLock::new(|| Regex::new(r"^(\d{4})-(\d{2})-(\d{2})$").unwrap());
static DOTTED: LazyLock<Regex> = LazyLock::new(|| Regex::new(r"^(\d{1,2})\.\s?(\d{1,2})\.\s?(\d{4})$").unwrap());
static SLASHED: LazyLock<Regex> = LazyLock::new(|| Regex::new(r"^(\d{1,2})/(\d{1,2})/(\d{4})$").unwrap());
static DAY_MONTH: LazyLock<Regex> =
    LazyLock::new(|| Regex::new(&format!(r"(?i)^(\d{{1,2}})\.?(?:st|nd|rd|th)?\s+(?:of\s+)?({MONTH_ALT})\.?,?\s+(\d{{4}})$")).unwrap());
static MONTH_DAY: LazyLock<Regex> =
    LazyLock::new(|| Regex::new(&format!(r"(?i)^({MONTH_ALT})\.?\s+(\d{{1,2}})(?:st|nd|rd|th)?,?\s+(\d{{4}})$")).unwrap());

/// Parses a date as companies write it in German or English. Returns `None`
/// for anything it cannot read with certainty; `03/04/2026` is ambiguous
/// between day-first and month-first and is therefore not parsed.
pub fn parse_date_text(text: &str) -> Option<NaiveDate> {
    let text = text.split_whitespace().collect::<Vec<_>>().join(" ");
    let num = |s: &str| s.parse::<u32>().ok();
    if let Some(c) = ISO.captures(&text) {
        return NaiveDate::from_ymd_opt(c[1].parse().ok()?, num(&c[2])?, num(&c[3])?);
    }
    if let Some(c) = DOTTED.captures(&text) {
        return NaiveDate::from_ymd_opt(c[3].parse().ok()?, num(&c[2])?, num(&c[1])?);
    }
    if let Some(c) = SLASHED.captures(&text) {
        let (a, b) = (num(&c[1])?, num(&c[2])?);
        let year = c[3].parse().ok()?;
        return match (a > 12, b > 12) {
            (true, false) => NaiveDate::from_ymd_opt(year, b, a),
            (false, true) => NaiveDate::from_ymd_opt(year, a, b),
            _ if a == b => NaiveDate::from_ymd_opt(year, a, b),
            _ => None,
        };
    }
    if let Some(c) = DAY_MONTH.captures(&text) {
        return NaiveDate::from_ymd_opt(c[3].parse().ok()?, month_number(&c[2])?, num(&c[1])?);
    }
    if let Some(c) = MONTH_DAY.captures(&text) {
        return NaiveDate::from_ymd_opt(c[3].parse().ok()?, month_number(&c[1])?, num(&c[2])?);
    }
    None
}

static CUED_DATE: LazyLock<Regex> = LazyLock::new(|| {
    Regex::new(&format!(
        concat!(
            r"(?i)\b(?:bis zum|bis spätestens|bis einschließlich|bis|spätestens am|spätestens zum|spätestens|",
            r"until|by|no later than|not later than|on or before|before|voraussichtlich am|voraussichtlich bis)",
            r"[ \t\n]+(?:den[ \t\n]+|dem[ \t\n]+|zum[ \t\n]+|the[ \t\n]+)?({d})"
        ),
        d = date_pattern()
    ))
    .unwrap()
});

/// A date the company names for its own next step ("by 15 January 2027",
/// "bis zum 15.01.2027"): the first date that directly follows such a cue.
/// Returns the parsed date and the text as written.
pub fn named_date(email: &Email) -> Option<(NaiveDate, String)> {
    CUED_DATE.captures_iter(&email.body).find_map(|caps| {
        let written = caps[1].to_string();
        parse_date_text(&written).map(|date| (date, written))
    })
}

static ID_KINDS: LazyLock<Vec<(IdKind, Regex)>> = LazyLock::new(|| {
    let re = |p: &str| Regex::new(&format!("(?is){p}")).unwrap();
    vec![
        (
            IdKind::IdDocumentCopy,
            re(
                r"personalausweis|ausweiskopie|kopie.{0,40}ausweis|ausweisdokument|lichtbildausweis|reisepass|passport|identity card|id card|photo id|photographic id|driving licen[cs]e|driver'?s licen[cs]e|führerschein|government-issued|identity document|identification document",
            ),
        ),
        (
            IdKind::ConfirmationLinkOrLogin,
            re(
                r"bestätigungslink|bestätigungscode|link.{0,80}(bestätig|verifizier|confirm|verif)|(bestätig|verifizier|confirm|verify).{0,80}\blink\b|verification code|\blog ?in\b|einloggen|anmelden|kundenportal|kundenkonto|your account settings|signed in",
            ),
        ),
        (
            IdKind::CustomerOrContractNumber,
            re(
                r"kundennummer|vertragsnummer|bestellnummer|customer number|account number|contract number|order number|membership number|mitgliedsnummer",
            ),
        ),
        (IdKind::DateOfBirth, re(r"geburtsdatum|date of birth")),
        (IdKind::PostalAddress, re(r"anschrift|postadresse|wohnadresse|postal address|home address|current address")),
        (IdKind::SignedLetter, re(r"unterschrieben|unterschrift|unterzeichnet|signed|signature|per post\b|by post\b|postalisch")),
    ]
});

/// What kind of proof the e-mail asks for. Call only for `id_requested`.
pub fn id_kind(email: &Email) -> IdKind {
    ID_KINDS.iter().find(|(_, re)| re.is_match(&email.body)).map(|(kind, _)| *kind).unwrap_or(IdKind::Other)
}

#[cfg(test)]
mod tests {
    use super::*;

    fn d(y: i32, m: u32, day: u32) -> Option<NaiveDate> {
        NaiveDate::from_ymd_opt(y, m, day)
    }

    fn body(text: &str) -> Email {
        Email { body: text.into(), ..Email::default() }
    }

    #[test]
    fn dates_in_both_languages() {
        assert_eq!(parse_date_text("2027-01-15"), d(2027, 1, 15));
        assert_eq!(parse_date_text("15.01.2027"), d(2027, 1, 15));
        assert_eq!(parse_date_text("5. 1. 2027"), d(2027, 1, 5));
        assert_eq!(parse_date_text("15. Januar 2027"), d(2027, 1, 15));
        assert_eq!(parse_date_text("3. März 2027"), d(2027, 3, 3));
        assert_eq!(parse_date_text("15 January 2027"), d(2027, 1, 15));
        assert_eq!(parse_date_text("15th of January 2027"), d(2027, 1, 15));
        assert_eq!(parse_date_text("January 15, 2027"), d(2027, 1, 15));
        assert_eq!(parse_date_text("Dec 1st, 2026"), d(2026, 12, 1));
        assert_eq!(parse_date_text("25/12/2026"), d(2026, 12, 25));
    }

    #[test]
    fn ambiguous_or_impossible_dates_are_not_parsed() {
        assert_eq!(parse_date_text("03/04/2026"), None);
        assert_eq!(parse_date_text("31.02.2027"), None);
        assert_eq!(parse_date_text("soon"), None);
    }

    #[test]
    fn named_date_needs_a_cue() {
        let e = body("Ihr Schreiben vom 02.11.2026 haben wir erhalten. Wir antworten bis zum 15. Januar 2027.");
        assert_eq!(named_date(&e), Some((d(2027, 1, 15).unwrap(), "15. Januar 2027".to_string())));
        let e = body("We received your letter dated 2 November 2026.");
        assert_eq!(named_date(&e), None);
        let e = body("You will hear from us no later than\n1 February 2027.");
        assert_eq!(named_date(&e).unwrap().0, d(2027, 2, 1).unwrap());
    }

    #[test]
    fn ticket_numbers() {
        let mut e = body("Ihre Anfrage wird unter der Vorgangsnummer DS-2026-004711 bearbeitet.");
        assert_eq!(ticket_number(&e).as_deref(), Some("DS-2026-004711"));
        e = body("Your case reference: 00482913. Please quote it.");
        assert_eq!(ticket_number(&e).as_deref(), Some("00482913"));
        e = body("nothing here, reference to the law of 2018 only");
        assert_eq!(ticket_number(&e), None);
        e.subject = "[Ticket#2026110288001] Ihre Anfrage".into();
        assert_eq!(ticket_number(&e).as_deref(), Some("2026110288001"));
        e.subject = "Re: Your request (#48213)".into();
        assert_eq!(ticket_number(&e).as_deref(), Some("48213"));
        e.subject = "Re: Access to my personal data [HB-448120]".into();
        assert_eq!(ticket_number(&e).as_deref(), Some("HB-448120"));
        e.subject = "Update (Case 00917342)".into();
        assert_eq!(ticket_number(&e).as_deref(), Some("00917342"));
    }

    #[test]
    fn a_year_or_date_is_not_a_ticket() {
        assert_eq!(ticket_number(&body("Vorgang 2026 abgeschlossen")), None);
        assert_eq!(ticket_number(&body("Reference: 12.11.2026")), None);
    }

    #[test]
    fn id_kinds() {
        assert_eq!(id_kind(&body("Bitte senden Sie uns eine Kopie Ihres Personalausweises.")), IdKind::IdDocumentCopy);
        assert_eq!(id_kind(&body("Please click the link below to confirm the request.")), IdKind::ConfirmationLinkOrLogin);
        assert_eq!(id_kind(&body("Bitte nennen Sie uns Ihre Kundennummer.")), IdKind::CustomerOrContractNumber);
        assert_eq!(id_kind(&body("Who are you?")), IdKind::Other);
    }
}
