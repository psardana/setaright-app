// SPDX-License-Identifier: GPL-3.0-or-later
//! Company lists from other open sources, next to the Datenanfragen.de
//! directory (backlog D4, D5). Each list is turned into records of the same
//! kind and kept as one file in `companies-extra/` beside the directory.
//! Every record names its list, licence and date and says that Setaright
//! has not checked it. A company the Datenanfragen.de directory already has
//! (same slug, e-mail address or website) is taken from there instead.
//!
//! - France, CNIL: organisations that designated a data protection officer
//!   (data.gouv.fr, Licence Ouverte 2.0). Only role addresses are kept
//!   (`dpo@`, `rgpd@`, `contact@`, …): an address that may name a person is
//!   left out, as are phone numbers and the officer's own postal address,
//!   because the CNIL warns that reusing personal contact data brings GDPR
//!   duties. The letter address is the organisation's own. An organisation
//!   left with neither a role address nor a contact page is not taken.
//! - Netherlands, My Data Done Right (Bits of Freedom): the organisation
//!   database, CC0. Only that database: the site's other texts are
//!   CC BY-NC-SA and its code AGPL; neither is used.
//!
//! Two ways in: `add` reads a file already on this machine (command line);
//! `download` fetches the list on the person's click, straight from where
//! it is published (maintainer's decision, 12 November 2026), and converts it
//! here. Setaright itself never holds or hands out the lists.

use crate::companies::{self, Company};
use serde::{Deserialize, Serialize};
use std::path::{Path, PathBuf};

/// The lists this module knows.
#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub enum List {
    Cnil,
    Mddr,
}

impl List {
    pub fn parse(text: &str) -> Option<List> {
        match text.trim().to_lowercase().as_str() {
            "cnil" | "fr" | "fr-cnil" => Some(List::Cnil),
            "mddr" | "nl" | "nl-mddr" => Some(List::Mddr),
            _ => None,
        }
    }

    /// Short name; also the file name and the slug prefix.
    pub fn id(self) -> &'static str {
        match self {
            List::Cnil => "fr-cnil",
            List::Mddr => "nl-mddr",
        }
    }

    /// What the person sees as the source, with the date of the list.
    pub fn source_line(self, date: &str) -> String {
        match self {
            List::Cnil => format!(
                "CNIL, \"Organismes ayant désigné un(e) délégué(e) à la protection des données\", data.gouv.fr, Licence Ouverte 2.0, version of {date}"
            ),
            List::Mddr => format!("My Data Done Right organisation database (Bits of Freedom), CC0, fetched {date}"),
        }
    }

    /// Where the list is published.
    pub fn home(self) -> &'static str {
        match self {
            List::Cnil => "https://www.data.gouv.fr/datasets/organismes-ayant-designe-un-e-delegue-e-a-la-protection-des-donnees-dpd-dpo",
            List::Mddr => "https://www.mydatadoneright.eu",
        }
    }
}

/// One stored list.
#[derive(Debug, Serialize, Deserialize)]
struct ListFile {
    list: String,
    source: String,
    home: String,
    records: Vec<Company>,
}

/// What converting a list gave.
#[derive(Debug, Default, PartialEq, Eq)]
pub struct Converted {
    pub kept: usize,
    /// Left out: no role address and no contact page.
    pub without_contact: usize,
    /// Addresses left out because they may name a person.
    pub personal_addresses_dropped: usize,
    /// The same organisation twice in the list.
    pub duplicates: usize,
}

/// The date a list's source line names ("…, version of 2026-11-02").
pub fn list_date(source: &str) -> Option<chrono::NaiveDate> {
    let date = source.trim().rsplit(' ').next()?;
    chrono::NaiveDate::parse_from_str(date, "%Y-%m-%d").ok()
}

/// True when a monthly list (the CNIL's) is old enough that a newer
/// version is probably out: more than 35 days. Only the date is compared;
/// nothing is looked up online.
pub fn maybe_newer(list: List, source: &str, today: chrono::NaiveDate) -> bool {
    list == List::Cnil && list_date(source).is_some_and(|d| (today - d).num_days() > 35)
}

/// A list on this machine, as `lists` reports it.
#[derive(Debug, Clone, PartialEq, Eq)]
pub struct Stored {
    pub id: String,
    pub source: String,
    pub records: usize,
}

/// The folder for extra lists, next to the directory folder.
pub fn extra_dir(directory: &Path) -> PathBuf {
    directory.with_file_name("companies-extra")
}

fn list_path(directory: &Path, list: List) -> PathBuf {
    extra_dir(directory).join(format!("{}.json", list.id()))
}

/// Converts a list file and keeps it next to the directory, replacing an
/// earlier version of the same list.
pub fn add(directory: &Path, list: List, file: &Path, date: &str) -> Result<Converted, String> {
    let bytes = std::fs::read(file).map_err(|e| format!("{}: {e}", file.display()))?;
    add_bytes(directory, list, &bytes, date)
}

/// Like [`add`], with the list's content in hand.
pub fn add_bytes(directory: &Path, list: List, bytes: &[u8], date: &str) -> Result<Converted, String> {
    let date = date.trim();
    if date.is_empty() || date.chars().any(|c| !(c.is_ascii_digit() || c == '-')) {
        return Err("the date of the list is needed as YYYY-MM-DD".to_string());
    }
    let source = list.source_line(date);
    let (mut records, report) = match list {
        List::Cnil => from_cnil_csv(bytes)?,
        List::Mddr => from_mddr_json(bytes)?,
    };
    if records.is_empty() {
        return Err("the file gave no usable records; is it the right list?".to_string());
    }
    for record in &mut records {
        record.source = Some(source.clone());
    }
    let stored = ListFile { list: list.id().to_string(), source, home: list.home().to_string(), records };
    let dir = extra_dir(directory);
    std::fs::create_dir_all(&dir).map_err(|e| format!("{}: {e}", dir.display()))?;
    let path = list_path(directory, list);
    let staged = path.with_extension("json.part");
    std::fs::write(&staged, serde_json::to_vec(&stored).map_err(|e| e.to_string())?).map_err(|e| format!("{}: {e}", staged.display()))?;
    std::fs::rename(&staged, &path).map_err(|e| format!("{}: {e}", path.display()))?;
    companies::changed();
    Ok(report)
}

/// Removes a list from this machine. False if it was not there.
pub fn remove(directory: &Path, list: List) -> Result<bool, String> {
    let path = list_path(directory, list);
    if !path.is_file() {
        return Ok(false);
    }
    std::fs::remove_file(&path).map_err(|e| format!("{}: {e}", path.display()))?;
    companies::changed();
    Ok(true)
}

fn read_list(path: &Path) -> Option<ListFile> {
    serde_json::from_slice(&std::fs::read(path).ok()?).ok()
}

fn list_files(directory: &Path) -> Vec<PathBuf> {
    let Ok(entries) = std::fs::read_dir(extra_dir(directory)) else { return Vec::new() };
    let mut files: Vec<PathBuf> = entries.flatten().map(|e| e.path()).filter(|p| p.extension().is_some_and(|e| e == "json")).collect();
    files.sort();
    files
}

/// The lists on this machine.
pub fn stored(directory: &Path) -> Vec<Stored> {
    list_files(directory)
        .iter()
        .filter_map(|path| read_list(path))
        .map(|file| Stored { id: file.list, source: file.source, records: file.records.len() })
        .collect()
}

/// All records of all lists, checked like directory records. A damaged
/// file or record is skipped.
pub fn load_all(directory: &Path) -> Vec<Company> {
    let mut out = Vec::new();
    for path in list_files(directory) {
        let Some(file) = read_list(&path) else { continue };
        for record in file.records {
            let source = record.source.clone().unwrap_or_else(|| file.source.clone());
            if let Ok(mut company) = companies::check_record(record) {
                company.source = Some(source);
                out.push(company);
            }
        }
    }
    out
}

// ----- downloading on the person's click -----

/// Where the lists are fetched from. Tests point these at this machine.
#[derive(Debug, Clone)]
pub struct Endpoints {
    /// data.gouv.fr's description of the CNIL data set (names the current file).
    pub cnil_dataset: String,
    /// My Data Done Right's public list of organisations, in pages.
    pub mddr_organisations: String,
    /// The wait between two pages, to be gentle with a small site.
    pub pause: std::time::Duration,
}

impl Default for Endpoints {
    fn default() -> Endpoints {
        Endpoints {
            cnil_dataset: "https://www.data.gouv.fr/api/1/datasets/5c926a7a634f410578005c68/".to_string(),
            mddr_organisations: "https://api.mydatadoneright.eu/api/v1/organizations.json".to_string(),
            pause: std::time::Duration::from_secs(1),
        }
    }
}

/// Today's date (UTC), for the line saying when a list was fetched.
fn today() -> String {
    let days = std::time::SystemTime::now().duration_since(std::time::UNIX_EPOCH).map(|d| d.as_secs() / 86_400).unwrap_or(0);
    let epoch = chrono::NaiveDate::from_ymd_opt(1970, 1, 1).expect("a valid date");
    (epoch + chrono::Days::new(days)).to_string()
}

const MAX_DESCRIPTION_BYTES: usize = 4 * 1024 * 1024;
const MAX_LIST_BYTES: usize = 160 * 1024 * 1024;
const MDDR_PAGE: usize = 500;
const MDDR_MAX_PAGES: usize = 40;

fn get(url: &str, accept: &str, remote_allowed: bool, local_test_ca: Option<&Path>, max_bytes: usize) -> Result<Vec<u8>, String> {
    let parsed = url::Url::parse(url).map_err(|e| format!("{url}: {e}"))?;
    let host = parsed.host_str().ok_or_else(|| format!("{url} has no host"))?.to_string();
    crate::tls::check_host_allowed(&host, remote_allowed)?;
    let response = crate::http::send("GET", &parsed, &[("Accept", accept)], b"", local_test_ca, max_bytes)?;
    if response.status != 200 {
        return Err(format!("{host} answered HTTP {}; nothing was changed", response.status));
    }
    Ok(response.body)
}

/// Fetches a list from where it is published, converts it here and keeps
/// it, replacing an earlier version. Nothing is kept if anything fails.
pub fn download(
    directory: &Path,
    list: List,
    endpoints: &Endpoints,
    remote_allowed: bool,
    local_test_ca: Option<&Path>,
) -> Result<Converted, String> {
    match list {
        List::Cnil => {
            let (bytes, date) = fetch_cnil(endpoints, remote_allowed, local_test_ca)?;
            add_bytes(directory, list, &bytes, &date)
        }
        List::Mddr => {
            let bytes = fetch_mddr(endpoints, remote_allowed, local_test_ca)?;
            add_bytes(directory, list, &bytes, &today())
        }
    }
}

/// The CNIL file named by data.gouv.fr's description of the data set,
/// checked against the size and SHA-1 published there, and its date.
fn fetch_cnil(endpoints: &Endpoints, remote_allowed: bool, local_test_ca: Option<&Path>) -> Result<(Vec<u8>, String), String> {
    #[derive(Deserialize)]
    struct Dataset {
        resources: Vec<Resource>,
    }
    #[derive(Deserialize)]
    struct Resource {
        #[serde(default)]
        title: String,
        #[serde(default)]
        format: String,
        url: String,
        #[serde(default)]
        filesize: Option<u64>,
        #[serde(default)]
        last_modified: String,
        #[serde(default)]
        checksum: Option<Checksum>,
    }
    #[derive(Deserialize)]
    struct Checksum {
        #[serde(rename = "type")]
        kind: String,
        value: String,
    }
    let description = get(&endpoints.cnil_dataset, "application/json", remote_allowed, local_test_ca, MAX_DESCRIPTION_BYTES)?;
    let dataset: Dataset =
        serde_json::from_slice(&description).map_err(|e| format!("data.gouv.fr's description could not be read: {e}"))?;
    let resource = dataset
        .resources
        .into_iter()
        .find(|r| r.format.eq_ignore_ascii_case("csv") || r.title.to_lowercase().ends_with(".csv"))
        .ok_or_else(|| "data.gouv.fr's description names no CSV file".to_string())?;
    // The file must come from data.gouv.fr itself (or this machine, in tests).
    let host = url::Url::parse(&resource.url)
        .ok()
        .and_then(|u| u.host_str().map(str::to_string))
        .ok_or_else(|| format!("{}: not an address", resource.url))?;
    if !(host == "data.gouv.fr" || host.ends_with(".data.gouv.fr") || crate::tls::is_loopback_host(&host)) {
        return Err(format!("the CNIL file is named at {host}, not at data.gouv.fr; nothing was downloaded"));
    }
    let limit = resource.filesize.map(|n| n as usize + 1024).unwrap_or(MAX_LIST_BYTES).min(MAX_LIST_BYTES);
    let bytes = get(&resource.url, "text/csv", remote_allowed, local_test_ca, limit)?;
    if let Some(size) = resource.filesize
        && bytes.len() as u64 != size
    {
        return Err(format!("the CNIL file has {} bytes, data.gouv.fr says {size}; nothing was kept", bytes.len()));
    }
    if let Some(sum) = resource.checksum.filter(|c| c.kind.eq_ignore_ascii_case("sha1")) {
        let digest = ring::digest::digest(&ring::digest::SHA1_FOR_LEGACY_USE_ONLY, &bytes);
        let hex: String = digest.as_ref().iter().map(|b| format!("{b:02x}")).collect();
        if !hex.eq_ignore_ascii_case(sum.value.trim()) {
            return Err("the CNIL file does not match the checksum data.gouv.fr publishes; nothing was kept".to_string());
        }
    }
    let date: String = resource.last_modified.chars().take(10).collect();
    let date = if date.len() == 10 { date } else { today() };
    Ok((bytes, date))
}

/// All Dutch organisations from My Data Done Right, page by page, with a
/// pause between pages; as one JSON array.
fn fetch_mddr(endpoints: &Endpoints, remote_allowed: bool, local_test_ca: Option<&Path>) -> Result<Vec<u8>, String> {
    #[derive(Deserialize)]
    struct Page {
        count: usize,
        results: Vec<serde_json::Value>,
    }
    let mut all: Vec<serde_json::Value> = Vec::new();
    for page in 0..MDDR_MAX_PAGES {
        if page > 0 {
            std::thread::sleep(endpoints.pause);
        }
        let url = format!("{}?region=nl&q=&limit={MDDR_PAGE}&offset={}", endpoints.mddr_organisations, page * MDDR_PAGE);
        let body = get(&url, "application/json", remote_allowed, local_test_ca, MAX_DESCRIPTION_BYTES)?;
        let page: Page = serde_json::from_slice(&body).map_err(|e| format!("My Data Done Right's answer could not be read: {e}"))?;
        let done = page.results.is_empty();
        all.extend(page.results);
        if done || all.len() >= page.count {
            return serde_json::to_vec(&all).map_err(|e| e.to_string());
        }
    }
    Err("My Data Done Right gave more pages than expected; nothing was kept".to_string())
}

// ----- role addresses -----

/// Parts of an address's local part that name a function, not a person.
/// Contained anywhere in a part:
const ROLE_WITHIN: &[&str] = &[
    "dpo",
    "dpd",
    "rgpd",
    "gdpr",
    "privacy",
    "privee",
    "donnees",
    "dataprotection",
    "protection",
    "datenschutz",
    "delegue",
    "conformite",
    "compliance",
    "juridique",
    "cnil",
];
/// Or a whole part:
const ROLE_WORDS: &[&str] = &[
    "cil",
    "contact",
    "contacts",
    "info",
    "infos",
    "information",
    "accueil",
    "mairie",
    "secretariat",
    "administration",
    "direction",
    "legal",
    "rh",
    "data",
    "dsi",
    "informatique",
    "libertes",
    "dp",
    "service",
    "services",
    "communication",
    "standard",
    "courrier",
    "support",
    "office",
    "admin",
];

/// True if an address's local part reads as a function (`dpo@`,
/// `rgpd.clients@`, `contact@`), not as a person (`marie.dupont@`).
pub fn is_role_address(address: &str) -> bool {
    let Some((local, _)) = address.trim().to_lowercase().rsplit_once('@').map(|(l, d)| (l.to_string(), d.to_string())) else {
        return false;
    };
    let local = local.replace(['é', 'è', 'ê'], "e").replace(['à', 'â'], "a").replace(['ô'], "o").replace(['î', 'ï'], "i");
    local
        .split(|c: char| !c.is_ascii_alphabetic())
        .filter(|part| !part.is_empty())
        .any(|part| ROLE_WORDS.contains(&part) || ROLE_WITHIN.iter().any(|w| part.contains(w)))
}

// ----- France: CNIL -----

/// Splits the CNIL file: `;` between fields, fields in double quotes with
/// `""` for a quote, line breaks inside quotes allowed.
fn semicolon_rows(text: &str) -> Vec<Vec<String>> {
    let mut rows = Vec::new();
    let mut row = Vec::new();
    let mut field = String::new();
    let mut quoted = false;
    let mut chars = text.chars().peekable();
    while let Some(c) = chars.next() {
        if quoted {
            if c == '"' {
                if chars.peek() == Some(&'"') {
                    field.push('"');
                    chars.next();
                } else {
                    quoted = false;
                }
            } else {
                field.push(c);
            }
            continue;
        }
        match c {
            '"' => quoted = true,
            ';' => row.push(std::mem::take(&mut field)),
            '\r' => {}
            '\n' => {
                row.push(std::mem::take(&mut field));
                rows.push(std::mem::take(&mut row));
            }
            _ => field.push(c),
        }
    }
    if !field.is_empty() || !row.is_empty() {
        row.push(field);
        rows.push(row);
    }
    rows
}

/// A short, stable tag for an organisation without a SIREN number.
fn tag(text: &str) -> String {
    let digest = ring::digest::digest(&ring::digest::SHA256, text.as_bytes());
    digest.as_ref()[..5].iter().map(|b| format!("{b:02x}")).collect()
}

/// Records from the CNIL list (the CSV file of data.gouv.fr).
pub fn from_cnil_csv(bytes: &[u8]) -> Result<(Vec<Company>, Converted), String> {
    let text = std::str::from_utf8(bytes).map_err(|_| "the CNIL file is not UTF-8 text".to_string())?;
    let text = text.strip_prefix('\u{feff}').unwrap_or(text);
    let mut rows = semicolon_rows(text).into_iter();
    let header = rows.next().ok_or_else(|| "the CNIL file is empty".to_string())?;
    let column = |name: &str| {
        header
            .iter()
            .position(|h| h.trim() == name)
            .ok_or_else(|| format!("the CNIL file has no column \"{name}\"; is it the list of organisations with a DPO?"))
    };
    let siren = column("SIREN organisme désignant")?;
    let name = column("Nom organisme désignant")?;
    let street = column("Adresse postale organisme désignant")?;
    let postcode = column("Code postal organisme désignant")?;
    let city = column("Ville organisme désignant")?;
    let country = column("Pays organisme désignant")?;
    let email = column("Moyen contact DPO email")?;
    let url = column("Moyen contact DPO url")?;

    let mut report = Converted::default();
    let mut seen = std::collections::HashSet::new();
    let mut out = Vec::new();
    for row in rows {
        let get = |i: usize| row.get(i).map(|s| s.trim()).unwrap_or("");
        let org = get(name);
        if org.is_empty() {
            continue;
        }
        let number = get(siren).replace(' ', "");
        let slug = if !number.is_empty() && number.chars().all(|c| c.is_ascii_digit()) {
            format!("fr-cnil-{number}")
        } else {
            format!("fr-cnil-x{}", tag(&format!("{org}|{}", get(postcode))))
        };
        if !seen.insert(slug.clone()) {
            report.duplicates += 1;
            continue;
        }
        // One address, or the first of several.
        let address = get(email).split([',', ';', ' ']).find(|a| a.contains('@')).unwrap_or("").to_string();
        let role = if address.is_empty() {
            None
        } else if is_role_address(&address) {
            Some(address)
        } else {
            report.personal_addresses_dropped += 1;
            None
        };
        let page = get(url);
        let webform = (page.starts_with("https://") || page.starts_with("http://")).then(|| page.to_string());
        if role.is_none() && webform.is_none() {
            report.without_contact += 1;
            continue;
        }
        let land = match get(country) {
            "" | "FRANCE" | "France" => "France".to_string(),
            other => other.to_string(),
        };
        let place = format!("{} {}", get(postcode), get(city)).trim().to_string();
        let postal = ["Délégué(e) à la protection des données", org, get(street), &place, &land]
            .iter()
            .filter(|l| !l.is_empty())
            .cloned()
            .collect::<Vec<_>>()
            .join("\n");
        let medium = if role.is_none() { Some("webform".to_string()) } else { None };
        let record = serde_json::json!({
            "slug": slug,
            "name": org,
            "address": postal,
            "email": role,
            "webform": webform,
            "relevant-countries": ["fr"],
            "request-language": "fr",
            "suggested-transport-medium": medium,
        });
        match serde_json::from_value::<Company>(record).map_err(|e| e.to_string()).and_then(companies::check_record) {
            Ok(company) => {
                out.push(company);
                report.kept += 1;
            }
            Err(_) => report.without_contact += 1,
        }
    }
    Ok((out, report))
}

// ----- Netherlands: My Data Done Right -----

#[derive(Deserialize)]
struct MddrOrganisation {
    id: u64,
    #[serde(default)]
    display_name: Option<String>,
    #[serde(default)]
    legal_name: Option<String>,
    #[serde(default)]
    url: Option<String>,
    #[serde(default)]
    postal_address: Option<String>,
    #[serde(default)]
    requires_identification: Option<bool>,
    #[serde(default)]
    operating_countries: Vec<String>,
    #[serde(default)]
    requests: MddrRequests,
}

#[derive(Deserialize, Default)]
struct MddrRequests {
    #[serde(default)]
    email: Option<String>,
    #[serde(default)]
    url: Option<String>,
    #[serde(default)]
    note: Option<String>,
}

/// Records from My Data Done Right: a JSON array of organisations as the
/// site's own interface gives them, or its paged answer with `results`.
pub fn from_mddr_json(bytes: &[u8]) -> Result<(Vec<Company>, Converted), String> {
    let value: serde_json::Value = serde_json::from_slice(bytes).map_err(|e| format!("not a My Data Done Right list: {e}"))?;
    let items = match value {
        serde_json::Value::Array(items) => items,
        serde_json::Value::Object(mut map) => match map.remove("results") {
            Some(serde_json::Value::Array(items)) => items,
            _ => return Err("not a My Data Done Right list: no organisations in it".to_string()),
        },
        _ => return Err("not a My Data Done Right list".to_string()),
    };
    let mut report = Converted::default();
    let mut seen = std::collections::HashSet::new();
    let mut out = Vec::new();
    for item in items {
        let Ok(org) = serde_json::from_value::<MddrOrganisation>(item) else { continue };
        let slug = format!("nl-mddr-{}", org.id);
        if !seen.insert(slug.clone()) {
            report.duplicates += 1;
            continue;
        }
        let trim = |t: Option<String>| t.map(|t| t.trim().to_string()).filter(|t| !t.is_empty());
        let Some(name) = trim(org.display_name).or_else(|| trim(org.legal_name.clone())) else { continue };
        let email = trim(org.requests.email).filter(|e| e.contains('@'));
        let webform = trim(org.requests.url).filter(|u| u.starts_with("http"));
        let postal = trim(org.postal_address);
        if email.is_none() && webform.is_none() && postal.is_none() {
            report.without_contact += 1;
            continue;
        }
        let mut countries: Vec<String> = org.operating_countries.iter().map(|c| c.trim().to_lowercase()).filter(|c| c.len() == 2).collect();
        if countries.is_empty() {
            countries.push("nl".to_string());
        }
        let medium = if email.is_none() && webform.is_some() { Some("webform") } else { None };
        // A body only in the Netherlands is written to in Dutch.
        let language = (countries == ["nl"]).then_some("nl");
        let record = serde_json::json!({
            "slug": slug,
            "name": name,
            "request-language": language,
            "address": postal.unwrap_or_default(),
            "email": email,
            "webform": webform,
            "web": trim(org.url).filter(|u| u.starts_with("http")),
            "relevant-countries": countries,
            "needs-id-document": org.requires_identification.unwrap_or(false),
            "suggested-transport-medium": medium,
            "comments": trim(org.requests.note).into_iter().collect::<Vec<_>>(),
        });
        match serde_json::from_value::<Company>(record).map_err(|e| e.to_string()).and_then(companies::check_record) {
            Ok(company) => {
                out.push(company);
                report.kept += 1;
            }
            Err(_) => report.without_contact += 1,
        }
    }
    Ok((out, report))
}

#[cfg(test)]
mod tests {
    use super::*;
    use crate::companies::{Directory, RecordNote};

    const CNIL_HEADER: &str = "\u{feff}SIREN organisme désignant;Nom organisme désignant;Secteur activité organisme désignant;Code NAF organisme désignant;Adresse postale organisme désignant;Code postal organisme désignant;Ville organisme désignant;Pays organisme désignant;Type de DPO;Date de la désignation;SIREN organisme désigné;Nom organisme désigné;Secteur activité organisme désigné;Code NAF organisme désigné;Adresse postale organisme désigné;Code postal organisme désigné;Ville organisme désigné;Pays organisme désigné;Moyen contact DPO email;Moyen contact DPO url;Moyen contact DPO téléphone;Moyen contact DPO adresse postale;Moyen contact DPO code postal;Moyen contact DPO ville;Moyen contact DPO pays;Moyen contact DPO autre\r\n";

    /// Made-up organisations in the CNIL file's layout.
    fn cnil_sample() -> String {
        let rows = [
            // role address, kept with it
            r#""111111111";"FROMAGERIE EXEMPLE";"G";"4729Z";"1 RUE DU LAIT";"75001";"PARIS";"FRANCE";"Personne physique";"25/05/2018";"";"";"";"";"";"";"";"";"dpo@fromagerie.example";"";"0100000000";"A l'attention de Mme Exemple 1 rue du Lait";"75001";"PARIS";"France";"""#,
            // personal address, contact page: kept with the page only
            r#""222222222";"BOULANGERIE TEST";"G";"1071C";"2 AVENUE DU PAIN";"69001";"LYON";"France";"Personne physique";"01/06/2018";"";"";"";"";"";"";"";"";"marie.dupont@boulangerie.example";"https://boulangerie.example/contact";"";"";"";"";"";"""#,
            // personal address, no page: left out
            r#""333333333";"CABINET MARTIN";"M";"6910Z";"3 PLACE DU DROIT";"33000";"BORDEAUX";"France";"Personne physique";"01/06/2018";"";"";"";"";"";"";"";"";"jean.martin@cabinet.example";"";"";"";"";"";"";"""#,
            // the same organisation again: counted as a duplicate
            r#""111111111";"FROMAGERIE EXEMPLE";"G";"4729Z";"1 RUE DU LAIT";"75001";"PARIS";"FRANCE";"Personne morale";"25/05/2019";"";"";"";"";"";"";"";"";"rgpd@fromagerie.example";"";"";"";"";"";"";"""#,
            // another body with the same external officer's address: kept
            r#""444444444";"COMMUNE D'EXEMPLE";"O";"8411Z";"MAIRIE";"75002";"PARIS";"France";"Personne morale";"01/06/2018";"";"";"";"";"";"";"";"";"dpo@fromagerie.example";"";"";"";"";"";"";"""#,
            // no SIREN, a quote and a line break inside a field
            "\"\";\"SOCIÉTÉ \"\"ÉTRANGÈRE\"\"\";\"J\";\"\";\"10 MAIN STREET\nSUITE 5\";\"\";\"DUBLIN\";\"Irlande\";\"Personne morale\";\"01/01/2020\";\"\";\"\";\"\";\"\";\"\";\"\";\"\";\"\";\"privacy@etrangere.example\";\"\";\"\";\"\";\"\";\"\";\"\";\"\"",
        ];
        format!("{CNIL_HEADER}{}\r\n", rows.join("\r\n"))
    }

    /// A stand-in web server on this machine: answers each path with its
    /// body (404 for others) and notes the paths asked for.
    fn serve(pages: Vec<(String, Vec<u8>)>) -> (String, std::sync::Arc<std::sync::Mutex<Vec<String>>>) {
        use std::io::{BufRead, BufReader, Write};
        let listener = std::net::TcpListener::bind(("127.0.0.1", 0)).unwrap();
        let base = format!("http://127.0.0.1:{}", listener.local_addr().unwrap().port());
        let log = std::sync::Arc::new(std::sync::Mutex::new(Vec::new()));
        let seen = log.clone();
        std::thread::spawn(move || {
            for stream in listener.incoming().flatten() {
                let mut reader = BufReader::new(stream.try_clone().unwrap());
                let mut first = String::new();
                reader.read_line(&mut first).unwrap();
                loop {
                    let mut line = String::new();
                    if reader.read_line(&mut line).unwrap_or(0) == 0 || line == "\r\n" {
                        break;
                    }
                }
                let target = first.split(' ').nth(1).unwrap_or("").to_string();
                seen.lock().unwrap().push(target.clone());
                let mut out = stream;
                match pages.iter().find(|(path, _)| *path == target) {
                    Some((_, body)) => {
                        write!(out, "HTTP/1.1 200 OK\r\nContent-Length: {}\r\nConnection: close\r\n\r\n", body.len()).unwrap();
                        out.write_all(body).unwrap();
                    }
                    None => write!(out, "HTTP/1.1 404 Not Found\r\nContent-Length: 0\r\nConnection: close\r\n\r\n").unwrap(),
                }
            }
        });
        (base, log)
    }

    fn sha1_hex(bytes: &[u8]) -> String {
        ring::digest::digest(&ring::digest::SHA1_FOR_LEGACY_USE_ONLY, bytes).as_ref().iter().map(|b| format!("{b:02x}")).collect()
    }

    #[test]
    fn the_cnil_list_is_downloaded_from_the_file_its_description_names_and_checked() {
        let root = std::env::temp_dir().join(format!("setaright-extra-dl-{}", std::process::id()));
        let _ = std::fs::remove_dir_all(&root);
        let directory = root.join("companies");
        let csv = cnil_sample().into_bytes();
        let describe = |base: &str, sum: &str, size: usize| {
            serde_json::to_vec(&serde_json::json!({ "resources": [
                { "title": "opencnil-organismes-avec-dpo.xlsx", "format": "xlsx", "url": format!("{base}/x.xlsx") },
                { "title": "opencnil-organismes-avec-dpo.csv", "format": "csv", "url": format!("{base}/list.csv"),
                  "filesize": size, "last_modified": "2026-11-02T16:11:17.150000+00:00", "checksum": { "type": "sha1", "value": sum } }
            ]}))
            .unwrap()
        };
        // One server holds the file; the other describes it, as data.gouv.fr does.
        let (base, log) = serve(vec![("/list.csv".into(), csv.clone())]);
        let (base2, log2) = serve(vec![
            ("/dataset".into(), describe(&base, &sha1_hex(&csv), csv.len())),
            ("/bad".into(), describe(&base, "0000000000000000000000000000000000000000", csv.len())),
        ]);
        let endpoints = |path: &str| Endpoints {
            cnil_dataset: format!("{base2}{path}"),
            mddr_organisations: String::new(),
            pause: std::time::Duration::ZERO,
        };

        // A wrong checksum keeps nothing.
        let error = download(&directory, List::Cnil, &endpoints("/bad"), false, None).unwrap_err();
        assert!(error.contains("checksum"), "{error}");
        assert!(stored(&directory).is_empty());

        let report = download(&directory, List::Cnil, &endpoints("/dataset"), false, None).unwrap();
        assert_eq!(report.kept, 4);
        assert_eq!(stored(&directory)[0].source, List::Cnil.source_line("2026-11-02"), "the date data.gouv.fr gives");
        assert!(log.lock().unwrap().iter().all(|p| p == "/list.csv"), "only the CSV, not the other file");
        assert_eq!(log2.lock().unwrap().len(), 2);

        // The guard: a remote address needs the switch.
        let remote = Endpoints { cnil_dataset: "https://www.data.gouv.fr/api/1/datasets/x/".into(), ..endpoints("") };
        assert!(download(&directory, List::Cnil, &remote, false, None).unwrap_err().contains("--allow-remote-host"));
        let _ = std::fs::remove_dir_all(root);
    }

    #[test]
    fn the_mddr_list_is_fetched_page_by_page() {
        let root = std::env::temp_dir().join(format!("setaright-extra-mddr-{}", std::process::id()));
        let _ = std::fs::remove_dir_all(&root);
        let directory = root.join("companies");
        let org = |id: u64| serde_json::json!({ "id": id, "display_name": format!("Org {id}"), "postal_address": "Straat 1", "operating_countries": ["NL"], "requests": { "email": format!("privacy@org{id}.example") } });
        let page = |ids: std::ops::Range<u64>| {
            serde_json::to_vec(&serde_json::json!({ "count": 501, "results": ids.map(org).collect::<Vec<_>>() })).unwrap()
        };
        let (base, log) = serve(vec![
            ("/orgs?region=nl&q=&limit=500&offset=0".into(), page(0..500)),
            ("/orgs?region=nl&q=&limit=500&offset=500".into(), page(500..501)),
        ]);
        let endpoints =
            Endpoints { cnil_dataset: String::new(), mddr_organisations: format!("{base}/orgs"), pause: std::time::Duration::ZERO };
        let report = download(&directory, List::Mddr, &endpoints, false, None).unwrap();
        assert_eq!(report.kept, 501);
        assert_eq!(log.lock().unwrap().len(), 2, "two pages, then stop");
        assert_eq!(stored(&directory)[0].records, 501);
        let _ = std::fs::remove_dir_all(root);
    }

    #[test]
    fn the_notices_name_the_software_and_data_that_need_it() {
        let notices = crate::NOTICES;
        for part in [
            "rusqlite ",
            "tauri ",
            "rustls ",
            "sqlcipher-src ",
            "openssl-src ",
            "Thunderbird ISPDB",
            "Licence Ouverte 2.0",
            "My Data Done Right",
            "Datenanfragen.de letter templates",
        ] {
            assert!(notices.contains(part), "{part}");
        }
        assert!(notices.contains("Apache License") && notices.contains("Permission is hereby granted, free of charge"));
    }

    #[test]
    fn an_old_cnil_list_is_marked_as_maybe_out_of_date() {
        let day = |y, m, d| chrono::NaiveDate::from_ymd_opt(y, m, d).unwrap();
        let cnil = List::Cnil.source_line("2026-11-02");
        assert_eq!(list_date(&cnil), Some(day(2026, 11, 2)));
        assert!(!maybe_newer(List::Cnil, &cnil, day(2026, 12, 7)), "35 days: not yet");
        assert!(maybe_newer(List::Cnil, &cnil, day(2026, 12, 8)));
        assert!(!maybe_newer(List::Mddr, &List::Mddr.source_line("2026-01-01"), day(2026, 12, 8)), "only the monthly list");
    }

    #[test]
    fn role_addresses_are_told_from_people() {
        for a in [
            "dpo@x.fr",
            "DPO.Notaires@x.fr",
            "rgpd-clients@x.fr",
            "donneespersonnelles@x.fr",
            "contact@x.fr",
            "cil@x.fr",
            "delegue.protection@x.fr",
            "dpd.demandes@x.fr",
            "privacy@x.com",
        ] {
            assert!(is_role_address(a), "{a}");
        }
        for a in [
            "marie.dupont@x.fr",
            "cecile.delay@x.fr",
            "j.martin@x.fr",
            "botteau.eric@x.fr",
            "emeric@x.fr",
            "nathaliejourdanpro@x.fr",
            "not-an-address",
        ] {
            assert!(!is_role_address(a), "{a}");
        }
    }

    #[test]
    fn the_cnil_list_keeps_organisations_with_role_addresses_or_pages_only() {
        let (records, report) = from_cnil_csv(cnil_sample().as_bytes()).unwrap();
        assert_eq!(report, Converted { kept: 4, without_contact: 1, personal_addresses_dropped: 2, duplicates: 1 });
        let fromagerie = &records[0];
        assert_eq!(fromagerie.slug, "fr-cnil-111111111");
        assert_eq!(fromagerie.email.as_deref(), Some("dpo@fromagerie.example"));
        assert_eq!(fromagerie.relevant_countries, vec!["fr"]);
        // The organisation's own address, not the officer's (which named a person).
        assert!(
            fromagerie
                .address
                .starts_with("Délégué(e) à la protection des données\nFROMAGERIE EXEMPLE\n1 RUE DU LAIT\n75001 PARIS\nFrance")
        );
        assert!(!fromagerie.address.contains("Mme"));
        let boulangerie = &records[1];
        assert_eq!(boulangerie.email, None, "a person's address is left out");
        assert_eq!(boulangerie.webform.as_deref(), Some("https://boulangerie.example/contact"));
        assert_eq!(boulangerie.suggested_medium(), "webform");
        let foreign = &records[3];
        assert!(foreign.slug.starts_with("fr-cnil-x"));
        assert_eq!(foreign.name, "SOCIÉTÉ \"ÉTRANGÈRE\"");
        assert!(foreign.address.contains("10 MAIN STREET\nSUITE 5"));
        assert!(foreign.address.ends_with("DUBLIN\nIrlande"));
        // No phone number anywhere.
        assert!(records.iter().all(|r| !r.summary().contains("0100000000")));
    }

    #[test]
    fn the_mddr_list_is_read_from_the_paged_answer() {
        let page = serde_json::json!({ "count": 3, "results": [
            { "id": 7, "display_name": "Voorbeeld Winkel ", "legal_name": "Voorbeeld B.V.", "url": "https://winkel.example",
              "postal_address": "Postbus 1\n1000 AA AMSTERDAM\nNETHERLANDS", "requires_identification": true,
              "operating_countries": ["NL", "BE"], "requests": { "email": "privacy@winkel.example", "note": "Stuur een kopie van uw klantnummer.", "access": {} } },
            { "id": 8, "display_name": "Alleen Post", "postal_address": "Straat 2\n2000 BB HAARLEM", "operating_countries": [], "requests": {} },
            { "id": 9, "display_name": "Niets", "requests": {} }
        ]});
        let (records, report) = from_mddr_json(&serde_json::to_vec(&page).unwrap()).unwrap();
        assert_eq!(report.kept, 2);
        assert_eq!(report.without_contact, 1);
        let shop = &records[0];
        assert_eq!((shop.slug.as_str(), shop.name.as_str()), ("nl-mddr-7", "Voorbeeld Winkel"));
        assert_eq!(shop.relevant_countries, vec!["nl", "be"]);
        assert!(shop.needs_id_document);
        assert_eq!(shop.comments, vec!["Stuur een kopie van uw klantnummer."]);
        // The list's name is set when the list is kept (`add`).
        let mut post = records[1].clone();
        post.source = Some(List::Mddr.source_line("2026-11-12"));
        assert_eq!(post.relevant_countries, vec!["nl"]);
        assert_eq!(post.request_language.as_deref(), Some("nl"), "Dutch letters for a Dutch body");
        assert_eq!(shop.request_language, None, "several countries: the person chooses");
        assert_eq!(post.suggested_medium(), "letter");
        // A list that gives only a postal address does not claim the company wants letters.
        assert!(!post.record_notes().iter().any(|n| matches!(n, RecordNote::OtherMedium(_))));
    }

    #[test]
    fn lists_join_the_directory_marked_and_never_over_a_checked_record() {
        let root = std::env::temp_dir().join(format!("setaright-extra-{}", std::process::id()));
        let _ = std::fs::remove_dir_all(&root);
        let directory = root.join("companies");
        std::fs::create_dir_all(&directory).unwrap();
        // A Datenanfragen.de record with the same e-mail address as one CNIL entry.
        std::fs::write(
            directory.join("fromagerie.json"),
            r#"{"slug":"fromagerie","name":"Fromagerie Exemple SA","email":"dpo@fromagerie.example","relevant-countries":["fr"]}"#,
        )
        .unwrap();
        let file = root.join("cnil.csv");
        std::fs::write(&file, cnil_sample()).unwrap();
        assert!(add(&directory, List::Cnil, &file, "").is_err(), "the list's date is needed");
        let report = add(&directory, List::Cnil, &file, "2026-11-02").unwrap();
        assert_eq!(report.kept, 4);
        assert_eq!(stored(&directory), vec![Stored { id: "fr-cnil".into(), source: List::Cnil.source_line("2026-11-02"), records: 4 }]);

        let dir = Directory::load(&directory).unwrap();
        assert_eq!(dir.len(), 3, "the checked record plus two from the list; both with the checked record's address are left out");
        assert!(dir.get("fr-cnil-111111111").is_none());
        assert!(dir.get("fr-cnil-444444444").is_none());
        let boulangerie = dir.get("fr-cnil-222222222").unwrap();
        let note = &boulangerie.record_notes()[0];
        assert_eq!(note, &RecordNote::FromList(List::Cnil.source_line("2026-11-02")));
        assert!(note.english().contains("Licence Ouverte 2.0, version of 2026-11-02. Not checked by Setaright."));
        // Searching finds it only for France (or with all countries).
        assert_eq!(dir.find_in("boulangerie", &["fr".into()], 5).len(), 1);
        assert!(dir.find_in("boulangerie", &["de".into()], 5).is_empty());
        // Updates of the Datenanfragen.de directory never see the lists.
        assert_eq!(Directory::load_base(&directory).unwrap().len(), 1);

        // Without the checked record, bodies that share one officer's address all stay.
        std::fs::remove_file(directory.join("fromagerie.json")).unwrap();
        let dir = Directory::load(&directory).unwrap();
        assert_eq!(dir.len(), 4);
        assert!(dir.get("fr-cnil-111111111").is_some() && dir.get("fr-cnil-444444444").is_some());

        // A correction of a list record starts from the list record.
        let changed = companies::save_own(
            &directory,
            "fr-cnil-222222222",
            &companies::OwnChange { email: Some("rgpd@boulangerie.example".into()), ..Default::default() },
        )
        .unwrap();
        assert_eq!(changed.name, "BOULANGERIE TEST");
        assert_eq!(changed.webform.as_deref(), Some("https://boulangerie.example/contact"));
        assert!(Directory::load(&directory).unwrap().get("fr-cnil-222222222").unwrap().own);

        assert!(remove(&directory, List::Cnil).unwrap());
        assert!(!remove(&directory, List::Cnil).unwrap());
        assert!(stored(&directory).is_empty());
        let _ = std::fs::remove_dir_all(root);
    }
}
