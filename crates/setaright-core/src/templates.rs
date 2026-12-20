// SPDX-License-Identifier: GPL-3.0-or-later
//! The letter texts. A letter is a template with a handful of placeholders
//! filled in: the person's name and postal address, the company's name, and
//! dates. Nothing else changes from case to case: no code and no model
//! writes, shortens or rephrases a sentence.
//!
//! The tool ships one built-in text per letter and language. The person
//! can replace any of them with their own wording: a text file in the data
//! folder takes the place of the built-in one. Whatever they write is
//! theirs; the tool only checks that the file has a subject line and uses
//! no placeholder it cannot fill, and then fills the placeholders exactly
//! as it does for the built-in text.
//!
//! The built-in wording is prototype wording. It has not been reviewed by
//! a lawyer. German and English are Setaright's own; access, erasure and
//! reminder in eight more languages are Datenanfragen.de's templates (CC0),
//! converted by `tools/letters/convert_datenanfragen.py`; the reply to a
//! request for proof of identity in those languages is machine-translated
//! from the English (backlog L2). Romanian and Swedish: Datenanfragen.de
//! has one letter each (ro access, sv reminder); the others are
//! machine-translated from its English templates.

use chrono::NaiveDate;
use std::path::{Path, PathBuf};

/// Which letter.
#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub enum LetterKind {
    /// Access request, Art. 15 GDPR.
    Access,
    /// Erasure request, Art. 17 GDPR.
    Erasure,
    /// Reminder after the due date has passed.
    Reminder,
    /// Reply to a request for proof of identity.
    IdReply,
    /// Answer to a question back from the company.
    ClarificationReply,
}

impl LetterKind {
    pub const ALL: [LetterKind; 5] =
        [LetterKind::Access, LetterKind::Erasure, LetterKind::Reminder, LetterKind::IdReply, LetterKind::ClarificationReply];

    pub fn as_str(self) -> &'static str {
        match self {
            LetterKind::Access => "access",
            LetterKind::Erasure => "erasure",
            LetterKind::Reminder => "reminder",
            LetterKind::IdReply => "id_reply",
            LetterKind::ClarificationReply => "clarification_reply",
        }
    }

    pub fn parse(text: &str) -> Option<LetterKind> {
        let text = text.replace('-', "_");
        LetterKind::ALL.into_iter().find(|k| k.as_str() == text)
    }

    /// What the letter is, in words.
    pub fn describe(self) -> &'static str {
        match self {
            LetterKind::Access => "access request (Art. 15)",
            LetterKind::Erasure => "erasure request (Art. 17)",
            LetterKind::Reminder => "reminder after the due date",
            LetterKind::IdReply => "reply to a request for proof of identity",
            LetterKind::ClarificationReply => "answer to a question back from the company",
        }
    }

    /// The placeholders the tool can fill for this letter.
    pub fn placeholders(self) -> &'static [&'static str] {
        match self {
            LetterKind::Access | LetterKind::Erasure => &["company", "today", "name", "address", "details"],
            LetterKind::IdReply | LetterKind::ClarificationReply => &["company", "today", "name", "address", "request_date"],
            LetterKind::Reminder => &["company", "today", "name", "address", "request_date", "due_date", "request_article"],
        }
    }
}

/// The languages letters are written in.
#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub enum Language {
    German,
    English,
    Czech,
    Greek,
    Spanish,
    French,
    Croatian,
    Italian,
    Dutch,
    Portuguese,
    Romanian,
    Swedish,
}

impl Language {
    pub const ALL: [Language; 12] = [
        Language::German,
        Language::English,
        Language::Czech,
        Language::Greek,
        Language::Spanish,
        Language::French,
        Language::Croatian,
        Language::Italian,
        Language::Dutch,
        Language::Portuguese,
        Language::Romanian,
        Language::Swedish,
    ];

    pub fn as_str(self) -> &'static str {
        match self {
            Language::German => "de",
            Language::English => "en",
            Language::Czech => "cs",
            Language::Greek => "el",
            Language::Spanish => "es",
            Language::French => "fr",
            Language::Croatian => "hr",
            Language::Italian => "it",
            Language::Dutch => "nl",
            Language::Portuguese => "pt",
            Language::Romanian => "ro",
            Language::Swedish => "sv",
        }
    }

    pub fn parse(text: &str) -> Option<Language> {
        let text = text.trim().to_lowercase();
        Language::ALL.into_iter().find(|l| l.as_str() == text)
    }

    /// German and English are Setaright's own wording; the others come
    /// from Datenanfragen.de or a machine translation.
    pub fn own_wording(self) -> bool {
        matches!(self, Language::German | Language::English)
    }
}

/// The built-in texts: one row per language (in `Language::ALL` order),
/// one column per letter (in `LetterKind::ALL` order).
const BUILT_IN: [[&str; 5]; 12] = [
    [
        include_str!("../templates/access.de.txt"),
        include_str!("../templates/erasure.de.txt"),
        include_str!("../templates/reminder.de.txt"),
        include_str!("../templates/id_reply.de.txt"),
        include_str!("../templates/clarification_reply.de.txt"),
    ],
    [
        include_str!("../templates/access.en.txt"),
        include_str!("../templates/erasure.en.txt"),
        include_str!("../templates/reminder.en.txt"),
        include_str!("../templates/id_reply.en.txt"),
        include_str!("../templates/clarification_reply.en.txt"),
    ],
    [
        include_str!("../templates/access.cs.txt"),
        include_str!("../templates/erasure.cs.txt"),
        include_str!("../templates/reminder.cs.txt"),
        include_str!("../templates/id_reply.cs.txt"),
        include_str!("../templates/clarification_reply.cs.txt"),
    ],
    [
        include_str!("../templates/access.el.txt"),
        include_str!("../templates/erasure.el.txt"),
        include_str!("../templates/reminder.el.txt"),
        include_str!("../templates/id_reply.el.txt"),
        include_str!("../templates/clarification_reply.el.txt"),
    ],
    [
        include_str!("../templates/access.es.txt"),
        include_str!("../templates/erasure.es.txt"),
        include_str!("../templates/reminder.es.txt"),
        include_str!("../templates/id_reply.es.txt"),
        include_str!("../templates/clarification_reply.es.txt"),
    ],
    [
        include_str!("../templates/access.fr.txt"),
        include_str!("../templates/erasure.fr.txt"),
        include_str!("../templates/reminder.fr.txt"),
        include_str!("../templates/id_reply.fr.txt"),
        include_str!("../templates/clarification_reply.fr.txt"),
    ],
    [
        include_str!("../templates/access.hr.txt"),
        include_str!("../templates/erasure.hr.txt"),
        include_str!("../templates/reminder.hr.txt"),
        include_str!("../templates/id_reply.hr.txt"),
        include_str!("../templates/clarification_reply.hr.txt"),
    ],
    [
        include_str!("../templates/access.it.txt"),
        include_str!("../templates/erasure.it.txt"),
        include_str!("../templates/reminder.it.txt"),
        include_str!("../templates/id_reply.it.txt"),
        include_str!("../templates/clarification_reply.it.txt"),
    ],
    [
        include_str!("../templates/access.nl.txt"),
        include_str!("../templates/erasure.nl.txt"),
        include_str!("../templates/reminder.nl.txt"),
        include_str!("../templates/id_reply.nl.txt"),
        include_str!("../templates/clarification_reply.nl.txt"),
    ],
    [
        include_str!("../templates/access.pt.txt"),
        include_str!("../templates/erasure.pt.txt"),
        include_str!("../templates/reminder.pt.txt"),
        include_str!("../templates/id_reply.pt.txt"),
        include_str!("../templates/clarification_reply.pt.txt"),
    ],
    [
        include_str!("../templates/access.ro.txt"),
        include_str!("../templates/erasure.ro.txt"),
        include_str!("../templates/reminder.ro.txt"),
        include_str!("../templates/id_reply.ro.txt"),
        include_str!("../templates/clarification_reply.ro.txt"),
    ],
    [
        include_str!("../templates/access.sv.txt"),
        include_str!("../templates/erasure.sv.txt"),
        include_str!("../templates/reminder.sv.txt"),
        include_str!("../templates/id_reply.sv.txt"),
        include_str!("../templates/clarification_reply.sv.txt"),
    ],
];

/// The text of a template file, exactly as shipped.
pub fn source(kind: LetterKind, language: Language) -> &'static str {
    let row = Language::ALL.iter().position(|l| *l == language).expect("every language is in ALL");
    let column = LetterKind::ALL.iter().position(|k| *k == kind).expect("every kind is in ALL");
    BUILT_IN[row][column]
}

// ----- special texts (backlog D8) -----

/// The name of a special text as a directory record gives it
/// (`access-tracking`, `erasure-evangelische-kirche`), without the letter.
pub fn special_name(record_value: &str) -> &str {
    let value = record_value.trim();
    value.strip_prefix("access-").or_else(|| value.strip_prefix("erasure-")).unwrap_or(value)
}

/// The special text for a letter, if there is one in this language.
pub fn special_source(name: &str, kind: LetterKind, language: Language) -> Option<&'static str> {
    let name = special_name(name);
    crate::special_texts::SPECIAL
        .iter()
        .find(|(n, k, l, _)| *n == name && *k == kind.as_str() && *l == language.as_str())
        .map(|(_, _, _, text)| *text)
}

/// True if Setaright has the special text in at least one language.
pub fn special_known(name: &str) -> bool {
    let name = special_name(name);
    crate::special_texts::SPECIAL.iter().any(|(n, _, _, _)| *n == name)
}

/// The special text named in a stored text name (`… special:tracking`).
pub fn special_in_name(stored: &str) -> Option<String> {
    let stored = stored.strip_suffix(", edited by you").unwrap_or(stored);
    stored.rsplit_once(" special:").map(|(_, name)| name.to_string())
}

/// Name of the built-in template, stored with each draft made from it.
pub fn template_id(kind: LetterKind, language: Language) -> String {
    format!("built-in {}.{} v1", kind.as_str(), language.as_str())
}

/// Which text a draft was made from, read back from the name stored with
/// it, so a screen can say it in the person's language.
#[derive(Debug, Clone, PartialEq, Eq)]
pub struct TextName {
    /// True for the person's own text, false for the built-in one.
    pub own: bool,
    pub kind: LetterKind,
    pub language: Language,
    /// The person changed this draft's text by hand.
    pub edited: bool,
    /// The special text it was made from, if any (`tracking`, …).
    pub special: Option<String>,
}

/// None for a name in another form; show that one as it is.
pub fn text_name(stored: &str) -> Option<TextName> {
    let special = special_in_name(stored);
    let full = stored;
    let stored = match (&special, full.rsplit_once(" special:")) {
        (Some(_), Some((rest, _))) => {
            if full.ends_with(", edited by you") {
                format!("{rest}, edited by you")
            } else {
                rest.to_string()
            }
        }
        _ => full.to_string(),
    };
    let stored = stored.as_str();
    let (stored, edited) = match stored.strip_suffix(", edited by you") {
        Some(rest) => (rest, true),
        None => (stored, false),
    };
    let (own, rest) = if let Some(rest) = stored.strip_prefix("built-in ") {
        (false, rest.rsplit_once(' ').map(|(name, _version)| name)?)
    } else {
        (true, stored.strip_prefix("your own text for ")?)
    };
    let (kind, language) = rest.split_once('.')?;
    Some(TextName { own, kind: LetterKind::parse(kind)?, language: Language::parse(language)?, edited, special })
}

/// Longest template the tool accepts, in characters.
pub const MAX_TEMPLATE_CHARS: usize = 20_000;

/// Checks a template text: it needs a `Subject: ` line and a body, and may
/// only use placeholders the tool can fill for this letter. Returns notes
/// that are worth a look but do not stop the template from being used.
pub fn check(kind: LetterKind, text: &str) -> Result<Vec<String>, String> {
    if text.chars().count() > MAX_TEMPLATE_CHARS {
        return Err(format!("the template is longer than {MAX_TEMPLATE_CHARS} characters"));
    }
    let (subject, body) = split(text)?;
    if subject.is_empty() {
        return Err("the subject line is empty".to_string());
    }
    if body.is_empty() {
        return Err("the letter has no text below the subject line".to_string());
    }
    let allowed = kind.placeholders();
    let mut rest = text;
    while let Some(start) = rest.find("{{") {
        let after = &rest[start + 2..];
        let Some(end) = after.find("}}") else {
            return Err("a `{{` has no closing `}}`".to_string());
        };
        let name = &after[..end];
        if !allowed.contains(&name) {
            return Err(format!(
                "`{{{{{name}}}}}` is not a placeholder this letter can fill; it can use {}",
                allowed.iter().map(|p| format!("{{{{{p}}}}}")).collect::<Vec<_>>().join(" ")
            ));
        }
        rest = &after[end + 2..];
    }
    let mut notes = Vec::new();
    if !text.contains("{{name}}") {
        notes.push("the letter never uses {{name}}, so it does not say who you are".to_string());
    }
    if kind.placeholders().contains(&"details") && !text.contains("{{details}}") {
        notes.push(
            "the letter never uses {{details}}, so details you pick for a letter (an old e-mail address, a former address) cannot go in"
                .to_string(),
        );
    }
    if kind == LetterKind::Reminder && !text.contains("{{request_date}}") {
        notes.push("the reminder never uses {{request_date}}, so it does not say which request it means".to_string());
    }
    Ok(notes)
}

/// The letter texts in use: built-in ones, and the person's own versions
/// from a folder, where they exist.
#[derive(Debug, Clone, Default)]
pub struct Templates {
    custom_dir: Option<PathBuf>,
}

impl Templates {
    /// Built-in texts only.
    #[cfg(any(test, feature = "test-support"))]
    pub fn built_in() -> Templates {
        Templates::default()
    }

    /// Built-in texts, replaced by files in `dir` where present.
    pub fn with_folder(dir: &Path) -> Templates {
        Templates { custom_dir: Some(dir.to_path_buf()) }
    }

    /// Where the person's own version of a letter lives, if a folder is set.
    pub fn path(&self, kind: LetterKind, language: Language) -> Option<PathBuf> {
        self.custom_dir.as_ref().map(|dir| dir.join(format!("{}.{}.txt", kind.as_str(), language.as_str())))
    }

    /// True if the person has their own version of this letter.
    pub fn is_own(&self, kind: LetterKind, language: Language) -> bool {
        self.path(kind, language).is_some_and(|p| p.is_file())
    }

    /// The text in use for a letter.
    pub fn text(&self, kind: LetterKind, language: Language) -> Result<String, String> {
        match self.path(kind, language).filter(|p| p.is_file()) {
            Some(path) => std::fs::read_to_string(&path).map_err(|e| format!("{}: {e}", path.display())),
            None => Ok(source(kind, language).to_string()),
        }
    }

    /// Name stored with each draft: which text it was made from.
    pub fn id(&self, kind: LetterKind, language: Language) -> String {
        if self.is_own(kind, language) {
            format!("your own text for {}.{}", kind.as_str(), language.as_str())
        } else {
            template_id(kind, language)
        }
    }

    /// Fills the placeholders of the text in use.
    pub fn render(&self, kind: LetterKind, language: Language, values: &Values) -> Result<Letter, String> {
        let text = self.text(kind, language)?;
        if self.is_own(kind, language) {
            check(kind, &text).map_err(|e| {
                format!(
                    "your own text for the {} ({}) cannot be used: {e}. Fix the file, or go back to the built-in text with `setaright template reset {} {}`",
                    kind.describe(),
                    language.as_str(),
                    kind.as_str(),
                    language.as_str()
                )
            })?;
        }
        render_text(&text, language, values)
    }

    /// Fills a letter, with the special text a record names where one
    /// exists in this language and the person has no own text for the
    /// letter. Returns the letter and the text's name to store with it.
    pub fn render_with(
        &self,
        kind: LetterKind,
        language: Language,
        special: Option<&str>,
        values: &Values,
    ) -> Result<(Letter, String), String> {
        if !self.is_own(kind, language)
            && let Some((name, text)) = special.and_then(|n| special_source(n, kind, language).map(|t| (special_name(n), t)))
        {
            return Ok((render_text(text, language, values)?, format!("{} special:{name}", template_id(kind, language))));
        }
        Ok((self.render(kind, language, values)?, self.id(kind, language)))
    }

    /// Makes the person's own copy of a letter, starting from the built-in
    /// text, unless they already have one. Returns the file to edit.
    pub fn start_own(&self, kind: LetterKind, language: Language) -> Result<PathBuf, String> {
        let path = self.path(kind, language).ok_or_else(|| "no folder for your own templates is set".to_string())?;
        if path.is_file() {
            return Ok(path);
        }
        if let Some(dir) = path.parent() {
            std::fs::create_dir_all(dir).map_err(|e| format!("{}: {e}", dir.display()))?;
        }
        let (subject, body) = split(source(kind, language))?;
        let placeholders: Vec<String> = kind.placeholders().iter().map(|p| format!("{{{{{p}}}}}")).collect();
        let text = format!(
            "# Your own text for the {} ({}). Edit it as you like.\n# Lines starting with # here at the top are notes; they are not sent.\n# The first line after the notes must start with \"Subject: \".\n# Placeholders the tool fills in: {}\n# Check it with: setaright template check\nSubject: {subject}\n\n{body}\n",
            kind.describe(),
            language.as_str(),
            placeholders.join(" ")
        );
        std::fs::write(&path, text).map_err(|e| format!("{}: {e}", path.display()))?;
        Ok(path)
    }

    /// The subject and text of the letter text in use, without the notes at
    /// the top of an own file.
    pub fn parts(&self, kind: LetterKind, language: Language) -> Result<(String, String), String> {
        let text = self.text(kind, language)?;
        let (subject, body) = split(&text)?;
        Ok((subject.to_string(), body.to_string()))
    }

    /// Saves the person's own text for a letter (the app's editor), checked
    /// as `check` does. Returns its notes. New drafts of this kind use it;
    /// drafts made before keep their text.
    pub fn save_own(&self, kind: LetterKind, language: Language, subject: &str, body: &str) -> Result<Vec<String>, String> {
        let path = self.path(kind, language).ok_or_else(|| "no folder for your own templates is set".to_string())?;
        let text = format!("Subject: {}\n\n{}\n", one_line(subject), body.trim());
        let notes = check(kind, &text)?;
        if let Some(dir) = path.parent() {
            std::fs::create_dir_all(dir).map_err(|e| format!("{}: {e}", dir.display()))?;
        }
        std::fs::write(&path, text).map_err(|e| format!("{}: {e}", path.display()))?;
        Ok(notes)
    }

    /// Removes the person's own version; the built-in text is used again.
    /// Returns false if there was none.
    pub fn reset(&self, kind: LetterKind, language: Language) -> Result<bool, String> {
        match self.path(kind, language).filter(|p| p.is_file()) {
            Some(path) => std::fs::remove_file(&path).map(|_| true).map_err(|e| format!("{}: {e}", path.display())),
            None => Ok(false),
        }
    }
}

/// The only things that differ from letter to letter.
#[derive(Debug, Clone, PartialEq, Eq)]
pub struct Values {
    pub name: String,
    /// Postal address; may have several lines.
    pub address: String,
    pub company: String,
    pub today: NaiveDate,
    /// Day the original request was sent (reminder, ID reply).
    pub request_date: Option<NaiveDate>,
    /// Due date computed by the deadline function (reminder).
    pub due_date: Option<NaiveDate>,
    /// The GDPR article of the original request: 15 (access) or 17
    /// (erasure). Used by the reminders that name it.
    pub request_article: Option<u8>,
    /// Further details the person picked for this letter, as (kind, value)
    /// with kind one of `name`, `email`, `address`, `phone`, `birthdate`.
    /// Each becomes one labelled line where the text says `{{details}}`.
    pub details: Vec<(String, String)>,
}

/// The label in front of one detail line, in the letter's language.
pub fn detail_label(kind: &str, language: Language) -> Option<&'static str> {
    // name, e-mail, address, phone, date of birth. The letter always carries
    // the current name and address; a picked name or address is another
    // one, so it is labelled as former (maintainer's word, 14 Dec 2026).
    let labels: [&str; 5] = match language {
        Language::German => ["Früherer Name", "E-Mail", "Frühere Anschrift", "Telefon", "Geburtsdatum"],
        Language::English => ["Former name", "E-mail", "Former address", "Phone", "Date of birth"],
        Language::Czech => ["Dřívější jméno", "E-mail", "Dřívější adresa", "Telefon", "Datum narození"],
        Language::Greek => ["Προηγούμενο όνομα", "E-mail", "Προηγούμενη διεύθυνση", "Τηλέφωνο", "Ημερομηνία γέννησης"],
        Language::Spanish => ["Nombre anterior", "Correo electrónico", "Dirección anterior", "Teléfono", "Fecha de nacimiento"],
        Language::French => ["Ancien nom", "E-mail", "Ancienne adresse", "Téléphone", "Date de naissance"],
        Language::Croatian => ["Prijašnje ime", "E-pošta", "Prijašnja adresa", "Telefon", "Datum rođenja"],
        Language::Italian => ["Nome precedente", "E-mail", "Indirizzo precedente", "Telefono", "Data di nascita"],
        Language::Dutch => ["Vorige naam", "E-mail", "Vorig adres", "Telefoon", "Geboortedatum"],
        Language::Portuguese => ["Nome anterior", "E-mail", "Morada anterior", "Telefone", "Data de nascimento"],
        Language::Romanian => ["Nume anterior", "E-mail", "Adresă anterioară", "Telefon", "Data nașterii"],
        Language::Swedish => ["Tidigare namn", "E-post", "Tidigare adress", "Telefon", "Födelsedatum"],
    };
    let index = ["name", "email", "address", "phone", "birthdate"].iter().position(|k| *k == kind)?;
    Some(labels[index])
}

/// The detail lines as they appear in the letter: "E-Mail: a@b.example",
/// an address of several lines on one line, separated by commas.
fn detail_lines(details: &[(String, String)], language: Language) -> Result<Vec<String>, String> {
    details
        .iter()
        .map(|(kind, value)| {
            let label = detail_label(kind, language).ok_or_else(|| format!("`{kind}` is not a kind of detail"))?;
            let value = value.lines().map(one_line).filter(|line| !line.is_empty()).collect::<Vec<_>>().join(", ");
            if value.is_empty() {
                return Err(format!("the {label} is empty"));
            }
            if value.contains("{{") {
                return Err(format!("the {label} must not contain `{{{{`"));
            }
            Ok(format!("{label}: {value}"))
        })
        .collect()
}

#[derive(Debug, Clone, PartialEq, Eq)]
pub struct Letter {
    pub subject: String,
    pub body: String,
}

/// Month names as they stand in a date (genitive where the language
/// puts it there: Czech, Greek, Croatian).
fn months(language: Language) -> [&'static str; 12] {
    match language {
        Language::German => {
            ["Januar", "Februar", "März", "April", "Mai", "Juni", "Juli", "August", "September", "Oktober", "November", "Dezember"]
        }
        Language::English => {
            ["January", "February", "March", "April", "May", "June", "July", "August", "September", "October", "November", "December"]
        }
        Language::Czech => {
            ["ledna", "února", "března", "dubna", "května", "června", "července", "srpna", "září", "října", "listopadu", "prosince"]
        }
        Language::Greek => [
            "Ιανουαρίου",
            "Φεβρουαρίου",
            "Μαρτίου",
            "Απριλίου",
            "Μαΐου",
            "Ιουνίου",
            "Ιουλίου",
            "Αυγούστου",
            "Σεπτεμβρίου",
            "Οκτωβρίου",
            "Νοεμβρίου",
            "Δεκεμβρίου",
        ],
        Language::Spanish => {
            ["enero", "febrero", "marzo", "abril", "mayo", "junio", "julio", "agosto", "septiembre", "octubre", "noviembre", "diciembre"]
        }
        Language::French => {
            ["janvier", "février", "mars", "avril", "mai", "juin", "juillet", "août", "septembre", "octobre", "novembre", "décembre"]
        }
        Language::Croatian => [
            "siječnja",
            "veljače",
            "ožujka",
            "travnja",
            "svibnja",
            "lipnja",
            "srpnja",
            "kolovoza",
            "rujna",
            "listopada",
            "studenoga",
            "prosinca",
        ],
        Language::Italian => [
            "gennaio",
            "febbraio",
            "marzo",
            "aprile",
            "maggio",
            "giugno",
            "luglio",
            "agosto",
            "settembre",
            "ottobre",
            "novembre",
            "dicembre",
        ],
        Language::Dutch => {
            ["januari", "februari", "maart", "april", "mei", "juni", "juli", "augustus", "september", "oktober", "november", "december"]
        }
        Language::Portuguese => {
            ["janeiro", "fevereiro", "março", "abril", "maio", "junho", "julho", "agosto", "setembro", "outubro", "novembro", "dezembro"]
        }
        Language::Romanian => [
            "ianuarie",
            "februarie",
            "martie",
            "aprilie",
            "mai",
            "iunie",
            "iulie",
            "august",
            "septembrie",
            "octombrie",
            "noiembrie",
            "decembrie",
        ],
        Language::Swedish => {
            ["januari", "februari", "mars", "april", "maj", "juni", "juli", "augusti", "september", "oktober", "november", "december"]
        }
    }
}

/// A date written out as the language does: "2. November 2026",
/// "2 November 2026", "1er novembre 2026", "2 de noviembre de 2026", …
pub fn written_date(date: NaiveDate, language: Language) -> String {
    use chrono::Datelike;
    let (day, month, year) = (date.day(), months(language)[date.month0() as usize], date.year());
    match language {
        Language::German | Language::Czech => format!("{day}. {month} {year}"),
        Language::Croatian => format!("{day}. {month} {year}."),
        Language::Spanish | Language::Portuguese => format!("{day} de {month} de {year}"),
        Language::French if day == 1 => format!("1er {month} {year}"),
        Language::English
        | Language::Greek
        | Language::French
        | Language::Italian
        | Language::Dutch
        | Language::Romanian
        | Language::Swedish => {
            format!("{day} {month} {year}")
        }
    }
}

/// One line of text: line breaks and surrounding space removed.
fn one_line(value: &str) -> String {
    value.split_whitespace().collect::<Vec<_>>().join(" ")
}

/// Splits a template text into subject and body, dropping `#` note lines
/// and empty lines at the top.
fn split(text: &str) -> Result<(&str, &str), String> {
    let mut rest = text.trim_start_matches('\u{feff}');
    loop {
        let line_end = rest.find('\n').map(|i| i + 1).unwrap_or(rest.len());
        let line = rest[..line_end].trim();
        if !rest.is_empty() && (line.starts_with('#') || line.is_empty()) {
            rest = &rest[line_end..];
        } else {
            break;
        }
    }
    let (first, body) = rest.split_once('\n').unwrap_or((rest, ""));
    let subject = first
        .trim_end()
        .strip_prefix("Subject:")
        .ok_or_else(|| "the first line after the notes must start with `Subject: `".to_string())?;
    Ok((subject.trim(), body.trim()))
}

/// Subject and body of a finished letter text, as a person edits it in a
/// file: optional `#` notes at the top, a `Subject: ` line, the letter.
/// A finished letter has no placeholders left.
pub fn read_letter(text: &str) -> Result<Letter, String> {
    if text.chars().count() > MAX_TEMPLATE_CHARS {
        return Err(format!("the letter is longer than {MAX_TEMPLATE_CHARS} characters"));
    }
    let (subject, body) = split(text)?;
    let subject = one_line(subject);
    if subject.is_empty() {
        return Err("the subject line is empty".to_string());
    }
    if body.is_empty() {
        return Err("the letter has no text below the subject line".to_string());
    }
    if subject.contains("{{") || body.contains("{{") {
        return Err(
            "the letter still contains `{{`; placeholders are only filled when a draft is made, so write the words out here".to_string()
        );
    }
    Ok(Letter { subject, body: body.to_string() })
}

/// Subject and body of a built-in template.
#[cfg(test)]
fn parts(kind: LetterKind, language: Language) -> (&'static str, &'static str) {
    split(source(kind, language)).expect("built-in templates are well formed")
}

/// Fills the placeholders of a built-in template.
#[cfg(test)]
pub fn render(kind: LetterKind, language: Language, values: &Values) -> Result<Letter, String> {
    render_text(source(kind, language), language, values)
}

/// Fills the placeholders of a template text. Fails if a value the text
/// needs is missing or empty, or if a placeholder is left over.
fn render_text(text: &str, language: Language, values: &Values) -> Result<Letter, String> {
    let name = one_line(&values.name);
    let company = one_line(&values.company);
    let address = values.address.lines().map(one_line).filter(|line| !line.is_empty()).collect::<Vec<_>>().join("\n");
    for (label, value) in [("name", &name), ("address", &address), ("company", &company)] {
        if value.is_empty() {
            return Err(format!("the letter needs your {label}"));
        }
        if value.contains("{{") {
            return Err(format!("the {label} must not contain `{{{{`"));
        }
    }
    let date = |value: Option<NaiveDate>, label: &str| {
        value.map(|d| written_date(d, language)).ok_or_else(|| format!("this letter needs the {label}"))
    };
    let details = detail_lines(&values.details, language)?;
    if !details.is_empty() && !text.contains("{{details}}") {
        return Err("this letter text has no place for further details: put {{details}} on a line of its own where they belong".to_string());
    }
    let (subject, body) = split(text)?;
    let fill = |text: &str| -> Result<String, String> {
        // With nothing picked, a line holding only `{{details}}` goes away,
        // so the letter reads exactly as it did before details existed.
        let text = if details.is_empty() {
            text.lines().filter(|line| line.trim() != "{{details}}").collect::<Vec<_>>().join("\n").replace("{{details}}", "")
        } else {
            text.replace("{{details}}", &details.join("\n"))
        };
        let mut out = text
            .replace("{{name}}", &name)
            .replace("{{address}}", &address)
            .replace("{{company}}", &company)
            .replace("{{today}}", &written_date(values.today, language));
        if out.contains("{{request_date}}") {
            out = out.replace("{{request_date}}", &date(values.request_date, "date of the request")?);
        }
        if out.contains("{{due_date}}") {
            out = out.replace("{{due_date}}", &date(values.due_date, "due date")?);
        }
        if out.contains("{{request_article}}") {
            let article = values.request_article.ok_or_else(|| "this letter needs the article of the request".to_string())?;
            out = out.replace("{{request_article}}", &article.to_string());
        }
        Ok(out)
    };
    let letter = Letter { subject: one_line(&fill(subject)?), body: fill(body)? };
    // Values cannot contain `{{`, so anything left is an unfilled placeholder.
    if letter.subject.contains("{{") || letter.body.contains("{{") {
        return Err("a placeholder was left unfilled".to_string());
    }
    Ok(letter)
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn own_texts_are_saved_checked_and_reset() {
        let dir = std::env::temp_dir().join(format!("setaright-own-texts-{}", std::process::id()));
        let _ = std::fs::remove_dir_all(&dir);
        let t = Templates::with_folder(&dir);
        assert!(!t.is_own(LetterKind::Access, Language::German));
        let (subject, body) = t.parts(LetterKind::Access, Language::German).unwrap();
        assert!(subject.contains("Auskunft") && body.contains("{{name}}"));
        assert!(
            t.save_own(LetterKind::Access, Language::German, "Hi", "Hallo {{iban}}")
                .unwrap_err()
                .contains("not a placeholder this letter can fill")
        );
        assert!(t.save_own(LetterKind::Access, Language::German, " ", "Text").is_err());
        assert!(!t.is_own(LetterKind::Access, Language::German), "nothing kept after a refusal");
        let notes = t.save_own(LetterKind::Access, Language::German, "Meine Anfrage", "Hallo {{company}},\n\nbitte Auskunft.").unwrap();
        assert_eq!(notes.len(), 2, "no name, no details: {notes:?}");
        assert!(t.is_own(LetterKind::Access, Language::German));
        assert_eq!(t.parts(LetterKind::Access, Language::German).unwrap().0, "Meine Anfrage");
        assert!(t.reset(LetterKind::Access, Language::German).unwrap());
        assert!(!t.is_own(LetterKind::Access, Language::German));
        let _ = std::fs::remove_dir_all(dir);
    }

    fn values() -> Values {
        Values {
            name: "Erika Mustermann".into(),
            address: "Musterweg 1\n00000 Musterstadt".into(),
            company: "Nordlicht Versand GmbH".into(),
            today: NaiveDate::from_ymd_opt(2026, 11, 13).unwrap(),
            request_date: NaiveDate::from_ymd_opt(2026, 10, 1),
            due_date: NaiveDate::from_ymd_opt(2026, 11, 2),
            // Not a real article: a value the tests can find again.
            request_article: Some(99),
            details: vec![],
        }
    }

    fn with_details() -> Values {
        let mut v = values();
        v.details = vec![("email".into(), "erika1987@mail.example".into()), ("address".into(), "Hauptstraße 5\n1010 Wien".into())];
        v
    }

    #[test]
    fn every_template_renders_in_both_languages_without_leftovers() {
        for kind in LetterKind::ALL {
            for language in Language::ALL {
                let letter = render(kind, language, &values()).unwrap();
                assert!(!letter.subject.is_empty());
                assert!(!letter.subject.contains("{{") && !letter.body.contains("{{"), "{kind:?} {language:?}");
                assert!(!letter.body.starts_with('#') && !letter.body.contains("Prototype wording"));
                assert!(letter.body.contains("Erika Mustermann"));
                // Datenanfragen.de's reminders do not repeat the postal address.
                if parts(kind, language).1.contains("{{address}}") {
                    assert!(letter.body.contains("Musterweg 1\n00000 Musterstadt"), "{kind:?} {language:?}");
                }
                assert!(letter.body.contains("Nordlicht Versand GmbH"));
            }
        }
    }

    /// The legal content is the template's: taking the filled-in values out
    /// of a rendered letter gives the template back, word for word.
    #[test]
    fn rendering_changes_nothing_but_the_placeholders() {
        for kind in LetterKind::ALL {
            for language in Language::ALL {
                let v = values();
                let letter = render(kind, language, &v).unwrap();
                let (_, template_body) = parts(kind, language);
                let restored = letter
                    .body
                    .replace("Musterweg 1\n00000 Musterstadt", "{{address}}")
                    .replace(&v.name, "{{name}}")
                    .replace(&v.company, "{{company}}")
                    .replace(&written_date(v.today, language), "{{today}}")
                    .replace(&written_date(v.request_date.unwrap(), language), "{{request_date}}")
                    .replace(&written_date(v.due_date.unwrap(), language), "{{due_date}}")
                    .replace("99", "{{request_article}}");
                let without_details_line = template_body.lines().filter(|line| line.trim() != "{{details}}").collect::<Vec<_>>().join("\n");
                assert_eq!(restored, without_details_line, "{kind:?} {language:?}");

                // With details picked, they fill exactly the `{{details}}` line.
                if kind.placeholders().contains(&"details") {
                    let letter = render(kind, language, &with_details()).unwrap();
                    let lines = detail_lines(&with_details().details, language).unwrap().join("\n");
                    assert!(lines.contains("erika1987@mail.example") && lines.lines().count() == 2);
                    let restored = letter
                        .body
                        .replace(&lines, "{{details}}")
                        .replace("Musterweg 1\n00000 Musterstadt", "{{address}}")
                        .replace(&v.name, "{{name}}")
                        .replace(&v.company, "{{company}}")
                        .replace(&written_date(v.today, language), "{{today}}");
                    assert_eq!(restored, template_body, "{kind:?} {language:?} with details");
                }
            }
        }
    }

    #[test]
    fn details_need_a_place_and_clean_values() {
        let text = "Subject: Hi\n\n{{name}}\n{{address}}";
        assert!(render_text(text, Language::English, &values()).is_ok());
        let error = render_text(text, Language::English, &with_details()).unwrap_err();
        assert!(error.contains("{{details}}"), "{error}");
        let mut v = with_details();
        v.details.push(("shoe size".into(), "42".into()));
        assert!(render(LetterKind::Access, Language::English, &v).is_err());
        let mut v = with_details();
        v.details.push(("email".into(), "a{{name}}@b.example".into()));
        assert!(render(LetterKind::Access, Language::English, &v).is_err());
        // Own texts written before details existed get a note, not an error.
        let notes = check(LetterKind::Access, "Subject: Hi\n\n{{name}}").unwrap();
        assert!(notes.iter().any(|n| n.contains("{{details}}")));
    }

    #[test]
    fn the_four_letters_name_their_articles() {
        let de = |kind| render(kind, Language::German, &values()).unwrap();
        assert!(de(LetterKind::Access).subject.contains("Art. 15"));
        assert!(de(LetterKind::Erasure).subject.contains("Art. 17"));
        assert!(de(LetterKind::Reminder).body.contains("Art. 12 Abs. 3"));
        assert!(de(LetterKind::Reminder).body.contains("2. November 2026"));
        assert!(de(LetterKind::IdReply).body.contains("Art. 12 Abs. 6"));
        let en = render(LetterKind::Reminder, Language::English, &values()).unwrap();
        assert_eq!(en.subject, "Reminder: my request of 1 October 2026");
    }

    #[test]
    fn the_answer_to_a_question_back_has_a_marked_gap_in_every_language() {
        for language in Language::ALL {
            let letter = render(LetterKind::ClarificationReply, language, &values()).unwrap();
            assert!(letter.body.contains("[[") && letter.body.contains("]]"), "{language:?}");
            assert!(letter.body.contains("Erika Mustermann"), "{language:?}");
            assert!(letter.body.contains("2026"), "{language:?}: the request date is in the letter");
        }
        assert_eq!(LetterKind::parse("clarification-reply"), Some(LetterKind::ClarificationReply));
    }

    #[test]
    fn missing_values_are_an_error_not_a_gap() {
        let mut v = values();
        v.due_date = None;
        assert!(render(LetterKind::Reminder, Language::German, &v).is_err());
        assert!(render(LetterKind::Access, Language::German, &v).is_ok());
        v.name = "  ".into();
        assert!(render(LetterKind::Access, Language::German, &v).is_err());
        let mut v = values();
        v.company = "Evil {{name}} Ltd".into();
        assert!(render(LetterKind::Access, Language::English, &v).is_err());
    }

    fn own_folder(name: &str) -> PathBuf {
        let dir = std::env::temp_dir().join(format!("setaright-templates-{}-{name}", std::process::id()));
        let _ = std::fs::remove_dir_all(&dir);
        dir
    }

    #[test]
    fn text_names_are_read_back_as_stored() {
        assert_eq!(
            text_name(&template_id(LetterKind::Access, Language::German)),
            Some(TextName { own: false, kind: LetterKind::Access, language: Language::German, edited: false, special: None })
        );
        assert_eq!(
            text_name("your own text for id_reply.en, edited by you"),
            Some(TextName { own: true, kind: LetterKind::IdReply, language: Language::English, edited: true, special: None })
        );
        assert_eq!(text_name("edited"), None);
    }

    #[test]
    fn built_in_templates_pass_their_own_check() {
        for kind in LetterKind::ALL {
            for language in Language::ALL {
                assert_eq!(check(kind, source(kind, language)), Ok(vec![]), "{kind:?} {language:?}");
            }
        }
        assert_eq!(LetterKind::parse("id-reply"), Some(LetterKind::IdReply));
    }

    #[test]
    fn your_own_text_replaces_the_built_in_one_and_can_be_taken_back() {
        let dir = own_folder("own");
        let templates = Templates::with_folder(&dir);
        assert!(!templates.is_own(LetterKind::Access, Language::English));
        assert_eq!(templates.id(LetterKind::Access, Language::English), "built-in access.en v1");
        let built_in = templates.render(LetterKind::Access, Language::English, &values()).unwrap();
        assert_eq!(built_in, render(LetterKind::Access, Language::English, &values()).unwrap());

        // Starting your own copy gives the built-in text to edit.
        let path = templates.start_own(LetterKind::Access, Language::English).unwrap();
        assert!(templates.is_own(LetterKind::Access, Language::English));
        let copy = templates.render(LetterKind::Access, Language::English, &values()).unwrap();
        assert_eq!(copy, built_in, "an unedited copy says the same as the built-in text");
        assert!(std::fs::read_to_string(&path).unwrap().starts_with("# Your own text"));

        // Edited: the letter is what the person wrote, placeholders filled.
        std::fs::write(
            &path,
            "# my notes\n\nSubject: Please send me my data\n\nHello {{company}},\n\nplease send me a copy of my data.\n\n{{name}}\n{{address}}\n",
        )
        .unwrap();
        let own = templates.render(LetterKind::Access, Language::English, &values()).unwrap();
        assert_eq!(own.subject, "Please send me my data");
        assert_eq!(
            own.body,
            "Hello Nordlicht Versand GmbH,\n\nplease send me a copy of my data.\n\nErika Mustermann\nMusterweg 1\n00000 Musterstadt"
        );
        assert_eq!(templates.id(LetterKind::Access, Language::English), "your own text for access.en");
        // Other letters are untouched.
        assert!(!templates.is_own(LetterKind::Access, Language::German));
        assert_eq!(start_again(&templates), path);

        // Taking it back restores the built-in text.
        assert!(templates.reset(LetterKind::Access, Language::English).unwrap());
        assert!(!templates.reset(LetterKind::Access, Language::English).unwrap());
        assert_eq!(templates.render(LetterKind::Access, Language::English, &values()).unwrap(), built_in);
        let _ = std::fs::remove_dir_all(&dir);
    }

    fn start_again(templates: &Templates) -> PathBuf {
        // A second call must not overwrite what the person wrote.
        let before = std::fs::read_to_string(templates.path(LetterKind::Access, Language::English).unwrap()).unwrap();
        let path = templates.start_own(LetterKind::Access, Language::English).unwrap();
        assert_eq!(std::fs::read_to_string(&path).unwrap(), before);
        path
    }

    #[test]
    fn a_broken_own_text_is_refused_with_a_reason() {
        let cases = [
            ("no subject line\n\nHello", "Subject: "),
            ("Subject: \n\nHello {{name}}", "subject line is empty"),
            ("Subject: Hi\n\n", "no text below"),
            ("Subject: Hi\n\nHello {{customer_number}}", "{{customer_number}}"),
            ("Subject: Hi\n\nDue {{due_date}}", "{{due_date}}"),
            ("Subject: Hi\n\nHello {{name", "no closing"),
        ];
        for (text, expected) in cases {
            let error = check(LetterKind::Access, text).unwrap_err();
            assert!(error.contains(expected), "{text:?} gave {error}");
        }
        // The same placeholder is fine where the tool can fill it.
        assert!(check(LetterKind::Reminder, "Subject: Hi\n\n{{name}} {{request_date}} {{due_date}}").is_ok());
        // Notes, not errors.
        let notes = check(LetterKind::Reminder, "Subject: Hi\n\nPlease answer.").unwrap();
        assert_eq!(notes.len(), 2);

        let dir = own_folder("broken");
        let templates = Templates::with_folder(&dir);
        let path = templates.start_own(LetterKind::Erasure, Language::German).unwrap();
        std::fs::write(&path, "Subject: Hi\n\nHallo {{kundennummer}}").unwrap();
        let error = templates.render(LetterKind::Erasure, Language::German, &values()).unwrap_err();
        assert!(error.contains("{{kundennummer}}") && error.contains("template reset erasure de"), "{error}");
        let _ = std::fs::remove_dir_all(&dir);
    }

    #[test]
    fn values_are_flattened_to_what_they_are() {
        let mut v = values();
        v.company = "Shop\nSubject: something else\n\nLtd".into();
        let letter = render(LetterKind::Access, Language::English, &v).unwrap();
        assert!(letter.body.contains("To: Shop Subject: something else Ltd"));
        assert!(!letter.subject.contains("something else"));
    }
}
