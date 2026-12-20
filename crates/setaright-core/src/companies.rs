// SPDX-License-Identifier: GPL-3.0-or-later
//! A local directory of companies and their data protection contacts, in
//! the record format of the Datenanfragen.de company database (CC0,
//! https://github.com/datenanfragen/data).
//!
//! The tool never downloads anything. Records are JSON files that the
//! person (or a build step) has placed on this machine; `import` copies
//! the usable ones into the data folder and notes where they came from.
//! Looking a company up therefore tells no server which companies a person
//! is interested in.
//!
//! What a record says is passed on as information next to the draft: which
//! address it gives, what it says about identification, which channel it
//! suggests. The tool does not weigh any of that.

use serde::{Deserialize, Serialize};
use std::path::{Path, PathBuf};
use std::sync::atomic::{AtomicU64, Ordering};
use std::sync::{Arc, Mutex};

// ----- one loaded copy, kept while nothing changes -----

/// Counts changes made by this program; every write below bumps it.
static GENERATION: AtomicU64 = AtomicU64::new(0);

/// The loaded directories (one per folder) and what each was loaded from.
static SHARED: Mutex<Vec<(PathBuf, String, Arc<Directory>)>> = Mutex::new(Vec::new());

/// Marks the directory as changed, so the next [`Directory::shared`] reads it again.
pub fn changed() {
    GENERATION.fetch_add(1, Ordering::SeqCst);
}

/// What would show a change made by another program (the command line):
/// the folders' and the bookkeeping files' times and sizes.
fn fingerprint(dir: &Path) -> String {
    let stamp =
        |path: &Path| std::fs::metadata(path).map(|m| format!("{:?}/{}", m.modified().ok(), m.len())).unwrap_or_else(|_| "-".to_string());
    let extra = crate::extra::extra_dir(dir);
    let mut parts = vec![
        dir.display().to_string(),
        GENERATION.load(Ordering::SeqCst).to_string(),
        stamp(dir),
        stamp(&own_dir(dir)),
        stamp(&extra),
        stamp(&dir.join(STATE_FILE)),
        stamp(&dir.join(SOURCE_FILE)),
        stamp(&dir.join(OBSOLETE_FILE)),
    ];
    if let Ok(entries) = std::fs::read_dir(&extra) {
        let mut files: Vec<PathBuf> = entries.flatten().map(|e| e.path()).collect();
        files.sort();
        parts.extend(files.iter().map(|f| stamp(f)));
    }
    parts.join("|")
}

/// One identification element a record lists.
#[derive(Debug, Clone, PartialEq, Eq, Deserialize, Serialize)]
pub struct RequiredElement {
    pub desc: String,
    #[serde(default)]
    pub optional: bool,
}

/// The parts of a company record this tool uses. Other fields are ignored.
#[derive(Debug, Clone, PartialEq, Eq, Deserialize, Serialize)]
#[serde(rename_all = "kebab-case")]
pub struct Company {
    pub slug: String,
    pub name: String,
    #[serde(default)]
    pub runs: Vec<String>,
    #[serde(default)]
    pub address: String,
    #[serde(default)]
    pub email: Option<String>,
    #[serde(default)]
    pub webform: Option<String>,
    #[serde(default)]
    pub web: Option<String>,
    #[serde(default)]
    pub relevant_countries: Vec<String>,
    #[serde(default)]
    pub required_elements: Vec<RequiredElement>,
    #[serde(default)]
    pub needs_id_document: bool,
    #[serde(default)]
    pub request_language: Option<String>,
    #[serde(default)]
    pub suggested_transport_medium: Option<String>,
    #[serde(default)]
    pub quality: Option<String>,
    /// Free-text remarks the database's editors left on the record.
    #[serde(default)]
    pub comments: Vec<String>,
    /// Names of special request texts in the Datenanfragen.de project, for
    /// bodies its general texts do not fit (churches, some authorities).
    #[serde(default)]
    pub custom_access_template: Option<String>,
    #[serde(default)]
    pub custom_erasure_template: Option<String>,
    /// For records from an extra list (`crate::extra`): the list, its
    /// licence and date, as shown to the person. Not checked by Setaright.
    #[serde(default, skip_serializing_if = "Option::is_none")]
    pub source: Option<String>,
    /// True if the record comes from the person's own corrections or
    /// additions, not from the imported directory.
    #[serde(skip)]
    pub own: bool,
}

fn valid_slug(slug: &str) -> bool {
    !slug.is_empty() && slug.chars().all(|c| c.is_ascii_lowercase() || c.is_ascii_digit() || c == '-')
}

/// One plain address: a single `@`, something on both sides, and none of
/// the characters that could turn it into a list or a display name.
fn valid_email(address: &str) -> bool {
    address.matches('@').count() == 1
        && !address.starts_with('@')
        && !address.ends_with('@')
        && !address.chars().any(|c| c.is_whitespace() || c.is_control() || ",;:<>()[]\"\\".contains(c))
}

/// Text from a record as it may be shown or put into a letter: control
/// characters become spaces. Line breaks stay only where `keep_lines` says so.
fn clean(text: &str, keep_lines: bool) -> String {
    text.chars().map(|c| if c.is_control() && !(keep_lines && c == '\n') { ' ' } else { c }).collect::<String>().trim().to_string()
}

fn clean_option(text: Option<String>) -> Option<String> {
    text.map(|t| clean(&t, false)).filter(|t| !t.is_empty())
}

/// Parses one record file and checks what this tool relies on.
fn read_record(path: &Path) -> Result<Company, String> {
    let text = std::fs::read_to_string(path).map_err(|e| e.to_string())?;
    let company: Company = serde_json::from_str(&text).map_err(|e| format!("not a company record: {e}"))?;
    checked(company, path.file_stem().and_then(|s| s.to_str()))
}

/// Cleans a record's text and checks what this tool relies on. With
/// `file_stem`, the record's slug must match its file name.
fn checked(mut company: Company, file_stem: Option<&str>) -> Result<Company, String> {
    // Records come from outside; nothing in them may reach the screen or a
    // letter as a control character.
    company.name = clean(&company.name, false);
    company.address = clean(&company.address, true);
    company.email = company.email.take().map(|e| e.trim().to_string()).filter(|e| !e.is_empty());
    company.webform = clean_option(company.webform.take());
    company.web = clean_option(company.web.take());
    company.request_language = clean_option(company.request_language.take());
    company.suggested_transport_medium = clean_option(company.suggested_transport_medium.take());
    company.quality = clean_option(company.quality.take());
    company.custom_access_template = clean_option(company.custom_access_template.take());
    company.custom_erasure_template = clean_option(company.custom_erasure_template.take());
    company.source = clean_option(company.source.take());
    for country in &mut company.relevant_countries {
        *country = clean(country, false);
    }
    for comment in &mut company.comments {
        *comment = clean(comment, false);
    }
    company.comments.retain(|c| !c.is_empty());
    for run in &mut company.runs {
        *run = clean(run, false);
    }
    for element in &mut company.required_elements {
        element.desc = clean(&element.desc, false);
    }
    if !valid_slug(&company.slug) {
        return Err(format!("the slug `{}` is not lower-case letters, digits and hyphens", company.slug));
    }
    if file_stem.is_some_and(|stem| stem != company.slug) {
        return Err(format!("the file name does not match the slug `{}`", company.slug));
    }
    if company.name.is_empty() {
        return Err("the record has no name".to_string());
    }
    if company.email.as_deref().is_some_and(|e| !valid_email(e)) {
        return Err("the record's e-mail address is not an address".to_string());
    }
    Ok(company)
}

/// Cleans and checks a record that did not come from a file (an extra list).
pub fn check_record(company: Company) -> Result<Company, String> {
    checked(company, None)
}

/// Record files in a folder: `*.json`, and with `also_bare` files without
/// any ending (the published database has had a record saved that way).
fn record_files(dir: &Path, also_bare: bool) -> Result<Vec<PathBuf>, String> {
    let mut files: Vec<PathBuf> = std::fs::read_dir(dir)
        .map_err(|e| format!("{}: {e}", dir.display()))?
        .flatten()
        .map(|entry| entry.path())
        .filter(|path| path.is_file())
        .filter(|path| match path.extension() {
            Some(ending) => ending == "json",
            None => also_bare && !path.file_name().is_some_and(|n| n.to_string_lossy().starts_with('.')),
        })
        .collect();
    files.sort();
    Ok(files)
}

#[derive(Debug, Default, PartialEq, Eq)]
pub struct ImportReport {
    pub imported: usize,
    /// File name and reason for each record that was left out.
    pub skipped: Vec<(String, String)>,
}

/// Name of the note that says where the records came from.
const SOURCE_FILE: &str = "SOURCE.txt";

/// Copies the usable records from `from` into `to`. `from` is a folder of
/// record files, or a folder that contains a `companies` folder (the
/// unpacked database). Records already in `to` with the same slug are
/// replaced. `source` is a line saying where the records came from.
pub fn import(from: &Path, to: &Path, source: &str) -> Result<ImportReport, String> {
    let nested = from.join("companies");
    let from = if nested.is_dir() { nested.as_path() } else { from };
    let files = record_files(from, true)?;
    if files.is_empty() {
        return Err(format!("no .json records found in {}", from.display()));
    }
    std::fs::create_dir_all(to).map_err(|e| format!("{}: {e}", to.display()))?;
    let mut report = ImportReport::default();
    for file in files {
        let name = file.file_name().unwrap_or_default().to_string_lossy().to_string();
        match read_record(&file) {
            Ok(company) => {
                let target = to.join(format!("{}.json", company.slug));
                std::fs::copy(&file, &target).map_err(|e| format!("{}: {e}", target.display()))?;
                report.imported += 1;
            }
            Err(reason) => report.skipped.push((name, reason)),
        }
    }
    let note = to.join(SOURCE_FILE);
    std::fs::write(&note, format!("{}\n", source.trim())).map_err(|e| format!("{}: {e}", note.display()))?;
    changed();
    Ok(report)
}

/// A record the directory removed, with the reason and, if any, the
/// record that replaces it (e.g. the company that bought it).
#[derive(Debug, Clone, PartialEq, Eq, Deserialize, Serialize)]
#[serde(rename_all = "kebab-case")]
pub struct Obsolete {
    pub slug: String,
    pub name: String,
    #[serde(default)]
    pub reason: Option<String>,
    #[serde(default)]
    pub redirect_to: Option<String>,
}

/// The person's own corrections and additions, next to the imported
/// directory. They are never touched by an update.
pub fn own_dir(directory: &Path) -> PathBuf {
    directory.with_file_name("companies-own")
}

const OBSOLETE_FILE: &str = ".obsolete-records";

/// The companies on this machine: the imported directory with the
/// person's own records laid over it.
#[derive(Debug, Default)]
pub struct Directory {
    companies: Vec<Company>,
    /// Where the records came from, as noted at import time.
    pub source: String,
    redirects: Vec<Obsolete>,
}

impl Directory {
    /// Loads the imported records. An absent folder is an empty directory.
    pub fn load(dir: &Path) -> Result<Directory, String> {
        let mut directory = Directory::load_base(dir)?;
        directory.add_extra(crate::extra::load_all(dir));
        let own = own_dir(dir);
        if own.is_dir() {
            for file in record_files(&own, false)? {
                if let Ok(mut company) = read_record(&file) {
                    company.own = true;
                    directory.companies.retain(|c| c.slug != company.slug);
                    directory.companies.push(company);
                }
            }
        }
        Ok(directory)
    }

    /// Like [`Directory::load`], but read only once while nothing changes:
    /// a search over tens of thousands of records then does not read every
    /// file again. Changes by this program and by another (the command
    /// line) are both noticed.
    pub fn shared(dir: &Path) -> Result<Arc<Directory>, String> {
        let key = fingerprint(dir);
        if let Ok(guard) = SHARED.lock()
            && let Some((_, _, directory)) = guard.iter().find(|(path, cached, _)| path == dir && *cached == key)
        {
            return Ok(Arc::clone(directory));
        }
        let directory = Arc::new(Directory::load(dir)?);
        if let Ok(mut guard) = SHARED.lock() {
            guard.retain(|(path, _, _)| path != dir);
            // The app uses one folder; tests use many. Keep a few.
            if guard.len() >= 4 {
                guard.remove(0);
            }
            guard.push((dir.to_path_buf(), key, Arc::clone(&directory)));
        }
        Ok(directory)
    }

    /// Only the imported directory, without the person's own records.
    pub fn load_base(dir: &Path) -> Result<Directory, String> {
        if !dir.is_dir() {
            return Ok(Directory::default());
        }
        let companies = record_files(dir, false)?.iter().filter_map(|file| read_record(file).ok()).collect();
        let source = std::fs::read_to_string(dir.join(SOURCE_FILE)).map(|s| s.trim().to_string()).unwrap_or_default();
        let redirects =
            std::fs::read_to_string(dir.join(OBSOLETE_FILE)).ok().and_then(|text| serde_json::from_str(&text).ok()).unwrap_or_default();
        Ok(Directory { companies, source, redirects })
    }

    /// Adds records from extra lists. A record is left out when the
    /// directory already has its slug, its e-mail address or its website:
    /// the Datenanfragen.de record, checked by people, comes first.
    fn add_extra(&mut self, records: Vec<Company>) {
        use std::collections::HashSet;
        // Compared with the directory only: within a list, many bodies share
        // one address (an external officer for a hundred town halls).
        let mut slugs: HashSet<String> = self.companies.iter().map(|c| c.slug.clone()).collect();
        let emails: HashSet<String> = self.companies.iter().filter_map(|c| c.email.as_deref()).map(str::to_lowercase).collect();
        let hosts: HashSet<String> = self.companies.iter().filter_map(|c| c.web.as_deref()).filter_map(web_host).collect();
        for company in records {
            if slugs.contains(&company.slug)
                || company.email.as_deref().is_some_and(|e| emails.contains(&e.to_lowercase()))
                || company.web.as_deref().and_then(web_host).is_some_and(|h| hosts.contains(&h))
            {
                continue;
            }
            slugs.insert(company.slug.clone());
            self.companies.push(company);
        }
    }

    /// Why a slug is no longer in the directory, if the directory says.
    pub fn removed(&self, slug: &str) -> Option<&Obsolete> {
        self.redirects.iter().find(|o| o.slug == slug)
    }

    pub fn len(&self) -> usize {
        self.companies.len()
    }

    pub fn is_empty(&self) -> bool {
        self.companies.is_empty()
    }

    /// The record for a slug. A removed record that names a successor
    /// leads to the successor (at most three steps).
    pub fn get(&self, slug: &str) -> Option<&Company> {
        let mut slug = slug.to_string();
        for _ in 0..4 {
            if let Some(company) = self.companies.iter().find(|c| c.slug == slug) {
                return Some(company);
            }
            slug = self.removed(&slug)?.redirect_to.clone()?;
        }
        None
    }

    /// Like [`Directory::find`], but only companies relevant to one of the
    /// person's countries (or to all countries). An empty list means no filter.
    pub fn find_in(&self, text: &str, countries: &[String], limit: usize) -> Vec<&Company> {
        self.find(text, usize::MAX)
            .into_iter()
            .filter(|c| {
                countries.is_empty()
                    || c.relevant_countries.is_empty()
                    || c.relevant_countries.iter().any(|r| r == "all" || countries.contains(r))
            })
            .take(limit)
            .collect()
    }

    /// How many companies are relevant to these countries.
    pub fn count_in(&self, countries: &[String]) -> usize {
        self.in_countries(countries).count()
    }

    /// The companies relevant to these countries (all of them for none).
    pub fn in_countries<'a>(&'a self, countries: &'a [String]) -> impl Iterator<Item = &'a Company> + 'a {
        self.companies.iter().filter(move |c| {
            countries.is_empty()
                || c.relevant_countries.is_empty()
                || c.relevant_countries.iter().any(|r| r == "all" || countries.contains(r))
        })
    }

    /// Companies that match the text, best first: the slug itself, a name
    /// that starts with it, a name that contains it, a service the company
    /// runs, its website. At most `limit` results.
    pub fn find(&self, text: &str, limit: usize) -> Vec<&Company> {
        let needle = text.trim().to_lowercase();
        if needle.is_empty() || limit == 0 {
            return Vec::new();
        }
        let rank = |company: &Company| -> Option<u8> {
            let name = company.name.to_lowercase();
            if company.slug == needle {
                Some(0)
            } else if name.starts_with(&needle) {
                Some(1)
            } else if name.contains(&needle) || company.slug.contains(&needle) {
                Some(2)
            } else if company.runs.iter().any(|r| r.to_lowercase().contains(&needle)) {
                Some(3)
            } else if company.web.as_deref().is_some_and(|w| w.to_lowercase().contains(&needle)) {
                Some(4)
            } else {
                None
            }
        };
        let mut hits: Vec<(u8, &Company)> = self.companies.iter().filter_map(|c| rank(c).map(|r| (r, c))).collect();
        hits.sort_by(|a, b| a.0.cmp(&b.0).then_with(|| a.1.name.cmp(&b.1.name)));
        hits.into_iter().take(limit).map(|(_, c)| c).collect()
    }
}

/// The host of a website address without `www.`, lower case.
fn web_host(web: &str) -> Option<String> {
    let rest = web.trim().split("://").nth(1).unwrap_or(web.trim());
    let host = rest.split(['/', '?', '#']).next()?.to_lowercase();
    let host = host.strip_prefix("www.").unwrap_or(&host).to_string();
    (!host.is_empty()).then_some(host)
}

/// One thing a directory record says that the person should know.
#[derive(Debug, Clone, PartialEq, Eq)]
pub enum RecordNote {
    /// The record suggests the company's web form (its address, if given).
    Webform(Option<String>),
    /// The record suggests another way than e-mail (fax, letter, ...).
    OtherMedium(String),
    /// The company asks for an ID document with every request.
    IdDocument,
    /// What the company wants to identify you: (description, optional).
    Wants(Vec<(String, bool)>),
    /// Special request texts of Datenanfragen.de this tool does not have.
    SpecialText(Vec<String>),
    /// A comment in the record, as written there.
    Comment(String),
    /// Collected by a machine, not checked by a person.
    Scraped,
    /// Taken from another data set.
    Imported,
    /// From an extra list (name, licence, date); not checked by Setaright.
    FromList(String),
}

impl RecordNote {
    pub fn english(&self) -> String {
        match self {
            RecordNote::Webform(w) => {
                format!("The record suggests the company's web form{}.", w.as_deref().map(|w| format!(": {w}")).unwrap_or_default())
            }
            RecordNote::OtherMedium(m) => format!("The record suggests sending by {m}, not by e-mail."),
            RecordNote::IdDocument => "The record says this company asks for an ID document with every request.".to_string(),
            RecordNote::Wants(list) => format!(
                "The record lists what the company wants to identify you: {}.",
                list.iter()
                    .map(|(d, optional)| if *optional { format!("{d} (optional)") } else { d.clone() })
                    .collect::<Vec<_>>()
                    .join(", ")
            ),
            RecordNote::SpecialText(names) => format!(
                "The record names a special request text of the Datenanfragen.de project ({}). This tool does not have that text; its letter is the general one that cites the GDPR.",
                names.join(", ")
            ),
            RecordNote::Comment(c) => format!("Comment in the record: {c}"),
            RecordNote::Scraped => "Record quality: collected by a machine, not checked by a person.".to_string(),
            RecordNote::Imported => "Record quality: taken from another data set.".to_string(),
            RecordNote::FromList(source) => format!("From the list: {source}. Not checked by Setaright."),
        }
    }
}

impl Company {
    /// The channel the record points to, as the database defines it: the
    /// stated medium, else e-mail if there is an address, else letter.
    pub fn suggested_medium(&self) -> &str {
        match self.suggested_transport_medium.as_deref() {
            Some(medium) => medium,
            None if self.email.is_some() => "email",
            None => "letter",
        }
    }

    /// What the record says that a person should know before writing, as
    /// plain statements of the record's content.
    /// What the record says that the person should know, as fixed kinds,
    /// so each screen can say it in the person's language. Values from the
    /// record (a web form address, a comment) are passed on as they are.
    pub fn record_notes(&self) -> Vec<RecordNote> {
        let mut notes = Vec::new();
        if let Some(source) = &self.source {
            notes.push(RecordNote::FromList(source.clone()));
        }
        match self.suggested_medium() {
            "email" => {}
            "webform" => notes.push(RecordNote::Webform(self.webform.clone())),
            // An extra list that gives only a postal address does not say
            // that the company wants letters.
            "letter" if self.source.is_some() && self.suggested_transport_medium.is_none() => {}
            other => notes.push(RecordNote::OtherMedium(other.to_string())),
        }
        if self.needs_id_document {
            notes.push(RecordNote::IdDocument);
        }
        if !self.required_elements.is_empty() {
            notes.push(RecordNote::Wants(self.required_elements.iter().map(|e| (e.desc.clone(), e.optional)).collect()));
        }
        let special: Vec<String> = [&self.custom_access_template, &self.custom_erasure_template]
            .into_iter()
            .flatten()
            .filter(|name| !crate::templates::special_known(name))
            .cloned()
            .collect();
        if !special.is_empty() {
            notes.push(RecordNote::SpecialText(special));
        }
        for comment in &self.comments {
            notes.push(RecordNote::Comment(comment.clone()));
        }
        match self.quality.as_deref() {
            Some("scraped") => notes.push(RecordNote::Scraped),
            Some("imported") => notes.push(RecordNote::Imported),
            _ => {}
        }
        notes
    }

    /// The notes in English, for the command line.
    pub fn notes(&self) -> Vec<String> {
        self.record_notes().iter().map(RecordNote::english).collect()
    }

    /// A short block describing the record.
    pub fn summary(&self) -> String {
        let mut out = format!("{}  ({})\n", self.name, self.slug);
        if self.own {
            out.push_str("  your own version: kept across directory updates\n");
        }
        match &self.email {
            Some(email) => out.push_str(&format!("  e-mail:   {email}\n")),
            None => out.push_str("  e-mail:   none in the record\n"),
        }
        if let Some(webform) = &self.webform {
            out.push_str(&format!("  web form: {webform}\n"));
        }
        if !self.address.trim().is_empty() {
            out.push_str(&format!("  post:     {}\n", self.address.lines().collect::<Vec<_>>().join(", ")));
        }
        if let Some(web) = &self.web {
            out.push_str(&format!("  website:  {web}\n"));
        }
        if !self.relevant_countries.is_empty() {
            out.push_str(&format!("  countries: {}\n", self.relevant_countries.join(", ")));
        }
        if !self.runs.is_empty() {
            out.push_str(&format!("  also responsible for: {}\n", self.runs.join(", ")));
        }
        if let Some(language) = &self.request_language {
            out.push_str(&format!("  language for requests: {language}\n"));
        }
        for note in self.notes() {
            out.push_str(&format!("  note: {note}\n"));
        }
        out
    }
}

// ----- updates from the published directory -----

/// Where Datenanfragen.de publishes the whole directory as one file.
pub const DUMP_URL: &str = "https://www.datenanfragen.de/offline-data.json";
/// The most the update reads; the file is about 2 MB.
const MAX_DUMP_BYTES: usize = 64 * 1024 * 1024;
const STATE_FILE: &str = ".update-state";
const STAGED_FILE: &str = ".staged-dump";
const STAGED_STATE_FILE: &str = ".staged-state";

/// What the last update brought, for a cheap "anything new?" next time.
#[derive(Debug, Clone, Default, PartialEq, Eq, Serialize, Deserialize)]
pub struct UpdateState {
    pub url: String,
    pub etag: Option<String>,
    pub last_modified: Option<String>,
    /// The `date` inside the published file.
    pub published: String,
}

/// The published directory, read and checked.
#[derive(Debug)]
pub struct Dump {
    pub published: String,
    /// Each usable record with its original JSON, which is what is stored.
    pub records: Vec<(Company, serde_json::Value)>,
    pub obsolete: Vec<Obsolete>,
    /// Slug (or position) and reason for each record left out.
    pub skipped: Vec<(String, String)>,
}

/// Reads `offline-data.json`: `{date, "dump-format": 1, companies, …}`,
/// where `companies` is a JSON array written as a string (it is encoded
/// twice by the publisher) or, to be safe, a plain array.
pub fn parse_dump(bytes: &[u8]) -> Result<Dump, String> {
    let outer: serde_json::Value = serde_json::from_slice(bytes).map_err(|e| format!("the published directory is not JSON: {e}"))?;
    let format = outer.get("dump-format").and_then(|f| f.as_i64());
    if format != Some(1) {
        return Err(format!("the published directory has format {format:?}; only format 1 is known. Nothing was changed."));
    }
    let companies = match outer.get("companies") {
        Some(serde_json::Value::String(text)) => serde_json::from_str::<serde_json::Value>(text)
            .map_err(|e| format!("the company list inside the published directory is not JSON: {e}"))?,
        Some(value @ serde_json::Value::Array(_)) => value.clone(),
        _ => return Err("the published directory has no company list".to_string()),
    };
    let items = companies.as_array().ok_or_else(|| "the company list is not a list".to_string())?;
    let mut dump = Dump {
        published: outer.get("date").and_then(|d| d.as_str()).unwrap_or("").to_string(),
        records: Vec::new(),
        obsolete: Vec::new(),
        skipped: Vec::new(),
    };
    for (index, item) in items.iter().enumerate() {
        let slug = item.get("slug").and_then(|s| s.as_str()).unwrap_or("").to_string();
        let label = if slug.is_empty() { format!("entry {index}") } else { slug.clone() };
        if item.get("quality").and_then(|q| q.as_str()) == Some("obsolete") {
            match serde_json::from_value::<Obsolete>(item.clone()) {
                Ok(o) if valid_slug(&o.slug) && o.redirect_to.as_deref().is_none_or(valid_slug) => dump.obsolete.push(o),
                _ => dump.skipped.push((label, "a removed record that cannot be read".to_string())),
            }
            continue;
        }
        let company = serde_json::from_value::<Company>(item.clone())
            .map_err(|e| format!("not a company record: {e}"))
            .and_then(|c| checked(c, None));
        match company {
            Ok(company) if dump.records.iter().any(|(c, _)| c.slug == company.slug) => {
                dump.skipped.push((label, "the slug appears twice".to_string()));
            }
            Ok(company) => dump.records.push((company, item.clone())),
            Err(reason) => dump.skipped.push((label, reason)),
        }
    }
    Ok(dump)
}

/// What an update would change in the imported directory.
#[derive(Debug, Default)]
pub struct Diff {
    pub added: Vec<String>,
    /// Slug, and what the published directory says about it.
    pub removed: Vec<(String, String)>,
    /// Slug, name, and what changed in words.
    pub changed: Vec<(String, String, Vec<String>)>,
}

fn show(value: &Option<String>) -> String {
    value.clone().unwrap_or_else(|| "none".to_string())
}

pub fn diff(current: &Directory, dump: &Dump) -> Diff {
    let mut out = Diff::default();
    for (new, _) in &dump.records {
        let Some(old) = current.companies.iter().find(|c| c.slug == new.slug) else {
            out.added.push(new.slug.clone());
            continue;
        };
        let mut what = Vec::new();
        if old.email != new.email {
            what.push(format!("e-mail {} becomes {}", show(&old.email), show(&new.email)));
        }
        if old.name != new.name {
            what.push(format!("name {} becomes {}", old.name, new.name));
        }
        if old.webform != new.webform {
            what.push(format!("web form {} becomes {}", show(&old.webform), show(&new.webform)));
        }
        if old.address != new.address {
            what.push("postal address changed".to_string());
        }
        if old.needs_id_document != new.needs_id_document {
            what.push(if new.needs_id_document {
                "now says an ID document is asked for".to_string()
            } else {
                "no longer says an ID document is asked for".to_string()
            });
        }
        if old.required_elements != new.required_elements {
            what.push("what the company wants to identify you changed".to_string());
        }
        if old.request_language != new.request_language {
            what.push(format!("language {} becomes {}", show(&old.request_language), show(&new.request_language)));
        }
        if !what.is_empty() {
            out.changed.push((new.slug.clone(), new.name.clone(), what));
        }
    }
    for old in &current.companies {
        if dump.records.iter().any(|(c, _)| c.slug == old.slug) {
            continue;
        }
        let note = match dump.obsolete.iter().find(|o| o.slug == old.slug) {
            Some(o) => match (&o.reason, &o.redirect_to) {
                (Some(reason), Some(to)) => format!("removed ({reason}); now part of `{to}`"),
                (Some(reason), None) => format!("removed ({reason})"),
                (None, Some(to)) => format!("removed; now part of `{to}`"),
                (None, None) => "removed".to_string(),
            },
            None => "no longer in the published directory".to_string(),
        };
        out.removed.push((old.slug.clone(), note));
    }
    out
}

/// The result of asking the publisher for a new version.
pub enum Fetched {
    /// Same version as last time; nothing was downloaded.
    UpToDate,
    /// A new version, read and checked, and kept aside until applied.
    New { dump: Dump, state: UpdateState },
}

fn read_state(path: &Path) -> Option<UpdateState> {
    serde_json::from_str(&std::fs::read_to_string(path).ok()?).ok()
}

/// Asks for the published directory, sending what the last update saw so
/// that an unchanged file is not downloaded again. A new version is stored
/// aside (`.staged-dump`), not applied.
pub fn fetch_update(dir: &Path, url: &str, remote_allowed: bool, local_test_ca: Option<&Path>) -> Result<Fetched, String> {
    let parsed = url::Url::parse(url).map_err(|e| format!("{url}: {e}"))?;
    let host = parsed.host_str().ok_or_else(|| format!("{url} has no host"))?;
    crate::tls::check_host_allowed(host, remote_allowed)?;
    let previous = read_state(&dir.join(STATE_FILE)).filter(|s| s.url == url);
    let mut headers: Vec<(&str, &str)> = vec![("Accept", "application/json")];
    if let Some(state) = &previous {
        if let Some(etag) = &state.etag {
            headers.push(("If-None-Match", etag));
        }
        if let Some(modified) = &state.last_modified {
            headers.push(("If-Modified-Since", modified));
        }
    }
    let response = crate::http::send("GET", &parsed, &headers, b"", local_test_ca, MAX_DUMP_BYTES)?;
    match response.status {
        304 => return Ok(Fetched::UpToDate),
        200 => {}
        other => return Err(format!("the publisher answered HTTP {other}; nothing was changed")),
    }
    let dump = parse_dump(&response.body)?;
    let state = UpdateState {
        url: url.to_string(),
        etag: response.header("etag").map(str::to_string),
        last_modified: response.header("last-modified").map(str::to_string),
        published: dump.published.clone(),
    };
    if previous.as_ref().is_some_and(|p| !p.published.is_empty() && p.published == state.published) {
        return Ok(Fetched::UpToDate);
    }
    std::fs::create_dir_all(dir).map_err(|e| format!("{}: {e}", dir.display()))?;
    std::fs::write(dir.join(STAGED_FILE), &response.body).map_err(|e| e.to_string())?;
    std::fs::write(dir.join(STAGED_STATE_FILE), serde_json::to_string_pretty(&state).map_err(|e| e.to_string())?)
        .map_err(|e| e.to_string())?;
    Ok(Fetched::New { dump, state })
}

/// The version fetched earlier and not applied yet, if any.
pub fn staged(dir: &Path) -> Result<Option<(Dump, UpdateState)>, String> {
    let Ok(bytes) = std::fs::read(dir.join(STAGED_FILE)) else {
        return Ok(None);
    };
    let state = read_state(&dir.join(STAGED_STATE_FILE)).unwrap_or_default();
    Ok(Some((parse_dump(&bytes)?, state)))
}

#[derive(Debug, PartialEq, Eq)]
pub struct Applied {
    pub written: usize,
    pub removed: usize,
}

/// Replaces the imported directory with a new version. The person's own
/// records (`companies-own`) are not touched. Refused when the new version
/// is less than half the size of the current one, which would mean
/// something went wrong at the publisher or on the way.
pub fn apply_update(dir: &Path, dump: &Dump, state: &UpdateState, source: &str) -> Result<Applied, String> {
    let current = Directory::load_base(dir)?;
    if current.len() > 20 && dump.records.len() * 2 < current.len() {
        return Err(format!(
            "the new version has {} companies against {} now; that looks broken, so nothing was changed",
            dump.records.len(),
            current.len()
        ));
    }
    std::fs::create_dir_all(dir).map_err(|e| format!("{}: {e}", dir.display()))?;
    for (company, value) in &dump.records {
        let path = dir.join(format!("{}.json", company.slug));
        let text = serde_json::to_string_pretty(value).map_err(|e| e.to_string())?;
        std::fs::write(&path, text).map_err(|e| format!("{}: {e}", path.display()))?;
    }
    let mut removed = 0;
    for file in record_files(dir, false)? {
        let stem = file.file_stem().and_then(|s| s.to_str()).unwrap_or("").to_string();
        if !dump.records.iter().any(|(c, _)| c.slug == stem) {
            std::fs::remove_file(&file).map_err(|e| format!("{}: {e}", file.display()))?;
            removed += 1;
        }
    }
    let obsolete = serde_json::to_string_pretty(&dump.obsolete).map_err(|e| e.to_string())?;
    std::fs::write(dir.join(OBSOLETE_FILE), obsolete).map_err(|e| e.to_string())?;
    std::fs::write(dir.join(SOURCE_FILE), format!("{}\n", source.trim())).map_err(|e| e.to_string())?;
    std::fs::write(dir.join(STATE_FILE), serde_json::to_string_pretty(state).map_err(|e| e.to_string())?).map_err(|e| e.to_string())?;
    let _ = std::fs::remove_file(dir.join(STAGED_FILE));
    let _ = std::fs::remove_file(dir.join(STAGED_STATE_FILE));
    changed();
    Ok(Applied { written: dump.records.len(), removed })
}

// ----- the person's own records -----

/// Changes to a company's record, kept in the person's own layer.
#[derive(Debug, Default)]
pub struct OwnChange {
    pub name: Option<String>,
    pub email: Option<String>,
    pub address: Option<String>,
    pub web: Option<String>,
}

/// Saves the person's correction of a company, or a company of their own
/// when the slug is new. The imported record is left as it is.
pub fn save_own(dir: &Path, slug: &str, change: &OwnChange) -> Result<Company, String> {
    if !valid_slug(slug) {
        return Err(format!("`{slug}` is not lower-case letters, digits and hyphens"));
    }
    let own = own_dir(dir);
    let own_path = own.join(format!("{slug}.json"));
    let base_path = dir.join(format!("{slug}.json"));
    let mut value: serde_json::Value = if own_path.is_file() {
        serde_json::from_str(&std::fs::read_to_string(&own_path).map_err(|e| e.to_string())?).map_err(|e| e.to_string())?
    } else if base_path.is_file() {
        serde_json::from_str(&std::fs::read_to_string(&base_path).map_err(|e| e.to_string())?).map_err(|e| e.to_string())?
    } else if let Some(extra) = crate::extra::load_all(dir).into_iter().find(|c| c.slug == slug) {
        // A correction of a record from an extra list starts from that record.
        serde_json::to_value(&extra).map_err(|e| e.to_string())?
    } else {
        let name = change.name.clone().ok_or_else(|| format!("`{slug}` is not in the directory; a new company needs --name"))?;
        serde_json::json!({ "slug": slug, "name": name, "relevant-countries": ["all"], "quality": "own" })
    };
    let object = value.as_object_mut().ok_or_else(|| "not a record".to_string())?;
    if let Some(name) = &change.name {
        object.insert("name".into(), name.clone().into());
    }
    if let Some(email) = &change.email {
        if !valid_email(email.trim()) {
            return Err(format!("`{email}` is not one plain e-mail address"));
        }
        object.insert("email".into(), email.trim().into());
    }
    if let Some(address) = &change.address {
        object.insert("address".into(), address.replace("\\n", "\n").into());
    }
    if let Some(web) = &change.web {
        object.insert("web".into(), web.clone().into());
    }
    object.insert("own-change-note".into(), "changed or added by you; kept across directory updates".into());
    let company = checked(serde_json::from_value::<Company>(value.clone()).map_err(|e| e.to_string())?, Some(slug))?;
    std::fs::create_dir_all(&own).map_err(|e| format!("{}: {e}", own.display()))?;
    // Written next to it and renamed, so the folder's time changes and a
    // program that holds the directory in memory notices.
    let staged = own.join(format!(".{slug}.json.part"));
    std::fs::write(&staged, serde_json::to_string_pretty(&value).map_err(|e| e.to_string())?)
        .map_err(|e| format!("{}: {e}", staged.display()))?;
    std::fs::rename(&staged, &own_path).map_err(|e| format!("{}: {e}", own_path.display()))?;
    changed();
    Ok(company)
}

/// Drops the person's own version of a company; the imported one counts again.
pub fn remove_own(dir: &Path, slug: &str) -> Result<bool, String> {
    let path = own_dir(dir).join(format!("{slug}.json"));
    if !path.is_file() {
        return Ok(false);
    }
    std::fs::remove_file(&path).map_err(|e| e.to_string())?;
    changed();
    Ok(true)
}

/// The page at Datenanfragen.de where the person can suggest a correction
/// themselves. Nothing is sent from here.
pub fn suggest_link(slug: &str, german: bool) -> String {
    let site = if german { "https://www.datenanfragen.de" } else { "https://www.datarequests.org" };
    format!("{site}/suggest#!type=edit&for=cdb&slug={slug}")
}

#[cfg(test)]
mod tests {
    use super::*;

    /// Times a search over a real folder: `SETARIGHT_TIME_DIR=…/companies
    /// cargo test --release -p setaright-core time_shared -- --ignored --nocapture`.
    #[test]
    #[ignore]
    fn time_shared_search() {
        let dir = PathBuf::from(std::env::var("SETARIGHT_TIME_DIR").unwrap());
        for round in 0..3 {
            let start = std::time::Instant::now();
            let directory = Directory::shared(&dir).unwrap();
            let hits = directory.find_in("lyon", &["fr".to_string()], 20).len();
            println!("search {round}: {} records, {hits} hits, {:?}", directory.len(), start.elapsed());
        }
    }

    #[test]
    fn the_shared_directory_is_read_again_only_after_a_change() {
        let root = std::env::temp_dir().join(format!("setaright-shared-{}", std::process::id()));
        let _ = std::fs::remove_dir_all(&root);
        let dir = root.join("companies");
        std::fs::create_dir_all(&dir).unwrap();
        std::fs::write(dir.join("telvia.json"), r#"{"slug":"telvia","name":"Telvia","email":"privacy@telvia.example"}"#).unwrap();
        // Unchanged: the same copy. Tests run in parallel: another test may
        // bump GENERATION (any save) or push this folder out of the cache
        // (it keeps four) between the two reads. Only a round in which
        // nothing else happened counts; a broken cache fails every round.
        let mut reused = None;
        for _ in 0..20 {
            let generation = GENERATION.load(Ordering::SeqCst);
            let first = Directory::shared(&dir).unwrap();
            let again = Directory::shared(&dir).unwrap();
            if Arc::ptr_eq(&first, &again) && GENERATION.load(Ordering::SeqCst) == generation {
                reused = Some(first);
                break;
            }
        }
        let first = reused.expect("unchanged: the same copy");
        // A change by this program.
        save_own(&dir, "telvia", &OwnChange { email: Some("datenschutz@telvia.example".into()), ..Default::default() }).unwrap();
        let after = Directory::shared(&dir).unwrap();
        assert!(!Arc::ptr_eq(&first, &after));
        assert_eq!(after.get("telvia").unwrap().email.as_deref(), Some("datenschutz@telvia.example"));
        // A change by another program: a new file, nothing marked here.
        std::fs::write(dir.join("kranich.json"), r#"{"slug":"kranich","name":"Kranich","email":"dp@kranich.example"}"#).unwrap();
        assert!(Directory::shared(&dir).unwrap().get("kranich").is_some());
        let _ = std::fs::remove_dir_all(root);
    }

    fn samples() -> PathBuf {
        Path::new(env!("CARGO_MANIFEST_DIR")).join("../../testset/companies")
    }

    fn temp(name: &str) -> PathBuf {
        let dir = std::env::temp_dir().join(format!("setaright-companies-{}-{name}", std::process::id()));
        let _ = std::fs::remove_dir_all(&dir);
        dir
    }

    #[test]
    fn import_copies_usable_records_and_says_why_others_were_left_out() {
        let from = temp("from");
        std::fs::create_dir_all(&from).unwrap();
        for entry in std::fs::read_dir(samples()).unwrap().flatten() {
            std::fs::copy(entry.path(), from.join(entry.file_name())).unwrap();
        }
        std::fs::write(from.join("broken.json"), "{ not json").unwrap();
        // A record saved without the `.json` ending is read as well; other
        // files are not looked at.
        std::fs::write(from.join("bare-record"), r#"{"slug":"bare-record","name":"Bare GmbH","email":"privacy@bare.example"}"#).unwrap();
        std::fs::write(from.join("notes.txt"), "not a record").unwrap();
        std::fs::write(from.join(".hidden"), "not a record").unwrap();
        std::fs::write(from.join("wrong-name.json"), r#"{"slug":"other","name":"X"}"#).unwrap();
        std::fs::write(from.join("no-name.json"), r#"{"slug":"no-name","name":"  "}"#).unwrap();
        std::fs::write(from.join("bad-mail.json"), r#"{"slug":"bad-mail","name":"X","email":"not an address"}"#).unwrap();
        std::fs::write(from.join("two-mails.json"), r#"{"slug":"two-mails","name":"X","email":"a@x.example,b@y.example"}"#).unwrap();

        let to = temp("to");
        let report = import(&from, &to, "test records").unwrap();
        assert_eq!(report.imported, 7);
        let skipped: Vec<&str> = report.skipped.iter().map(|(f, _)| f.as_str()).collect();
        assert_eq!(skipped, ["bad-mail.json", "broken.json", "no-name.json", "two-mails.json", "wrong-name.json"]);

        let directory = Directory::load(&to).unwrap();
        assert_eq!(directory.len(), 7);
        assert_eq!(directory.get("bare-record").unwrap().name, "Bare GmbH");
        assert!(to.join("bare-record.json").is_file());
        assert_eq!(directory.source, "test records");
        // An unpacked database has the records in a `companies` folder.
        let root = temp("root");
        std::fs::create_dir_all(root.join("companies")).unwrap();
        std::fs::copy(samples().join("telvia.json"), root.join("companies/telvia.json")).unwrap();
        assert_eq!(import(&root, &temp("to2"), "x").unwrap().imported, 1);
        assert!(import(&temp("empty-does-not-exist"), &to, "x").is_err());
        for dir in ["from", "to", "root", "to2"] {
            let _ = std::fs::remove_dir_all(temp(dir));
        }
    }

    #[test]
    fn find_ranks_slug_then_name_then_services() {
        let directory = Directory::load(&samples()).unwrap();
        assert_eq!(directory.len(), 6);
        let names = |text: &str| -> Vec<&str> { directory.find(text, 10).into_iter().map(|c| c.slug.as_str()).collect() };
        assert_eq!(names("telvia"), ["telvia"]);
        assert_eq!(names("Bergblick"), ["bergblick-versicherung"]);
        // A service the company runs leads to the company responsible.
        assert_eq!(names("Polarstern"), ["nordlicht-versand"]);
        assert_eq!(names("bergblick direkt"), ["bergblick-versicherung"]);
        // By website.
        assert_eq!(names("harbourline-books.example"), ["harbourline-books"]);
        assert!(names("no such company").is_empty());
        assert!(names("  ").is_empty());
        assert_eq!(directory.find("e", 2).len(), 2, "the limit holds");
        assert!(Directory::load(&temp("absent")).unwrap().is_empty());
    }

    #[test]
    fn control_characters_in_a_record_never_reach_the_screen_or_a_letter() {
        let from = temp("ctrl-from");
        std::fs::create_dir_all(&from).unwrap();
        std::fs::write(
            from.join("odd.json"),
            r#"{"slug":"odd","name":"Odd\u001b[31m Co\nBcc: x@y.example","address":"Line 1\nLine\u0007 2","email":" privacy@odd.example ","runs":["A\u0000B"],"quality":"scraped\r"}"#,
        )
        .unwrap();
        std::fs::write(from.join("ctrl-mail.json"), r#"{"slug":"ctrl-mail","name":"X","email":"a@x.example\nBcc:b@y.example"}"#).unwrap();
        let to = temp("ctrl-to");
        let report = import(&from, &to, "x").unwrap();
        assert_eq!(report.imported, 1);
        assert_eq!(report.skipped[0].0, "ctrl-mail.json");
        let directory = Directory::load(&to).unwrap();
        let odd = directory.get("odd").unwrap();
        assert_eq!(odd.name, "Odd [31m Co Bcc: x@y.example");
        assert_eq!(odd.address, "Line 1\nLine  2");
        assert_eq!(odd.email.as_deref(), Some("privacy@odd.example"));
        assert!(!odd.summary().chars().any(|c| c.is_control() && c != '\n'));
        assert!(odd.notes().iter().any(|n| n.contains("collected by a machine")));
        for dir in ["ctrl-from", "ctrl-to"] {
            let _ = std::fs::remove_dir_all(temp(dir));
        }
    }

    #[test]
    fn search_can_be_limited_to_your_countries() {
        let directory = Directory::load(&samples()).unwrap();
        let de = vec!["de".to_string()];
        let gb = vec!["gb".to_string()];
        let all = directory.find("e", 100).len();
        // The made-up records are for Germany (some also Austria) or all countries.
        assert_eq!(directory.find_in("e", &de, 100).len(), all);
        assert!(directory.find_in("e", &gb, 100).len() < all, "German-only records are left out for the UK");
        assert_eq!(directory.find_in("e", &[], 100).len(), all);
        assert!(directory.find_in("nordlicht", &gb, 10).is_empty());
        assert_eq!(directory.count_in(&de), directory.len());
        assert_eq!(directory.count_in(&gb), 2);
    }

    #[test]
    fn notes_state_what_the_record_says() {
        let directory = Directory::load(&samples()).unwrap();
        assert!(directory.get("nordlicht-versand").unwrap().notes().is_empty());
        assert!(directory.get("harbourline-books").unwrap().notes().is_empty());

        let telvia = directory.get("telvia").unwrap().notes();
        assert!(telvia.iter().any(|n| n.contains("ID document")));
        assert!(telvia.iter().any(|n| n.contains("Name, Kundennummer, Rufnummer (optional)")));

        let sprocket = directory.get("sprocket-games").unwrap();
        assert_eq!(sprocket.email, None);
        assert_eq!(sprocket.suggested_medium(), "webform");
        assert!(sprocket.notes()[0].contains("https://privacy.sprocket-games.example/requests"));

        let dialogwerk = directory.get("dialogwerk-adressen").unwrap().notes();
        assert!(dialogwerk.iter().any(|n| n.contains("by letter")));
        assert!(dialogwerk.iter().any(|n| n.contains("collected by a machine")));
        assert!(directory.get("bergblick-versicherung").unwrap().notes()[0].contains("another data set"));

        // Editors' comments and special request texts are passed on as they are.
        let record: Company = serde_json::from_str(
            r#"{"slug":"kirche","name":"Kirchenkreis Beispiel","email":"ds@kirche.example","comments":["Anfragen bitte mit Gemeindename."],"custom-access-template":"access-kirche","custom-erasure-template":"erasure-kirche","relevant-countries":["de"]}"#,
        )
        .unwrap();
        let notes = record.notes();
        assert!(notes.iter().any(|n| n.contains("(access-kirche, erasure-kirche)") && n.contains("does not have that text")), "{notes:?}");
        assert!(notes.iter().any(|n| n == "Comment in the record: Anfragen bitte mit Gemeindename."));
        assert!(record.summary().contains("countries: de"));

        let summary = directory.get("telvia").unwrap().summary();
        assert!(summary.contains("Telvia Mobilfunk GmbH  (telvia)"));
        assert!(summary.contains("e-mail:   datenschutz@telvia.example"));
    }
}
