// SPDX-License-Identifier: GPL-3.0-or-later
//! The engine's refusals and errors that can reach the app's screens, as
//! fixed kinds. The engine writes its errors in English for the command
//! line; the app turns a known kind into a sentence in the person's
//! language and shows anything else with a general sentence plus the
//! technical text. Mailbox problems have their own kinds
//! ([`crate::hub::mail_problem`]).

/// A refusal the person can do something about, with the values the
/// sentence needs. Values from the person or a record stay as they are.
#[derive(Debug, Clone, PartialEq, Eq)]
pub enum EngineProblem {
    /// A detail picked for a letter is not the person's, or is in every letter anyway.
    DetailNotYours,
    /// The letter was sent already and cannot change.
    AlreadySent,
    /// The letter was saved for the person's mail program and cannot change.
    SavedForMailProgram,
    /// Details can be picked for access and erasure requests only.
    DetailsRequestsOnly,
    /// The letter no longer matches its text (edited by hand, or the text
    /// or the person's details changed since).
    DraftEdited,
    /// The answer to a company's question still has its marked gap.
    AnswerGap,
    /// The person's own letter text has no `{{details}}` line.
    NoDetailsPlace,
    /// The letter needs the person's `name` or `address`, or the `company`.
    LetterNeeds(&'static str),
    /// Nothing was typed in.
    Empty,
    /// Not one of the kinds of detail.
    DetailKind,
    /// The value is not an e-mail address.
    NotEmail(String),
    /// The person's details have this value already.
    DetailExists(String),
    /// The company directory on this computer is empty.
    DirectoryEmpty,
    /// The record (by company name) has no e-mail address.
    RecordNoEmail(String),
    /// The directory's publisher answered with this HTTP status.
    PublisherHttp(String),
    /// A new version of the directory is much smaller than the current one.
    DirectoryShrank { new: i64, now: i64 },
    /// The published directory could not be read.
    DirectoryUnreadable,
    /// A reminder was asked for before the deadline passed.
    NotOverdue,
    /// The mailbox (by its name) has no mail connection.
    NoConnection(String),
    /// The browser sign-in was not finished in time.
    SignInTimeout,
    /// The provider refused the sign-in (its error code).
    SignInRefused(String),
    /// An answer that did not belong to this sign-in came back.
    SignInMismatch,
    /// An edited letter has no subject line.
    SubjectEmpty,
    /// An edited letter has no text.
    BodyEmpty,
    /// An edited letter still contains `{{`.
    Placeholder,
    /// An edited letter is too long.
    TooLong,
    /// A letter text has a `{{` without `}}`.
    Unclosed,
    /// A letter text uses a placeholder this letter cannot fill.
    UnknownPlaceholder(String),
    /// What was typed is not 24 recovery words.
    RecoveryWordsInvalid,
    /// The 24 words are valid but belong to another database.
    RecoveryWordsWrong,
}

/// The kind of an engine error, if it is one the screens explain.
pub fn engine_problem(error: &str) -> Option<EngineProblem> {
    use EngineProblem as P;
    let between = |prefix: &str, end: &str| error.strip_prefix(prefix).and_then(|rest| rest.split_once(end)).map(|(v, _)| v.to_string());
    if error.starts_with("detail ") && error.contains(" is not one of yours") {
        return Some(P::DetailNotYours);
    }
    if error.starts_with("draft #") {
        if error.contains(" does not exist") {
            return None;
        }
        if error.contains(" was already saved for your mail program") {
            return Some(P::SavedForMailProgram);
        }
        if error.contains(" still has the marked gap ") {
            return Some(P::AnswerGap);
        }
        if error.contains(" no longer matches its letter text") {
            return Some(P::DraftEdited);
        }
        if error.contains(" was already sent") || error.contains(" was sent on ") || error.contains(" was already recorded as sent") {
            return Some(P::AlreadySent);
        }
        return None;
    }
    if error == "details can be picked for access and erasure requests only" {
        return Some(P::DetailsRequestsOnly);
    }
    if error.starts_with("this letter text has no place for further details") {
        return Some(P::NoDetailsPlace);
    }
    if let Some(what) = error.strip_prefix("the letter needs your ") {
        return match what {
            "name" => Some(P::LetterNeeds("name")),
            "address" => Some(P::LetterNeeds("address")),
            "company" => Some(P::LetterNeeds("company")),
            _ => None,
        };
    }
    if error == "nothing to add" {
        return Some(P::Empty);
    }
    if error.starts_with('`') && error.contains("` is not one of: ") {
        return Some(P::DetailKind);
    }
    if let Some(value) = between("`", "` is not an e-mail address") {
        return Some(P::NotEmail(value));
    }
    if let Some(value) = between("`", "` is there already") {
        return Some(P::DetailExists(value));
    }
    if error.starts_with("the company directory is empty") {
        return Some(P::DirectoryEmpty);
    }
    if let Some(name) = between("the record for ", " has no e-mail address") {
        return Some(P::RecordNoEmail(name));
    }
    if let Some(code) = between("the publisher answered HTTP ", ";") {
        return Some(P::PublisherHttp(code));
    }
    if let Some(rest) = error.strip_prefix("the new version has ") {
        let numbers: Vec<i64> = rest.split(' ').filter_map(|w| w.parse().ok()).collect();
        if let [new, now] = numbers[..] {
            return Some(P::DirectoryShrank { new, now });
        }
    }
    if error.starts_with("the published directory ")
        || error.starts_with("the company list inside the published directory ")
        || error == "the company list is not a list"
    {
        return Some(P::DirectoryUnreadable);
    }
    if error.starts_with("request #") && error.contains(" is not overdue on ") {
        return Some(P::NotOverdue);
    }
    if let Some(account) = between("the account `", "` has no mail connection") {
        return Some(P::NoConnection(account));
    }
    if error.starts_with("sign-in was not finished in time") {
        return Some(P::SignInTimeout);
    }
    if let Some(rest) = error.strip_prefix("the provider refused the sign-in: ") {
        return Some(P::SignInRefused(rest.split([' ', '(']).next().unwrap_or("").to_string()));
    }
    if error.starts_with("the sign-in answer did not belong to this sign-in") {
        return Some(P::SignInMismatch);
    }
    if error == "the subject line is empty" {
        return Some(P::SubjectEmpty);
    }
    if error == "the letter has no text below the subject line" {
        return Some(P::BodyEmpty);
    }
    if error.starts_with("the letter still contains `{{`") {
        return Some(P::Placeholder);
    }
    if error.starts_with("the letter is longer than ") || error.starts_with("the template is longer than ") {
        return Some(P::TooLong);
    }
    if error == "a `{{` has no closing `}}`" {
        return Some(P::Unclosed);
    }
    if let Some(name) = between("`{{", "}}` is not a placeholder this letter can fill") {
        return Some(P::UnknownPlaceholder(name));
    }
    if error == "these are not the 24 recovery words of a Setaright database" {
        return Some(P::RecoveryWordsInvalid);
    }
    if error == "these words do not open this database" {
        return Some(P::RecoveryWordsWrong);
    }
    None
}

#[cfg(test)]
mod tests {
    use super::*;
    use crate::store::Store;
    use crate::templates::{Language, LetterKind, Templates, Values};
    use EngineProblem as P;
    use chrono::NaiveDate;

    #[test]
    fn refusals_from_your_details_are_known() {
        let store = Store::in_memory();
        let kind = |r: Result<i64, String>| engine_problem(&r.unwrap_err());
        assert_eq!(kind(store.add_profile_item("email", "   ", "")), Some(P::Empty));
        assert_eq!(kind(store.add_profile_item("shoe-size", "42", "")), Some(P::DetailKind));
        assert_eq!(kind(store.add_profile_item("email", "not an address", "")), Some(P::NotEmail("not an address".into())));
        store.add_profile_item("email", "erika@example.org", "").unwrap();
        assert_eq!(kind(store.add_profile_item("email", "Erika@example.org", "")), Some(P::DetailExists("Erika@example.org".into())));
    }

    #[test]
    fn a_letter_without_your_address_is_known() {
        let mut values = Values {
            name: "Erika Mustermann".into(),
            address: String::new(),
            company: "Telvia".into(),
            today: NaiveDate::from_ymd_opt(2026, 11, 13).unwrap(),
            request_date: None,
            due_date: None,
            request_article: None,
            details: Vec::new(),
        };
        let templates = Templates::built_in();
        let error = templates.render(LetterKind::Access, Language::German, &values).unwrap_err();
        assert_eq!(engine_problem(&error), Some(P::LetterNeeds("address")));
        values.address = "Musterweg 1".into();
        values.name = String::new();
        let error = templates.render(LetterKind::Access, Language::German, &values).unwrap_err();
        assert_eq!(engine_problem(&error), Some(P::LetterNeeds("name")));
    }

    #[test]
    fn the_other_refusals_are_known_by_their_wording() {
        // The wording as the engine writes it (letters.rs, companies.rs).
        for (error, expected) in [
            ("detail 7 is not one of yours, or is already in every letter", P::DetailNotYours),
            ("draft #3 still has the marked gap [[ … ]] where your answer goes; write the answer there", P::AnswerGap),
            ("draft #3 was already sent", P::AlreadySent),
            ("draft #3 was already sent on 2026-11-02", P::AlreadySent),
            ("draft #3 was sent on 2026-11-02; a sent letter cannot be changed", P::AlreadySent),
            ("draft #3 was already saved for your mail program; make a new draft to change what it carries", P::SavedForMailProgram),
            (
                "draft #3 no longer matches its letter text (it was edited, or the text or your details changed since); make a new draft to pick details",
                P::DraftEdited,
            ),
            ("details can be picked for access and erasure requests only", P::DetailsRequestsOnly),
            (
                "this letter text has no place for further details: put {{details}} on a line of its own where they belong",
                P::NoDetailsPlace,
            ),
            ("the company directory is empty; fill it with `setaright company import FOLDER`", P::DirectoryEmpty),
            (
                "the record for Sprocket Games Inc. has no e-mail address and no postal address. The company asks for its web form. Nothing was drafted.",
                P::RecordNoEmail("Sprocket Games Inc.".into()),
            ),
            ("the publisher answered HTTP 503; nothing was changed", P::PublisherHttp("503".into())),
            (
                "the new version has 120 companies against 3068 now; that looks broken, so nothing was changed",
                P::DirectoryShrank { new: 120, now: 3068 },
            ),
            ("the published directory has format Some(2); only format 1 is known. Nothing was changed.", P::DirectoryUnreadable),
            ("the published directory is not JSON: expected value", P::DirectoryUnreadable),
            ("request #4 is not overdue on 2026-11-13; a reminder is only offered after the due date has passed", P::NotOverdue),
            (
                "the account `erika@tuta.com` has no mail connection; hand the letter to your own mail program with `setaright draft export 5`",
                P::NoConnection("erika@tuta.com".into()),
            ),
            ("sign-in was not finished in time; nothing was stored", P::SignInTimeout),
            ("the provider refused the sign-in: access_denied (The user cancelled.)", P::SignInRefused("access_denied".into())),
            ("the sign-in answer did not belong to this sign-in; nothing was stored", P::SignInMismatch),
            ("the subject line is empty", P::SubjectEmpty),
            ("the letter has no text below the subject line", P::BodyEmpty),
            (
                "the letter still contains `{{`; placeholders are only filled when a draft is made, so write the words out here",
                P::Placeholder,
            ),
            ("the letter is longer than 20000 characters", P::TooLong),
            ("a `{{` has no closing `}}`", P::Unclosed),
            ("`{{iban}}` is not a placeholder this letter can fill; it can use {{company}} {{name}}", P::UnknownPlaceholder("iban".into())),
        ] {
            assert_eq!(engine_problem(error), Some(expected), "{error}");
        }
        for error in ["draft #9 does not exist or was already sent", "no draft with number 9; see `setaright drafts`", "disk full"] {
            assert_eq!(engine_problem(error), None, "{error}");
        }
    }
}
