// SPDX-License-Identifier: GPL-3.0-or-later
//! Drafting and sending letters. A draft is a template with its placeholders
//! filled; sending is one message at a time, after the person has seen the
//! whole message and typed a confirmation for exactly that message.
//!
//! There is no bulk sending and nothing is sent on a timer. A reminder can
//! only be drafted when the deadline function says the request is overdue,
//! and it goes through the same confirmation as everything else.

use crate::hub;
use crate::mailer::{self, Outgoing};
use crate::secret::SecretStore;
use crate::store::{Account, Draft, Kind, NewDraft, NewRequest, PROFILE_KINDS, ProfileItem, Store};
use crate::templates::{Language, LetterKind, Templates, Values};
use chrono::NaiveDate;
use setaright_reply::deadline::HolidayCalendar;
use setaright_reply::labels::Status;
use std::path::{Path, PathBuf};

/// The e-mail reply line of the fixed texts, and what a letter on paper says
/// instead. Wording not yet reviewed by a lawyer.
const POSTAL_REPLY: [(Language, &str, &str); 2] = [
    (
        Language::German,
        "Bitte antworten Sie mir per E-Mail an diese Adresse.",
        "Bitte antworten Sie mir per Post an die oben angegebene Anschrift.",
    ),
    (Language::English, "Please reply by e-mail to this address.", "Please reply by post to the address given above."),
];

/// A letter's text as it goes on paper. The PDF prints the company and the
/// date in the letter head, so the "To: … / Date: …" lines at the top of
/// the e-mail text go, and a reply is asked for by post instead of by
/// e-mail. A text without those lines (changed by hand) stays as it is.
pub fn for_post(body: &str, company: &str, language: Language) -> String {
    let flat_company = company.split_whitespace().collect::<Vec<_>>().join(" ");
    let lines: Vec<&str> = body.split('\n').collect();
    let first = lines.iter().position(|l| !l.trim().is_empty()).unwrap_or(lines.len());
    let names_company =
        |line: &str| line.split_once(':').is_some_and(|(_, value)| value.split_whitespace().collect::<Vec<_>>().join(" ") == flat_company);
    let head = first + 2 <= lines.len()
        && names_company(lines[first])
        && lines[first + 1].contains(':')
        && lines.get(first + 2).is_none_or(|l| l.trim().is_empty());
    let mut text = if head { lines[(first + 3).min(lines.len())..].join("\n") } else { body.to_string() };
    for (lang, by_mail, by_post) in POSTAL_REPLY {
        if lang == language {
            text = text.replace(by_mail, by_post);
        }
    }
    text
}

/// A fixed text filled in, as an e-mail or (`by_post`) as a letter on paper.
fn render(
    templates: &Templates,
    kind: LetterKind,
    language: Language,
    special: Option<&str>,
    values: &Values,
    by_post: bool,
) -> Result<(crate::templates::Letter, String), String> {
    let (mut letter, template) = templates.render_with(kind, language, special, values)?;
    if by_post {
        letter.body = for_post(&letter.body, &values.company, language);
    }
    Ok((letter, template))
}

fn values(account: &Account, company: &str, today: NaiveDate) -> Values {
    Values {
        name: account.from_name.clone(),
        address: account.postal_address.clone(),
        company: company.to_string(),
        today,
        request_date: None,
        due_date: None,
        request_article: None,
        details: vec![],
    }
}

fn flat(value: &str) -> String {
    value
        .lines()
        .map(|line| line.split_whitespace().collect::<Vec<_>>().join(" "))
        .filter(|line| !line.is_empty())
        .collect::<Vec<_>>()
        .join(", ")
        .to_lowercase()
}

/// The person's details a request letter can carry on top of the name and
/// postal address it always has (those two are left out here). In letter
/// order: names, e-mail addresses, addresses, phones, dates of birth.
pub fn selectable_details(account: &Account, profile: &[ProfileItem]) -> Vec<ProfileItem> {
    let mut items: Vec<ProfileItem> = profile
        .iter()
        .filter(|item| match item.kind.as_str() {
            "name" => flat(&item.value) != flat(&account.from_name),
            "address" => flat(&item.value) != flat(&account.postal_address),
            _ => true,
        })
        .cloned()
        .collect();
    items.sort_by_key(|item| (PROFILE_KINDS.iter().position(|k| *k == item.kind).unwrap_or(usize::MAX), item.id));
    items
}

/// The (kind, value) pairs for the picked ids, in letter order.
fn picked(account: &Account, profile: &[ProfileItem], ids: &[i64]) -> Result<Vec<(String, String)>, String> {
    let selectable = selectable_details(account, profile);
    if let Some(unknown) = ids.iter().find(|id| !selectable.iter().any(|item| item.id == **id)) {
        return Err(format!("detail {unknown} is not one of yours, or is already in every letter"));
    }
    Ok(selectable.into_iter().filter(|item| ids.contains(&item.id)).map(|item| (item.kind, item.value)).collect())
}

/// Whether a draft's text is what its letter text gives. Drafts made
/// before 14 Dec 2026 label a picked name or address without "former";
/// those still count as unchanged.
fn same_text(rendered: &str, stored: &str, language: Language) -> bool {
    if rendered == stored {
        return true;
    }
    let old: &[(&str, &str)] = &[
        ("Name", "name"),
        ("Anschrift", "address"),
        ("Address", "address"),
        ("Jméno", "name"),
        ("Adresa", "address"),
        ("Όνομα", "name"),
        ("Διεύθυνση", "address"),
        ("Nombre", "name"),
        ("Dirección", "address"),
        ("Nom", "name"),
        ("Adresse", "address"),
        ("Ime", "name"),
        ("Nome", "name"),
        ("Indirizzo", "address"),
        ("Naam", "name"),
        ("Adres", "address"),
        ("Morada", "address"),
        ("Nume", "name"),
        ("Adresă", "address"),
        ("Namn", "name"),
        ("Adress", "address"),
    ];
    let upgraded: Vec<String> = stored
        .split('\n')
        .map(|line| {
            for (label, kind) in old {
                if let Some(rest) = line.strip_prefix(&format!("{label}: "))
                    && let Some(new) = crate::templates::detail_label(kind, language)
                {
                    return format!("{new}: {rest}");
                }
            }
            line.to_string()
        })
        .collect();
    upgraded.join("\n") == rendered
}

/// Sets which of the person's details a request letter carries, and
/// rewrites the letter's `{{details}}` lines to match. Nothing else in the
/// letter changes. Refused once the letter was sent or saved for a mail
/// program, and for a letter edited by hand (it would undo the edit).
pub fn choose_details(store: &Store, templates: &Templates, draft_id: i64, ids: &[i64]) -> Result<(), String> {
    let draft = store.draft(draft_id)?;
    if draft.sent_on.is_some() {
        return Err(format!("draft #{draft_id} was already sent"));
    }
    if draft.message_id.is_some() {
        return Err(format!("draft #{draft_id} was already saved for your mail program; make a new draft to change what it carries"));
    }
    if !matches!(draft.kind, LetterKind::Access | LetterKind::Erasure) {
        return Err("details can be picked for access and erasure requests only".to_string());
    }
    let account = store.account_by_id(draft.account_id)?;
    let profile = store.profile()?;
    let mut ids: Vec<i64> = ids.to_vec();
    ids.sort_unstable();
    ids.dedup();
    let mut v = values(&account, &draft.company, draft.created_on);
    // The letter must still be what its text and the earlier choice give,
    // or the person changed it by hand. The text is the one the draft was
    // made from: a special text (D8) where it names one.
    let special = crate::templates::special_in_name(&draft.template);
    v.details = picked(&account, &profile, &draft.details).unwrap_or_default();
    let (before, _) = render(templates, draft.kind, draft.language, special.as_deref(), &v, draft.by_post)?;
    if !same_text(&before.body, &draft.body, draft.language) || before.subject != draft.subject {
        return Err(format!(
            "draft #{draft_id} no longer matches its letter text (it was edited, or the text or your details changed since); make a new draft to pick details"
        ));
    }
    v.details = picked(&account, &profile, &ids)?;
    let (after, _) = render(templates, draft.kind, draft.language, special.as_deref(), &v, draft.by_post)?;
    store.update_draft_details(draft_id, &after.body, &ids)
}

/// Writes an access or erasure draft again in another language, with the
/// same company, address and picked details (and the same special text,
/// where it exists in that language). Refused once the draft was sent or
/// saved for a mail program, or after it was changed by hand.
pub fn change_language(store: &Store, templates: &Templates, draft_id: i64, language: Language) -> Result<(), String> {
    let draft = store.draft(draft_id)?;
    if draft.sent_on.is_some() || draft.message_id.is_some() {
        return Err(format!("draft #{draft_id} was already sent or saved for your mail program; make a new draft"));
    }
    if !matches!(draft.kind, LetterKind::Access | LetterKind::Erasure) {
        return Err("only access and erasure requests can be written in another language here".to_string());
    }
    if draft.language == language {
        return Ok(());
    }
    let account = store.account_by_id(draft.account_id)?;
    let profile = store.profile()?;
    let special = crate::templates::special_in_name(&draft.template);
    let mut v = values(&account, &draft.company, draft.created_on);
    v.details = picked(&account, &profile, &draft.details).unwrap_or_default();
    let (before, _) = render(templates, draft.kind, draft.language, special.as_deref(), &v, draft.by_post)?;
    if !same_text(&before.body, &draft.body, draft.language) || before.subject != draft.subject {
        return Err(format!("draft #{draft_id} was changed by hand; make a new draft to write it in another language"));
    }
    let (after, template) = render(templates, draft.kind, language, special.as_deref(), &v, draft.by_post)?;
    store.update_draft_language(draft_id, language, &after.subject, &after.body, &template)
}

/// Who a new letter goes to: taken from the company directory or typed in.
pub struct Recipient {
    pub company: String,
    pub address: String,
    pub address_source: String,
    pub language: Language,
    /// Special texts the record names for an access or erasure request.
    pub special_access: Option<String>,
    pub special_erasure: Option<String>,
    /// What the company's record says that the person should know, and
    /// notes about how the recipient was found.
    pub notes: Vec<String>,
    /// The record has no e-mail address, only a postal one: `address` is
    /// that postal address and the letter goes on paper.
    pub by_post: bool,
}

/// What the person chose: a directory record (`slug`), or a company name
/// and address typed in. `language` is the person's own choice, if any.
pub struct RecipientChoice<'a> {
    pub slug: Option<&'a str>,
    pub company: Option<&'a str>,
    pub to: Option<&'a str>,
    pub language: Option<Language>,
    /// The language when neither the person nor the record names one: the
    /// screens' language where letters exist in it, else English.
    pub fallback: Language,
}

/// The letter language for a screen language: the same where letters
/// exist in it, else English.
pub fn letter_language_for(screen_language: &str) -> Language {
    Language::parse(screen_language).unwrap_or(Language::English)
}

/// Works out the recipient of a new letter. `companies_dir` is the company
/// directory folder.
/// What the directory record a letter's address came from says (it wants
/// an ID document, prefers its web form, …), for showing next to the letter
/// before it is sent. Empty when the address was typed in, or the record is
/// no longer in the directory. Passed on, never acted on.
pub fn record_notes(companies_dir: &Path, address_source: &str) -> Vec<crate::companies::RecordNote> {
    let AddressFrom::Directory { slug, .. } = address_from(address_source) else {
        return Vec::new();
    };
    let Ok(directory) = crate::companies::Directory::shared(companies_dir) else {
        return Vec::new();
    };
    directory.get(&slug).map(|c| c.record_notes()).unwrap_or_default()
}

pub fn recipient(companies_dir: &Path, choice: &RecipientChoice<'_>) -> Result<Recipient, String> {
    let chosen = choice.language;
    if let Some(slug) = choice.slug {
        let directory = crate::companies::Directory::shared(companies_dir)?;
        if directory.is_empty() {
            return Err("the company directory is empty; fill it with `setaright company import FOLDER`".to_string());
        }
        let company = directory.get(slug).ok_or_else(|| match directory.removed(slug) {
            Some(removed) => format!(
                "the directory removed `{slug}` ({}) and names no successor; search with `setaright company find TEXT`",
                removed.reason.clone().unwrap_or_else(|| "no reason given".to_string())
            ),
            None => format!("no company `{slug}` in the directory; search with `setaright company find TEXT`"),
        })?;
        let mut notes = Vec::new();
        if company.slug != slug {
            notes.push(format!(
                "The directory removed `{slug}`{}; this letter goes to `{}` ({}) instead.",
                directory.removed(slug).and_then(|r| r.reason.clone()).map(|r| format!(" ({r})")).unwrap_or_default(),
                company.slug,
                company.name
            ));
        }
        // No e-mail address: a letter on paper to the postal address, if
        // the record has one.
        let email = company.email.as_deref().map(str::trim).filter(|e| !e.is_empty());
        let postal = company.address.trim();
        if email.is_none() && postal.is_empty() {
            return Err(format!(
                "the record for {} has no e-mail address and no postal address. {} Nothing was drafted.",
                company.name,
                company.notes().first().cloned().unwrap_or_default()
            ));
        }
        let (address, by_post) = match email {
            Some(email) => (email.to_string(), false),
            None => (postal.to_string(), true),
        };
        let from_record = company.request_language.as_deref().and_then(Language::parse);
        let source = if directory.source.is_empty() {
            format!("{DIRECTORY_RECORD}{}`", company.slug)
        } else {
            format!("{DIRECTORY_RECORD}{}` ({})", company.slug, directory.source)
        };
        notes.extend(company.notes());
        if chosen.is_none() {
            match (&company.request_language, from_record) {
                (_, Some(_)) => {}
                (Some(other), None) => notes.push(format!(
                    "The record asks for requests in `{other}`. There are no letters in that language; this one is in `{}`. Another: --lang CODE",
                    choice.fallback.as_str()
                )),
                (None, None) => notes.push(format!(
                    "The record names no language. This letter is in `{}`. Another: --lang CODE",
                    choice.fallback.as_str()
                )),
            }
        }
        return Ok(Recipient {
            company: company.name.clone(),
            address,
            by_post,
            address_source: source,
            language: chosen.or(from_record).unwrap_or(choice.fallback),
            special_access: company.custom_access_template.clone(),
            special_erasure: company.custom_erasure_template.clone(),
            notes,
        });
    }
    match (choice.company, choice.to) {
        (Some(company), Some(to)) => Ok(Recipient {
            company: company.to_string(),
            address: to.to_string(),
            address_source: TYPED_BY_YOU.to_string(),
            language: chosen.unwrap_or(choice.fallback),
            special_access: None,
            special_erasure: None,
            notes: Vec::new(),
            by_post: false,
        }),
        _ => Err("say who the letter goes to: --company-slug SLUG, or --company NAME with --to ADDRESS".to_string()),
    }
}

impl Recipient {
    /// The special text the record names for this letter, if any.
    pub fn special_for(&self, kind: LetterKind) -> Option<&str> {
        match kind {
            LetterKind::Access => self.special_access.as_deref(),
            LetterKind::Erasure => self.special_erasure.as_deref(),
            _ => None,
        }
    }
}

/// Where an address came from when the person typed it in.
pub const TYPED_BY_YOU: &str = "typed in by you";
const SENT_TO: &str = "the address the request was sent to";
const DIRECTORY_RECORD: &str = "company directory, record `";
const REPLY_SENDER: &str = "the sender of reply #";

/// Where a letter's address came from, read back from what is stored with
/// the draft (stores keep that line in English), so a screen can say it in
/// the person's language.
#[derive(Debug, Clone, PartialEq, Eq)]
pub enum AddressFrom {
    /// A directory record, and the directory's own source line if any.
    Directory {
        slug: String,
        source: Option<String>,
    },
    TypedByYou,
    /// The address an earlier request went to (reminders).
    RequestAddress,
    /// The sender of a reply (answers to a request for ID).
    ReplySender(i64),
    /// Anything else, shown as it is.
    Other(String),
}

pub fn address_from(stored: &str) -> AddressFrom {
    if stored == TYPED_BY_YOU {
        return AddressFrom::TypedByYou;
    }
    if stored == SENT_TO {
        return AddressFrom::RequestAddress;
    }
    if let Some(n) = stored.strip_prefix(REPLY_SENDER).and_then(|n| n.parse().ok()) {
        return AddressFrom::ReplySender(n);
    }
    if let Some(rest) = stored.strip_prefix(DIRECTORY_RECORD)
        && let Some((slug, after)) = rest.split_once('`')
    {
        let after = after.trim();
        if after.is_empty() {
            return AddressFrom::Directory { slug: slug.to_string(), source: None };
        }
        if let Some(source) = after.strip_prefix('(').and_then(|a| a.strip_suffix(')')) {
            return AddressFrom::Directory { slug: slug.to_string(), source: Some(source.to_string()) };
        }
    }
    AddressFrom::Other(stored.to_string())
}

/// Drafts a new access or erasure request to a company. `address_source`
/// says where the recipient's address came from.
#[allow(clippy::too_many_arguments)]
pub fn draft_request(
    store: &Store,
    templates: &Templates,
    account: &Account,
    kind: LetterKind,
    language: Language,
    company: &str,
    to_address: &str,
    address_source: &str,
    today: NaiveDate,
) -> Result<i64, String> {
    draft_request_special(store, templates, account, kind, language, company, to_address, address_source, None, today)
}

/// Like [`draft_request`], with the special text the company's record
/// names (`Recipient::special_for`); used where one exists in the
/// letter's language and the person has no own text for the letter.
#[allow(clippy::too_many_arguments)]
pub fn draft_request_special(
    store: &Store,
    templates: &Templates,
    account: &Account,
    kind: LetterKind,
    language: Language,
    company: &str,
    to_address: &str,
    address_source: &str,
    special: Option<&str>,
    today: NaiveDate,
) -> Result<i64, String> {
    let to_address = to_address.trim();
    if !to_address.contains('@') || to_address.contains(char::is_whitespace) {
        return Err(format!("`{to_address}` is not an e-mail address"));
    }
    draft_new_request(store, templates, account, kind, language, company, to_address, false, address_source, special, today)
}

/// Like [`draft_request_special`], for a letter on paper: `postal_address`
/// is the company's postal address (several lines). The letter is printed
/// from a PDF ([`letter_pdf`]) and posted by the person.
#[allow(clippy::too_many_arguments)]
pub fn draft_postal_request(
    store: &Store,
    templates: &Templates,
    account: &Account,
    kind: LetterKind,
    language: Language,
    company: &str,
    postal_address: &str,
    address_source: &str,
    special: Option<&str>,
    today: NaiveDate,
) -> Result<i64, String> {
    if postal_address.trim().is_empty() || postal_address.contains('@') {
        return Err(format!("`{}` is not a postal address", postal_address.trim()));
    }
    if account.postal_address.trim().is_empty() {
        // The sender block of a letter on paper is the person's address.
        return Err("the letter needs your address".to_string());
    }
    draft_new_request(store, templates, account, kind, language, company, postal_address.trim(), true, address_source, special, today)
}

#[allow(clippy::too_many_arguments)]
fn draft_new_request(
    store: &Store,
    templates: &Templates,
    account: &Account,
    kind: LetterKind,
    language: Language,
    company: &str,
    to_address: &str,
    by_post: bool,
    address_source: &str,
    special: Option<&str>,
    today: NaiveDate,
) -> Result<i64, String> {
    if !matches!(kind, LetterKind::Access | LetterKind::Erasure) {
        return Err("a new request is either `access` or `erasure`".to_string());
    }
    let (letter, template) = render(templates, kind, language, special, &values(account, company, today), by_post)?;
    store.add_draft(&NewDraft {
        account_id: account.id,
        kind,
        language,
        request_id: None,
        company: company.split_whitespace().collect::<Vec<_>>().join(" "),
        to_address: to_address.to_string(),
        subject: letter.subject,
        body: letter.body,
        template,
        in_reply_to: None,
        created_on: today,
        address_source: address_source.to_string(),
        by_post,
    })
}

fn request_and_account(store: &Store, request_id: i64) -> Result<(crate::store::Request, Account), String> {
    let request =
        store.requests()?.into_iter().find(|r| r.id == request_id).ok_or_else(|| format!("no request with number {request_id}"))?;
    let account_id = request.account_id.ok_or_else(|| {
        format!("request #{request_id} was not sent through an account of this tool, so there is no account to write from")
    })?;
    let account = store.account_by_id(account_id)?;
    Ok((request, account))
}

/// The language the request itself was written in: that of the sent letter
/// whose message is the request. None for a request made outside the tool.
pub fn request_language(store: &Store, request_id: i64) -> Result<Option<Language>, String> {
    let Some(request) = store.requests()?.into_iter().find(|r| r.id == request_id) else {
        return Ok(None);
    };
    Ok(store.drafts()?.into_iter().find(|d| d.message_id.as_deref() == Some(request.message_id.as_str())).map(|d| d.language))
}

/// Drafts a reminder. Only possible when the request is overdue by the
/// deadline function, which counts confirmed labels only.
pub fn draft_reminder(
    store: &Store,
    templates: &Templates,
    request_id: i64,
    language: Language,
    today: NaiveDate,
    holidays: HolidayCalendar,
) -> Result<i64, String> {
    let (request, account) = request_and_account(store, request_id)?;
    let replies = store.replies(Some(request.id))?;
    let row = hub::status_row(&request, &replies, &store.sent_messages(request.id)?, today, holidays);
    let (true, Some(due)) = (row.overdue, row.due_date) else {
        return Err(format!("request #{request_id} is not overdue on {today}; a reminder is only offered after the due date has passed"));
    };
    let mut v = values(&account, &request.company, today);
    v.request_date = Some(request.sent_on);
    v.due_date = Some(due);
    // The request's article or paragraph: the GDPR's, or the church law's
    // when the request was written under it (the church reminders name it).
    let special = crate::templates::special_in_name(&request.template);
    v.request_article = Some(match (special.as_deref(), request.kind) {
        (Some("evangelische-kirche"), crate::store::Kind::Access) => 19,
        (Some("evangelische-kirche"), crate::store::Kind::Erasure) => 23,
        (Some("katholische-kirche"), crate::store::Kind::Access) => 17,
        (Some("katholische-kirche"), crate::store::Kind::Erasure) => 21,
        (_, crate::store::Kind::Access) => 15,
        (_, crate::store::Kind::Erasure) => 17,
    });
    let (letter, template) = render(templates, LetterKind::Reminder, language, special.as_deref(), &v, request.by_post)?;
    store.add_draft(&NewDraft {
        account_id: account.id,
        kind: LetterKind::Reminder,
        language,
        request_id: Some(request.id),
        company: request.company.clone(),
        to_address: request.address.clone(),
        subject: letter.subject,
        body: letter.body,
        template,
        in_reply_to: Some(request.message_id.clone()),
        created_on: today,
        address_source: if request.address_source.is_empty() { SENT_TO.to_string() } else { request.address_source.clone() },
        // A reminder goes the way the request went.
        by_post: request.by_post,
    })
}

/// Drafts the fixed reply to a request for proof of identity. Only possible
/// when the person has confirmed an `id_requested` reply for the request.
pub fn draft_id_reply(store: &Store, templates: &Templates, request_id: i64, language: Language, today: NaiveDate) -> Result<i64, String> {
    let (request, account) = request_and_account(store, request_id)?;
    let replies = store.replies(Some(request.id))?;
    let asked = replies.iter().rev().find(|r| r.confirmed && r.effective_status() == Status::IdRequested).ok_or_else(|| {
        format!("request #{request_id} has no confirmed reply labelled id_requested; read the reply and confirm its label first")
    })?;
    let mut v = values(&account, &request.company, today);
    v.request_date = Some(request.sent_on);
    let letter = templates.render(LetterKind::IdReply, language, &v)?;
    store.add_draft(&NewDraft {
        account_id: account.id,
        kind: LetterKind::IdReply,
        language,
        request_id: Some(request.id),
        company: request.company.clone(),
        // The answer goes to whoever asked.
        to_address: asked.sender.clone(),
        subject: letter.subject,
        body: letter.body,
        template: templates.id(LetterKind::IdReply, language),
        in_reply_to: (!asked.message_id.is_empty()).then(|| asked.message_id.clone()),
        created_on: today,
        address_source: format!("{REPLY_SENDER}{}", asked.id),
        by_post: false,
    })
}

/// Drafts the answer to a question back from the company, or to its request
/// for details that prove who the person is. The letter carries a marked gap `[[ … ]]` where the person writes the answer; a
/// draft with the gap still in it is never sent or recorded as sent.
pub fn draft_clarification_reply(
    store: &Store,
    templates: &Templates,
    request_id: i64,
    language: Language,
    today: NaiveDate,
) -> Result<i64, String> {
    let (request, account) = request_and_account(store, request_id)?;
    let replies = store.replies(Some(request.id))?;
    let asked = hub::latest_ask(&replies).ok_or_else(|| {
        format!(
            "request #{request_id} has no confirmed reply labelled clarification_requested or id_requested; read the reply and confirm its label first"
        )
    })?;
    // Asked for again: the answer already begun, not a second one.
    let source = format!("{REPLY_SENDER}{}", asked.id);
    let begun = |d: &Draft| {
        d.request_id == Some(request.id)
            && d.kind == LetterKind::ClarificationReply
            && d.sent_on.is_none()
            && d.message_id.is_none()
            && d.address_source == source
    };
    if let Some(draft) = store.drafts()?.into_iter().find(begun) {
        return Ok(draft.id);
    }
    let mut v = values(&account, &request.company, today);
    v.request_date = Some(request.sent_on);
    let letter = templates.render(LetterKind::ClarificationReply, language, &v)?;
    store.add_draft(&NewDraft {
        account_id: account.id,
        kind: LetterKind::ClarificationReply,
        language,
        request_id: Some(request.id),
        company: request.company.clone(),
        to_address: asked.sender.clone(),
        subject: letter.subject,
        body: letter.body,
        template: templates.id(LetterKind::ClarificationReply, language),
        in_reply_to: (!asked.message_id.is_empty()).then(|| asked.message_id.clone()),
        created_on: today,
        address_source: source,
        by_post: false,
    })
}

/// A draft that still has its marked gap `[[ … ]]` has no answer in it yet.
fn refuse_unanswered(draft: &Draft) -> Result<(), String> {
    if draft.kind == LetterKind::ClarificationReply && draft.body.contains("[[") {
        return Err(format!(
            "draft #{} still has the marked gap [[ … ]] where your answer goes; write the answer there and remove the brackets first",
            draft.id
        ));
    }
    Ok(())
}

/// Mark added to a draft's text name once the person has changed it.
const EDITED: &str = ", edited by you";

fn draft_file(dir: &Path, draft_id: i64) -> PathBuf {
    dir.join(format!("draft-{draft_id}.txt"))
}

fn unsent_draft(store: &Store, draft_id: i64) -> Result<Draft, String> {
    let draft = store.draft(draft_id)?;
    match draft.sent_on {
        Some(sent_on) => Err(format!("draft #{draft_id} was sent on {sent_on}; a sent letter cannot be changed")),
        None => Ok(draft),
    }
}

/// Writes one unsent draft into a text file for the person to edit and
/// returns the file. A file that is already there is left alone, so edits
/// in progress are not lost.
pub fn start_editing_draft(store: &Store, draft_id: i64, dir: &Path) -> Result<PathBuf, String> {
    let draft = unsent_draft(store, draft_id)?;
    let path = draft_file(dir, draft_id);
    if path.is_file() {
        return Ok(path);
    }
    std::fs::create_dir_all(dir).map_err(|e| format!("{}: {e}", dir.display()))?;
    let text = format!(
        "# Draft #{} to {} ({}). Edit the subject and the text as you like.\n# Lines starting with # here at the top are notes; they are not sent.\n# The first line after the notes must start with \"Subject: \".\n# When you are done: setaright draft save {}\nSubject: {}\n\n{}\n",
        draft.id, draft.to_address, draft.company, draft.id, draft.subject, draft.body
    );
    std::fs::write(&path, text).map_err(|e| format!("{}: {e}", path.display()))?;
    Ok(path)
}

/// Reads the edited file back into the draft. Returns true if the text
/// changed. The file is removed afterwards.
pub fn save_edited_draft(store: &Store, draft_id: i64, dir: &Path) -> Result<bool, String> {
    let draft = unsent_draft(store, draft_id)?;
    let path = draft_file(dir, draft_id);
    let text = std::fs::read_to_string(&path)
        .map_err(|_| format!("there is no edit in progress for draft #{draft_id}; start one with `setaright draft edit {draft_id}`"))?;
    let letter = crate::templates::read_letter(&text).map_err(|e| format!("{}: {e}. The draft is unchanged.", path.display()))?;
    let changed = set_draft_text(store, draft.id, &letter.subject, &letter.body)?;
    std::fs::remove_file(&path).map_err(|e| format!("{}: {e}", path.display()))?;
    Ok(changed)
}

/// Replaces the subject and text of one unsent letter with the person's
/// own wording (the app's "Text ändern"). Checked like an edited file:
/// a subject, a text, no placeholders left, not too long. Refused once the
/// letter was sent or saved for a mail program. The letter's text name gets
/// ", edited by you". Returns whether anything changed.
pub fn set_draft_text(store: &Store, draft_id: i64, subject: &str, body: &str) -> Result<bool, String> {
    let draft = unsent_draft(store, draft_id)?;
    if draft.message_id.is_some() {
        return Err(format!("draft #{draft_id} was already saved for your mail program; make a new draft to change what it says"));
    }
    let letter = crate::templates::read_letter(&format!("Subject: {}\n\n{}", subject.trim(), body.trim_end()))?;
    if letter.subject == draft.subject && letter.body == draft.body {
        return Ok(false);
    }
    let name = if draft.template.ends_with(EDITED) { draft.template.clone() } else { format!("{}{EDITED}", draft.template) };
    store.update_draft_text(draft_id, &letter.subject, &letter.body, &name)?;
    Ok(true)
}

/// The complete message a draft would be sent as, without sending it.
pub fn preview(store: &Store, draft_id: i64) -> Result<String, String> {
    let draft = store.draft(draft_id)?;
    let account = store.account_by_id(draft.account_id)?;
    let message = outgoing(store, &draft, &account)?;
    Ok(format!("{}{}", review_head(&draft), mailer::review_text(&message)))
}

/// What the person is told above a letter: whose wording it is and where
/// the recipient's address came from.
pub fn review_head(draft: &Draft) -> String {
    let mut head = format!("Letter text: {}\n", draft.template);
    if !draft.address_source.is_empty() {
        head.push_str(&format!("Address from: {}\n", draft.address_source));
    }
    head
}

/// A fingerprint of a letter as shown, so a screen can make sure the
/// letter it sends is still exactly the one the person read.
pub fn fingerprint(text: &str) -> String {
    ring::digest::digest(&ring::digest::SHA256, text.as_bytes()).as_ref().iter().map(|b| format!("{b:02x}")).collect()
}

/// The exact words the person has to type to send draft `id`.
pub fn confirmation_phrase(draft_id: i64) -> String {
    format!("send {draft_id}")
}

/// True if what was typed confirms sending this one draft.
pub fn confirms(typed: &str, draft_id: i64) -> bool {
    typed.split_whitespace().collect::<Vec<_>>().join(" ").to_lowercase() == confirmation_phrase(draft_id)
}

#[derive(Debug, PartialEq, Eq)]
pub enum SendOutcome {
    Sent {
        message_id: String,
        request_id: i64,
    },
    /// The person did not confirm. Nothing left the machine.
    NotConfirmed,
}

/// The message a draft would become. Each call makes a fresh message id.
pub fn outgoing(store: &Store, draft: &Draft, account: &Account) -> Result<Outgoing, String> {
    let references = match draft.request_id {
        Some(request_id) => store.requests()?.into_iter().find(|r| r.id == request_id).map(|r| r.thread_ids).unwrap_or_default(),
        None => Vec::new(),
    };
    let mut references = references;
    if let Some(id) = &draft.in_reply_to
        && !references.contains(id)
    {
        references.push(id.clone());
    }
    Ok(Outgoing {
        from_name: account.from_name.clone(),
        from_address: account.from_address.clone(),
        to_address: draft.to_address.clone(),
        subject: draft.subject.clone(),
        body: draft.body.clone(),
        message_id: mailer::new_message_id(&account.from_address),
        in_reply_to: draft.in_reply_to.clone(),
        references,
    })
}

/// Sends one draft. `confirm` is shown the complete message and the phrase
/// to type, and returns what the person typed; the message goes out only if
/// that is the phrase for this draft. Afterwards the message id, the day
/// and the recipient are stored, and a new request starts its clock.
pub fn send_draft(
    store: &Store,
    secrets: &dyn SecretStore,
    draft_id: i64,
    today: NaiveDate,
    local_test_ca: Option<&Path>,
    confirm: impl FnOnce(&str, &str) -> String,
) -> Result<SendOutcome, String> {
    let draft = store.draft(draft_id)?;
    if let Some(sent_on) = draft.sent_on {
        return Err(format!("draft #{draft_id} was already sent on {sent_on}"));
    }
    refuse_unanswered(&draft)?;
    if draft.by_post {
        return Err(format!("draft #{draft_id} goes by post; make its PDF with `setaright draft pdf {draft_id}`, print and post it"));
    }
    let account = store.account_by_id(draft.account_id)?;
    if !account.can_connect() {
        return Err(format!(
            "the account `{}` has no mail connection; hand the letter to your own mail program with `setaright draft export {draft_id}`",
            account.label
        ));
    }
    // Refuse before showing anything if the account may not connect.
    crate::tls::check_host_allowed(&account.smtp_host, account.remote_allowed)?;
    let message = outgoing(store, &draft, &account)?;

    // The person also sees whose wording this is and where the address
    // came from.
    let review = format!("{}{}", review_head(&draft), mailer::review_text(&message));
    let typed = confirm(&review, &confirmation_phrase(draft_id));
    if !confirms(&typed, draft_id) {
        return Ok(SendOutcome::NotConfirmed);
    }

    let password = crate::oauth::login_secret(&account, secrets, local_test_ca)?;
    mailer::send(&account, &password, local_test_ca, &message)?;
    drop(password);

    // From here on the message is out; record it.
    let request_id = record_letter(store, &draft, account.id, &message.message_id, today)?;
    Ok(SendOutcome::Sent { message_id: message.message_id, request_id })
}

/// Records a letter that left: a new request starts its clock, a follow-up
/// joins its request's thread, and the draft is marked sent.
fn record_letter(store: &Store, draft: &Draft, account_id: i64, message_id: &str, today: NaiveDate) -> Result<i64, String> {
    let request_id = match draft.request_id {
        Some(request_id) => request_id,
        None => {
            let kind = match draft.kind {
                LetterKind::Erasure => Kind::Erasure,
                _ => Kind::Access,
            };
            let request_id = store.add_request(&NewRequest {
                company: draft.company.clone(),
                address: draft.to_address.clone(),
                kind,
                sent_on: today,
                message_id: message_id.to_string(),
                subject: draft.subject.clone(),
                account_id: Some(account_id),
                address_source: draft.address_source.clone(),
            })?;
            store.set_draft_request(draft.id, request_id)?;
            request_id
        }
    };
    store.record_sent(request_id, Some(draft.id), draft.kind, message_id, today, &draft.to_address)?;
    store.mark_draft_sent(draft.id, today, message_id)?;
    Ok(request_id)
}

/// A letter handed to the person's own mail program.
pub struct Exported {
    /// The e-mail file, which mail programs open as a draft.
    pub path: PathBuf,
    /// The same letter as a mailto link, for programs that do not open the
    /// file as a draft.
    pub mailto: String,
}

/// Writes an unsent draft as an e-mail file into `dir`. Nothing is sent and
/// nothing is recorded as sent; that happens with [`mark_sent_by_hand`]
/// once the person has sent it. Exporting again gives the same Message-ID.
pub fn export_draft(store: &Store, draft_id: i64, dir: &Path) -> Result<Exported, String> {
    let draft = store.draft(draft_id)?;
    if let Some(sent_on) = draft.sent_on {
        return Err(format!("draft #{draft_id} was already sent on {sent_on}"));
    }
    refuse_unanswered(&draft)?;
    if draft.by_post {
        return Err(format!("draft #{draft_id} goes by post; make its PDF with `setaright draft pdf {draft_id}`, print and post it"));
    }
    let account = store.account_by_id(draft.account_id)?;
    let mut message = outgoing(store, &draft, &account)?;
    match &draft.message_id {
        Some(id) => message.message_id = id.clone(),
        None => store.set_draft_exported_id(draft_id, &message.message_id)?,
    }
    std::fs::create_dir_all(dir).map_err(|e| format!("{}: {e}", dir.display()))?;
    let path = dir.join(format!("letter-{draft_id}.eml"));
    std::fs::write(&path, mailer::eml_bytes(&message)?).map_err(|e| format!("{}: {e}", path.display()))?;
    Ok(Exported { path, mailto: mailer::mailto(&message) })
}

/// The PDF of a letter on paper, ready to print, sign and post. Making it
/// fixes the wording, as handing a letter to a mail program does; nothing
/// is recorded as sent until the person says when they posted it
/// ([`mark_sent_by_hand`]). `today` is the date printed on the letter.
pub fn letter_pdf(store: &Store, draft_id: i64, today: NaiveDate) -> Result<Vec<u8>, String> {
    let draft = store.draft(draft_id)?;
    if !draft.by_post {
        return Err(format!("draft #{draft_id} goes by e-mail, not by post"));
    }
    if let Some(sent_on) = draft.sent_on {
        return Err(format!("draft #{draft_id} was already posted on {sent_on}"));
    }
    let account = store.account_by_id(draft.account_id)?;
    if account.postal_address.trim().is_empty() {
        // The reply is asked for at this address: no letter without it.
        return Err("the letter needs your address".to_string());
    }
    if draft.message_id.is_none() {
        store.set_draft_exported_id(draft_id, &mailer::new_message_id(&account.from_address))?;
    }
    let mut sender: Vec<String> = vec![account.from_name.trim().to_string()];
    sender.extend(account.postal_address.lines().map(str::trim).filter(|l| !l.is_empty()).map(str::to_string));
    if !account.from_address.is_empty() {
        sender.push(account.from_address.clone());
    }
    let mut recipient = vec![draft.company.clone()];
    recipient.extend(draft.to_address.lines().map(str::trim).filter(|l| !l.is_empty()).map(str::to_string));
    crate::pdf::render(&crate::pdf::PaperLetter {
        sender,
        recipient,
        date: crate::templates::written_date(today, draft.language),
        subject: draft.subject.clone(),
        body: draft.body.clone(),
    })
}

/// Records that the person sent a draft from their own mail program on
/// `sent_on`. Their program may give the letter a Message-ID of its own;
/// replies are then tied to the request by sender and subject.
pub fn mark_sent_by_hand(store: &Store, draft_id: i64, sent_on: NaiveDate) -> Result<i64, String> {
    let draft = store.draft(draft_id)?;
    if let Some(sent_on) = draft.sent_on {
        return Err(format!("draft #{draft_id} was already recorded as sent on {sent_on}"));
    }
    refuse_unanswered(&draft)?;
    let account = store.account_by_id(draft.account_id)?;
    let message_id = match &draft.message_id {
        Some(id) => id.clone(),
        None => mailer::new_message_id(&account.from_address),
    };
    record_letter(store, &draft, account.id, &message_id, sent_on)
}

#[cfg(test)]
mod tests {
    use super::*;

    /// Every letter in every language: nothing left unfilled, and a PDF can
    /// be made of it. SETARIGHT_LETTERS_TO=folder keeps the PDFs to look at.
    #[test]
    fn every_letter_fits_on_paper_in_every_language() {
        let keep = std::env::var("SETARIGHT_LETTERS_TO").ok().map(PathBuf::from);
        let day = |d| NaiveDate::from_ymd_opt(2026, 11, d).unwrap();
        let v = Values {
            name: "Zoë Müller-Šimůnková".into(),
            address: "Λεωφόρος 1\n12345 Łódź".into(),
            company: "Țară & Ørsted AB".into(),
            today: day(13),
            request_date: Some(day(2)),
            due_date: Some(day(30)),
            request_article: Some(15),
            details: vec![("email".into(), "zoe@example.org".into())],
        };
        for language in Language::ALL {
            for kind in LetterKind::ALL {
                let mut v = v.clone();
                if !kind.placeholders().contains(&"details") {
                    v.details.clear();
                }
                let letter = Templates::built_in().render(kind, language, &v).unwrap();
                let name = format!("{}.{}", kind.as_str(), language.as_str());
                for text in [&letter.subject, &letter.body] {
                    assert!(!text.contains("{{") && !text.contains("}}") && !text.contains('\u{fffd}'), "{name}: {text}");
                    // Croatian dates end with a full stop of their own.
                    assert!(!text.contains("2026.."), "{name}: {text}");
                }
                assert_eq!(letter.body.contains("[["), kind == LetterKind::ClarificationReply, "{name}");
                let pdf = crate::pdf::render(&crate::pdf::PaperLetter {
                    sender: std::iter::once(v.name.as_str()).chain(v.address.lines()).map(str::to_string).collect(),
                    recipient: vec![v.company.clone()],
                    date: crate::templates::written_date(v.today, language),
                    subject: letter.subject,
                    body: letter.body,
                })
                .unwrap_or_else(|e| panic!("{name}: {e}"));
                if let Some(dir) = &keep {
                    std::fs::write(dir.join(format!("{name}.pdf")), pdf).unwrap();
                }
            }
        }
    }

    #[test]
    fn a_letter_on_paper_has_one_letter_head_and_asks_for_a_reply_by_post() {
        let templates = Templates::built_in();
        let v = Values {
            name: "Erika Mustermann".into(),
            address: "Musterweg 1\n12345 Musterstadt".into(),
            company: "Bergblick  Versicherung AG".into(),
            today: NaiveDate::from_ymd_opt(2026, 12, 15).unwrap(),
            request_date: None,
            due_date: None,
            request_article: None,
            details: vec![],
        };
        for (language, to, by_mail, by_post) in [
            (Language::German, "An: ", "per E-Mail", "Bitte antworten Sie mir per Post an die oben angegebene Anschrift."),
            (Language::English, "To: ", "by e-mail", "Please reply by post to the address given above."),
        ] {
            for kind in [LetterKind::Access, LetterKind::Erasure] {
                let (mail, _) = render(&templates, kind, language, None, &v, false).unwrap();
                assert!(mail.body.contains(to) && mail.body.contains(by_mail), "the e-mail keeps both: {}", mail.body);
                let (paper, _) = render(&templates, kind, language, None, &v, true).unwrap();
                assert!(!paper.body.contains(to) && !paper.body.contains("Datum:") && !paper.body.contains("Date:"), "{}", paper.body);
                assert!(!paper.body.contains(by_mail) && paper.body.contains(by_post), "{}", paper.body);
                assert!(!paper.body.starts_with('\n'), "{:?}", &paper.body[..20]);
                // Nothing else changes.
                assert_eq!(paper.body.lines().count() + 3, mail.body.trim_start_matches('\n').lines().count());
            }
        }
        // Every language: the head goes, the rest stays.
        for language in Language::ALL {
            let (mail, _) = render(&templates, LetterKind::Access, language, None, &v, false).unwrap();
            let (paper, _) = render(&templates, LetterKind::Access, language, None, &v, true).unwrap();
            assert!(!paper.body.contains("Bergblick Versicherung AG\n"), "{language:?}: {}", paper.body);
            assert!(paper.body.len() < mail.body.len(), "{language:?}");
        }
        // A text changed by hand at the top stays as it is.
        let own = "Dear privacy team,\n\nTo: whom it may concern\n";
        assert_eq!(for_post(own, "Bergblick Versicherung AG", Language::English), own);
    }

    #[test]
    fn address_sources_are_read_back_as_written() {
        assert_eq!(address_from(TYPED_BY_YOU), AddressFrom::TypedByYou);
        assert_eq!(address_from(SENT_TO), AddressFrom::RequestAddress);
        assert_eq!(address_from("the sender of reply #12"), AddressFrom::ReplySender(12));
        assert_eq!(
            address_from("company directory, record `bergblick` (Datenanfragen.de, CC0)"),
            AddressFrom::Directory { slug: "bergblick".into(), source: Some("Datenanfragen.de, CC0".into()) }
        );
        assert_eq!(address_from("company directory, record `x`"), AddressFrom::Directory { slug: "x".into(), source: None });
        assert_eq!(address_from("somewhere else"), AddressFrom::Other("somewhere else".into()));
    }

    #[test]
    fn special_texts_are_used_where_they_exist_and_the_church_law_sets_its_period() {
        let day = |y, m, d| NaiveDate::from_ymd_opt(y, m, d).unwrap();
        let (store, account) = store_with_account();
        let templates = Templates::built_in();
        // A tracking company, in French: Datenanfragen.de's tracking text.
        let id = draft_request_special(
            &store,
            &templates,
            &account,
            LetterKind::Access,
            Language::French,
            "Pub SA",
            "dpo@pub.example",
            TYPED_BY_YOU,
            Some("access-tracking"),
            day(2026, 10, 1),
        )
        .unwrap();
        assert!(store.draft(id).unwrap().template.ends_with(" special:tracking"));
        // A special text that does not exist in the language: the general letter.
        let id = draft_request_special(
            &store,
            &templates,
            &account,
            LetterKind::Erasure,
            Language::French,
            "Église",
            "dpo@eglise.example",
            TYPED_BY_YOU,
            Some("erasure-evangelische-kirche"),
            day(2026, 10, 1),
        )
        .unwrap();
        assert_eq!(store.draft(id).unwrap().template, crate::templates::template_id(LetterKind::Erasure, Language::French));

        // A body of the Protestant church: its law, its three months.
        let id = draft_request_special(
            &store,
            &templates,
            &account,
            LetterKind::Access,
            Language::German,
            "Kirchenkreis Beispiel",
            "ds@kirche.example",
            TYPED_BY_YOU,
            Some("access-evangelische-kirche"),
            day(2026, 10, 1),
        )
        .unwrap();
        assert!(store.draft(id).unwrap().body.contains("§ 19 des Kirchengesetzes über den Datenschutz der Evangelischen Kirche"));
        let request = mark_sent_by_hand(&store, id, day(2026, 10, 1)).unwrap();
        let r = store.requests().unwrap().into_iter().find(|r| r.id == request).unwrap();
        let row = hub::status_row(&r, &[], &store.sent_messages(request).unwrap(), day(2026, 12, 1), HolidayCalendar::DeNationwide);
        // 1 October + 3 months = 1 January 2027, a holiday: Monday 4 January.
        assert_eq!(row.due_date, Some(day(2027, 1, 4)));
        assert!(
            draft_reminder(&store, &templates, request, Language::German, day(2026, 12, 1), HolidayCalendar::DeNationwide).is_err(),
            "not overdue after two months"
        );
        let reminder = store
            .draft(draft_reminder(&store, &templates, request, Language::German, day(2027, 1, 10), HolidayCalendar::DeNationwide).unwrap())
            .unwrap();
        assert!(reminder.body.contains("eine Anfrage nach § 19 DSG-EKD gestellt"), "{}", reminder.body);
        assert!(reminder.body.contains("drei Monaten"));
        assert!(reminder.template.ends_with(" special:evangelische-kirche"));
    }

    #[test]
    fn a_draft_is_written_again_in_another_language_with_its_details() {
        let day = NaiveDate::from_ymd_opt(2026, 11, 13).unwrap();
        let (store, account) = store_with_account();
        store.add_profile_item("email", "erika1987@mail.example", "").unwrap();
        let detail = store.profile().unwrap().into_iter().find(|p| p.kind == "email").unwrap().id;
        let templates = Templates::built_in();
        let id = draft_request(
            &store,
            &templates,
            &account,
            LetterKind::Access,
            Language::German,
            "Bergblick AG",
            "dsb@bergblick.example",
            TYPED_BY_YOU,
            day,
        )
        .unwrap();
        choose_details(&store, &templates, id, &[detail]).unwrap();
        change_language(&store, &templates, id, Language::French).unwrap();
        let draft = store.draft(id).unwrap();
        assert_eq!(draft.language, Language::French);
        assert_eq!(draft.subject, "Demande d'accès en vertu de l'article 15 du RGPD");
        assert!(draft.body.contains("E-mail: erika1987@mail.example"), "the picked detail stays");
        assert_eq!(draft.template, crate::templates::template_id(LetterKind::Access, Language::French));
        // And back; details can still be changed afterwards.
        change_language(&store, &templates, id, Language::German).unwrap();
        choose_details(&store, &templates, id, &[]).unwrap();
        assert!(!store.draft(id).unwrap().body.contains("erika1987"));

        // A special text stays special where it exists in the new language; else the general letter.
        let tracking = draft_request_special(
            &store,
            &templates,
            &account,
            LetterKind::Access,
            Language::German,
            "Pub GmbH",
            "dpo@pub.example",
            TYPED_BY_YOU,
            Some("access-tracking"),
            day,
        )
        .unwrap();
        choose_details(&store, &templates, tracking, &[detail]).unwrap();
        change_language(&store, &templates, tracking, Language::Dutch).unwrap();
        assert!(store.draft(tracking).unwrap().template.ends_with(" special:tracking"));
        let church = draft_request_special(
            &store,
            &templates,
            &account,
            LetterKind::Access,
            Language::German,
            "Kirchenkreis",
            "ds@kirche.example",
            TYPED_BY_YOU,
            Some("access-evangelische-kirche"),
            day,
        )
        .unwrap();
        change_language(&store, &templates, church, Language::French).unwrap();
        assert_eq!(store.draft(church).unwrap().template, crate::templates::template_id(LetterKind::Access, Language::French));

        // A draft changed by hand is not rewritten.
        set_draft_text(&store, id, "Meine Anfrage", "Hallo, bitte Auskunft.").unwrap();
        assert!(change_language(&store, &templates, id, Language::English).unwrap_err().contains("changed by hand"));
    }

    #[test]
    fn only_the_exact_phrase_for_this_draft_confirms() {
        assert!(confirms("send 3", 3));
        assert!(confirms("  SEND   3 \n", 3));
        for typed in ["", "y", "yes", "send", "send 4", "send 33", "send all", "3", "send 3 4"] {
            assert!(!confirms(typed, 3), "{typed:?} must not confirm");
        }
    }

    fn store_with_account() -> (Store, Account) {
        use crate::providers::SmtpSecurity;
        use crate::store::NewAccount;
        let store = Store::in_memory();
        store
            .add_account(&NewAccount {
                label: "test".into(),
                from_name: "Erika Mustermann".into(),
                postal_address: "Musterweg 1\n00000 Musterstadt".into(),
                from_address: "erika.mustermann@example.org".into(),
                username: "tester".into(),
                imap_host: "127.0.0.1".into(),
                imap_port: 1,
                smtp_host: "127.0.0.1".into(),
                smtp_port: 1,
                smtp_security: SmtpSecurity::Tls,
                remote_allowed: false,
                oauth: None,
            })
            .unwrap();
        let account = store.account("test").unwrap();
        (store, account)
    }

    #[test]
    fn a_letter_carries_exactly_the_details_picked_for_it() {
        let (store, account) = store_with_account();
        let today = NaiveDate::from_ymd_opt(2026, 11, 11).unwrap();
        // The name and address every letter has are not offered again.
        store.add_profile_item("name", "Erika  Mustermann", "").unwrap();
        store.add_profile_item("address", "Musterweg 1\n00000 Musterstadt", "").unwrap();
        let old_mail = store.add_profile_item("email", "erika1987@mail.example", "old").unwrap();
        let phone = store.add_profile_item("phone", "+49 151 0000000", "").unwrap();
        let former = store.add_profile_item("address", "Hauptstraße 5\n1010 Wien", "former").unwrap();
        let offered: Vec<i64> = selectable_details(&account, &store.profile().unwrap()).iter().map(|p| p.id).collect();
        assert_eq!(offered, vec![old_mail, former, phone], "letter order: e-mail, address, phone");

        let templates = Templates::built_in();
        let id = draft_request(
            &store,
            &templates,
            &account,
            LetterKind::Access,
            Language::German,
            "Bergblick AG",
            "dsb@bergblick.example",
            "test",
            today,
        )
        .unwrap();
        let plain = store.draft(id).unwrap().body;
        assert!(!plain.contains("E-Mail:") && !plain.contains("Telefon"));

        // Picked in any order, they appear in letter order; the phone was not picked and is not there.
        choose_details(&store, &templates, id, &[former, old_mail]).unwrap();
        let draft = store.draft(id).unwrap();
        assert!(draft.body.contains(
            "Erika Mustermann\nMusterweg 1\n00000 Musterstadt\nE-Mail: erika1987@mail.example\nFrühere Anschrift: Hauptstraße 5, 1010 Wien\n\n"
        ), "{}", draft.body);
        assert!(!draft.body.contains("0000000"));
        // A draft from before "former" was in the label can still be changed.
        let old_style = draft.body.replace("Frühere Anschrift:", "Anschrift:");
        store.update_draft_details(id, &old_style, &[old_mail, former]).unwrap();
        choose_details(&store, &templates, id, &[old_mail]).unwrap();
        assert!(!store.draft(id).unwrap().body.contains("Hauptstraße"));
        choose_details(&store, &templates, id, &[former, old_mail]).unwrap();
        assert_eq!(draft.details, vec![old_mail, former]);
        // Taking them out again gives the plain letter back, word for word.
        choose_details(&store, &templates, id, &[]).unwrap();
        assert_eq!(store.draft(id).unwrap().body, plain);

        // Not one of the person's details, or one every letter has anyway.
        assert!(choose_details(&store, &templates, id, &[9999]).is_err());
        let name = store.profile().unwrap().into_iter().find(|p| p.kind == "name").unwrap().id;
        assert!(choose_details(&store, &templates, id, &[name]).is_err());

        // A letter edited by hand is not rewritten.
        let edited = plain.replace("Sehr geehrte Damen und Herren", "Guten Tag");
        store.update_draft_text(id, &store.draft(id).unwrap().subject, &edited, "edited").unwrap();
        let error = choose_details(&store, &templates, id, &[old_mail]).unwrap_err();
        assert!(error.contains("no longer matches"), "{error}");
        assert_eq!(store.draft(id).unwrap().body, edited);

        // Nor one saved for a mail program, nor one that was sent.
        let id2 = draft_request(
            &store,
            &templates,
            &account,
            LetterKind::Erasure,
            Language::English,
            "Bergblick AG",
            "dsb@bergblick.example",
            "test",
            today,
        )
        .unwrap();
        store.set_draft_exported_id(id2, "<x@example.org>").unwrap();
        assert!(choose_details(&store, &templates, id2, &[old_mail]).unwrap_err().contains("mail program"));
        let id3 = draft_request(
            &store,
            &templates,
            &account,
            LetterKind::Erasure,
            Language::English,
            "Bergblick AG",
            "dsb@bergblick.example",
            "test",
            today,
        )
        .unwrap();
        choose_details(&store, &templates, id3, &[phone]).unwrap();
        assert!(store.draft(id3).unwrap().body.contains("\nPhone: +49 151 0000000\n"));
        store.mark_draft_sent(id3, today, "<y@example.org>").unwrap();
        assert!(choose_details(&store, &templates, id3, &[]).unwrap_err().contains("already sent"));
    }

    #[test]
    fn your_own_text_without_a_details_place_takes_no_details() {
        let (store, account) = store_with_account();
        let today = NaiveDate::from_ymd_opt(2026, 11, 11).unwrap();
        let mail = store.add_profile_item("email", "erika1987@mail.example", "").unwrap();
        let dir = std::env::temp_dir().join(format!("setaright-details-{}", std::process::id()));
        let _ = std::fs::remove_dir_all(&dir);
        std::fs::create_dir_all(&dir).unwrap();
        std::fs::write(dir.join("access.en.txt"), "Subject: My data\n\nHello {{company}},\nplease send my data.\n{{name}}\n{{address}}\n")
            .unwrap();
        let templates = Templates::with_folder(&dir);
        let id = draft_request(
            &store,
            &templates,
            &account,
            LetterKind::Access,
            Language::English,
            "Bergblick AG",
            "dsb@bergblick.example",
            "test",
            today,
        )
        .unwrap();
        let error = choose_details(&store, &templates, id, &[mail]).unwrap_err();
        assert!(error.contains("{{details}}"), "{error}");
        assert!(store.draft(id).unwrap().details.is_empty());
        let _ = std::fs::remove_dir_all(&dir);
    }
}
