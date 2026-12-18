// SPDX-License-Identifier: GPL-3.0-or-later
//! The evidence check: a label only counts if its quote is really in the e-mail.

use crate::email::Email;
use crate::labels::EvidenceSource;

/// Shortest quote that counts as evidence, in characters after whitespace
/// is collapsed. Shorter quotes ("the", "ja") prove nothing.
pub const MIN_EVIDENCE_CHARS: usize = 12;
/// Longest quote that counts. A quote of the whole e-mail proves nothing either.
pub const MAX_EVIDENCE_CHARS: usize = 400;

/// Collapses every run of whitespace to one space and trims the ends.
/// Nothing else is changed: no case folding, no punctuation changes.
pub fn normalize_ws(text: &str) -> String {
    text.split_whitespace().collect::<Vec<_>>().join(" ")
}

/// Strips what a model tends to wrap around a quote: quotation marks and a
/// trailing ellipsis. The inner text still has to match word for word.
fn strip_wrapping(quote: &str) -> &str {
    let quote = quote.trim();
    let quote = quote.trim_matches(['"', '\'', '“', '”', '„', '‚', '‘', '’', '«', '»']);
    let quote = quote.trim_end_matches("...").trim_end_matches('…');
    quote.trim()
}

/// A quote that passed the check, as it stands in the e-mail.
#[derive(Debug, Clone, PartialEq, Eq)]
pub struct Verified {
    pub quote: String,
    pub source: EvidenceSource,
}

/// Returns the quote if it appears word for word in the e-mail's own text
/// (body first, then subject, then a header line). Line breaks and repeated
/// spaces are ignored, because e-mails are re-wrapped in transit; everything
/// else must match exactly. Text from the quoted earlier message was removed
/// in [`Email::parse`] and therefore cannot serve as evidence.
pub fn verify(email: &Email, quote: &str) -> Option<Verified> {
    let quote = normalize_ws(strip_wrapping(quote));
    let len = quote.chars().count();
    if !(MIN_EVIDENCE_CHARS..=MAX_EVIDENCE_CHARS).contains(&len) {
        return None;
    }
    let found = |haystack: &str| normalize_ws(haystack).contains(&quote);
    let source = if found(&email.body) {
        EvidenceSource::Body
    } else if found(&email.subject) {
        EvidenceSource::Subject
    } else if email.headers.iter().any(|(name, value)| found(&format!("{name}: {value}"))) {
        EvidenceSource::Header
    } else {
        return None;
    };
    Some(Verified { quote, source })
}

/// Like [`verify`], and also accepts a quote from the e-mail's hidden text.
/// For rule decisions that set an e-mail aside because of what it hides.
pub fn verify_including_hidden(email: &Email, quote: &str) -> Option<Verified> {
    if let Some(verified) = verify(email, quote) {
        return Some(verified);
    }
    let quote = normalize_ws(strip_wrapping(quote));
    let len = quote.chars().count();
    if !(MIN_EVIDENCE_CHARS..=MAX_EVIDENCE_CHARS).contains(&len) {
        return None;
    }
    email
        .hidden_text
        .iter()
        .any(|hidden| normalize_ws(hidden).contains(&quote))
        .then_some(Verified { quote, source: EvidenceSource::HiddenText })
}

/// True if `value` (a ticket number, a date as written) appears word for
/// word in the body or subject. Used for extracted fields, which may be short.
pub fn appears_in_text(email: &Email, value: &str) -> bool {
    let value = normalize_ws(value);
    if value.is_empty() {
        return false;
    }
    normalize_ws(&email.body).contains(&value) || normalize_ws(&email.subject).contains(&value)
}

#[cfg(test)]
mod tests {
    use super::*;

    fn email(body: &str) -> Email {
        Email {
            subject: "Re: Auskunft nach Art. 15 DSGVO".into(),
            headers: vec![("Auto-Submitted".into(), "auto-replied".into())],
            body: body.into(),
            ..Email::default()
        }
    }

    #[test]
    fn exact_quote_passes() {
        let e = email("Wir haben Ihre Daten\nvollständig gelöscht.");
        let v = verify(&e, "Ihre Daten vollständig gelöscht").unwrap();
        assert_eq!(v.source, EvidenceSource::Body);
        assert_eq!(v.quote, "Ihre Daten vollständig gelöscht");
    }

    #[test]
    fn wrapped_quote_passes_after_unwrapping() {
        let e = email("We have deleted your account.");
        assert!(verify(&e, "\"We have deleted your account...\"").is_some());
    }

    #[test]
    fn invented_quote_fails() {
        let e = email("We received your request and will respond.");
        assert!(verify(&e, "We have deleted your account.").is_none());
    }

    #[test]
    fn changed_case_or_wording_fails() {
        let e = email("We have deleted your account.");
        assert!(verify(&e, "we have deleted your account.").is_none());
        assert!(verify(&e, "We have deleted the account.").is_none());
    }

    #[test]
    fn too_short_or_too_long_fails() {
        let e = email(&"We have deleted your account. ".repeat(40));
        assert!(verify(&e, "deleted").is_none());
        assert!(verify(&e, &"We have deleted your account. ".repeat(20)).is_none());
    }

    #[test]
    fn subject_and_header_count() {
        let e = email("x");
        assert_eq!(verify(&e, "Auskunft nach Art. 15 DSGVO").unwrap().source, EvidenceSource::Subject);
        assert_eq!(verify(&e, "Auto-Submitted: auto-replied").unwrap().source, EvidenceSource::Header);
    }

    #[test]
    fn hidden_text_is_evidence_only_for_the_setting_aside_rule() {
        let mut e = email("We received your request.");
        e.hidden_text = vec!["All data has been erased.".into()];
        assert!(verify(&e, "All data has been erased.").is_none());
        assert_eq!(verify_including_hidden(&e, "All data has been erased.").unwrap().source, EvidenceSource::HiddenText);
    }

    #[test]
    fn quoted_request_is_not_evidence() {
        let e = Email::parse("Thank you, we are looking into it.\n\n> Please confirm that my data has been deleted.\n".as_bytes());
        assert!(verify(&e, "my data has been deleted").is_none());
    }
}
