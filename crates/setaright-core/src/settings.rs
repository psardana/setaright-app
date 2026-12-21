// SPDX-License-Identifier: GPL-3.0-or-later
//! The person's choices: language of the screens, countries, local AI,
//! how often to look for new mail. Kept in the local store.

use crate::store::Store;

/// The 24 official languages of the EU, as ISO 639-1 codes.
pub const LANGUAGES: [&str; 24] = [
    "bg", "cs", "da", "de", "el", "en", "es", "et", "fi", "fr", "ga", "hr", "hu", "it", "lt", "lv", "mt", "nl", "pl", "pt", "ro", "sk",
    "sl", "sv",
];

/// The EU, the other EEA countries, Switzerland and the United Kingdom, as
/// ISO 3166-1 alpha-2 codes in lower case (as the company directory uses).
pub const COUNTRIES: [&str; 32] = [
    "at", "be", "bg", "cy", "cz", "de", "dk", "ee", "es", "fi", "fr", "gr", "hr", "hu", "ie", "it", "lt", "lu", "lv", "mt", "nl", "pl",
    "pt", "ro", "se", "si", "sk", "is", "li", "no", "ch", "gb",
];

/// The screens' language when none of the system's languages is one of ours.
pub const FALLBACK_LANGUAGE: &str = "en";

/// The first of `locales` (the system's preferred languages, best first,
/// written like `de-DE`, `pt_BR.UTF-8` or `sv`) that is one of the 24
/// languages, else English.
pub fn language_from_locales<I, S>(locales: I) -> String
where
    I: IntoIterator<Item = S>,
    S: AsRef<str>,
{
    locales
        .into_iter()
        .flat_map(|list| list.as_ref().split(':').map(str::to_string).collect::<Vec<_>>())
        .find_map(|tag| {
            let code = tag.trim().split(['-', '_', '.', '@']).next().unwrap_or("").to_ascii_lowercase();
            LANGUAGES.contains(&code.as_str()).then_some(code)
        })
        .unwrap_or_else(|| FALLBACK_LANGUAGE.to_string())
}

/// The screens' language taken from the computer's own language settings.
pub fn system_language() -> String {
    language_from_locales(sys_locale::get_locales())
}

/// The country each of the 24 languages is mainly spoken in, for the
/// countries' default when the system names no region of ours. English:
/// Ireland, the EU country where it is an official language.
const LANGUAGE_COUNTRY: [(&str, &str); 24] = [
    ("bg", "bg"),
    ("cs", "cz"),
    ("da", "dk"),
    ("de", "de"),
    ("el", "gr"),
    ("en", "ie"),
    ("es", "es"),
    ("et", "ee"),
    ("fi", "fi"),
    ("fr", "fr"),
    ("ga", "ie"),
    ("hr", "hr"),
    ("hu", "hu"),
    ("it", "it"),
    ("lt", "lt"),
    ("lv", "lv"),
    ("mt", "mt"),
    ("nl", "nl"),
    ("pl", "pl"),
    ("pt", "pt"),
    ("ro", "ro"),
    ("sk", "sk"),
    ("sl", "si"),
    ("sv", "se"),
];

/// The country the company directory starts with: the region of the first
/// of `locales` that names one of the countries (`de-AT`, `fr_BE.UTF-8`),
/// else the country of `language`.
pub fn country_from_locales<I, S>(locales: I, language: &str) -> String
where
    I: IntoIterator<Item = S>,
    S: AsRef<str>,
{
    locales
        .into_iter()
        .flat_map(|list| list.as_ref().split(':').map(str::to_string).collect::<Vec<_>>())
        .find_map(|tag| {
            let tag = tag.trim().split(['.', '@']).next().unwrap_or("").to_string();
            // The region is the two-letter part after the language ("de-AT",
            // "sr-Latn-RS" has a script in between).
            let region = tag.split(['-', '_']).skip(1).find(|part| part.len() == 2)?.to_ascii_lowercase();
            let region = if region == "uk" { "gb".to_string() } else { region };
            COUNTRIES.contains(&region.as_str()).then_some(region)
        })
        .unwrap_or_else(|| LANGUAGE_COUNTRY.iter().find(|(l, _)| *l == language).map_or("ie", |(_, c)| c).to_string())
}

/// The country the directory starts with, from the computer's own settings.
pub fn system_country(language: &str) -> String {
    country_from_locales(sys_locale::get_locales(), language)
}

#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub enum MailCheck {
    /// Only when the person asks.
    OnRequest,
    /// When the app opens and every 6 hours while it is open.
    Every6Hours,
}

impl MailCheck {
    pub fn as_str(self) -> &'static str {
        match self {
            MailCheck::OnRequest => "on-request",
            MailCheck::Every6Hours => "every-6-hours",
        }
    }

    pub fn parse(text: &str) -> Option<MailCheck> {
        match text {
            "on-request" => Some(MailCheck::OnRequest),
            "every-6-hours" => Some(MailCheck::Every6Hours),
            _ => None,
        }
    }

    /// Whether the app should check mail on its own now. With "every 6
    /// hours": when nothing was checked since the app opened, and then once
    /// 6 hours have passed by the clock since the last check, so a computer
    /// that slept catches up when it wakes. Never with "on request".
    /// Checking only reads mail; nothing is ever sent on a timer.
    pub fn is_due(self, last: Option<chrono::DateTime<chrono::Utc>>, now: chrono::DateTime<chrono::Utc>) -> bool {
        match (self, last) {
            (MailCheck::OnRequest, _) => false,
            (MailCheck::Every6Hours, None) => true,
            (MailCheck::Every6Hours, Some(last)) => now - last >= chrono::Duration::hours(6),
        }
    }
}

#[derive(Debug, Clone, PartialEq, Eq)]
pub struct Settings {
    /// Language of the screens.
    pub language: String,
    /// Where the person lives first, then other countries with accounts.
    pub countries: Vec<String>,
    /// Local AI: `None` until the person has chosen; `Some(false)` means
    /// the fixed rules only, and no model is started.
    pub local_ai: Option<bool>,
    /// The model file, when local AI is on.
    pub model_file: Option<String>,
    pub mail_check: MailCheck,
    /// Whether to ask GitHub for the newest release on its own.
    pub update_check: crate::update_check::UpdateCheck,
}

impl Default for Settings {
    fn default() -> Settings {
        Settings {
            language: FALLBACK_LANGUAGE.to_string(),
            countries: vec!["ie".to_string()],
            local_ai: None,
            model_file: None,
            mail_check: MailCheck::OnRequest,
            update_check: crate::update_check::UpdateCheck::OnRequest,
        }
    }
}

/// The keys a person can set, with what they take.
pub const KEYS: [(&str, &str); 6] = [
    ("language", "one of the 24 EU languages, e.g. de, en, fr"),
    ("countries", "country codes separated by commas, the one you live in first, e.g. de,at,nl"),
    ("local-ai", "on or off"),
    ("model", "path to the model file (.gguf) for local AI"),
    ("mail-check", "on-request or every-6-hours"),
    ("update-check", "on-request or weekly (asks GitHub for the newest release's version number)"),
];

impl Settings {
    pub fn load(store: &Store) -> Result<Settings, String> {
        // A language the person chose always wins; until then the system's.
        let language = match store.setting("language")? {
            Some(v) => v,
            None => system_language(),
        };
        // Countries the person chose win too; until then the system's region,
        // else the language's country.
        let countries = match store.setting("countries")? {
            Some(v) => v.split(',').filter(|c| !c.is_empty()).map(str::to_string).collect(),
            None => vec![system_country(&language)],
        };
        let mut settings = Settings { language, countries, ..Settings::default() };
        settings.local_ai = store.setting("local-ai")?.map(|v| v == "on");
        settings.model_file = store.setting("model")?.filter(|v| !v.is_empty());
        if let Some(v) = store.setting("mail-check")? {
            settings.mail_check = MailCheck::parse(&v).unwrap_or(MailCheck::OnRequest);
        }
        if let Some(v) = store.setting("update-check")? {
            settings.update_check = crate::update_check::UpdateCheck::parse(&v).unwrap_or(crate::update_check::UpdateCheck::OnRequest);
        }
        Ok(settings)
    }

    /// Checks and stores one setting. Returns the value as stored.
    pub fn set(store: &Store, key: &str, value: &str) -> Result<String, String> {
        let value = value.trim();
        let stored = match key {
            "language" => {
                let code = value.to_ascii_lowercase();
                if !LANGUAGES.contains(&code.as_str()) {
                    return Err(format!("`{value}` is not one of the 24 EU languages: {}", LANGUAGES.join(", ")));
                }
                code
            }
            "countries" => {
                let mut list: Vec<String> = Vec::new();
                for code in value.split(',').map(|c| c.trim().to_ascii_lowercase()).filter(|c| !c.is_empty()) {
                    if !COUNTRIES.contains(&code.as_str()) {
                        return Err(format!("`{code}` is not one of the countries: {}", COUNTRIES.join(", ")));
                    }
                    if !list.contains(&code) {
                        list.push(code);
                    }
                }
                if list.is_empty() {
                    return Err("give at least the country you live in".to_string());
                }
                list.join(",")
            }
            "local-ai" => match value {
                "on" | "off" => value.to_string(),
                _ => return Err("local-ai is `on` or `off`".to_string()),
            },
            "model" => {
                if !value.is_empty() && !std::path::Path::new(value).is_file() {
                    return Err(format!("no file at {value}"));
                }
                value.to_string()
            }
            "mail-check" => {
                MailCheck::parse(value).ok_or_else(|| "mail-check is `on-request` or `every-6-hours`".to_string())?.as_str().to_string()
            }
            "update-check" => crate::update_check::UpdateCheck::parse(value)
                .ok_or_else(|| "update-check is `on-request` or `weekly`".to_string())?
                .as_str()
                .to_string(),
            _ => {
                let known: Vec<&str> = KEYS.iter().map(|(k, _)| *k).collect();
                return Err(format!("unknown setting `{key}`; the settings are: {}", known.join(", ")));
            }
        };
        store.set_setting(key, &stored)?;
        Ok(stored)
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn mail_is_checked_on_opening_and_every_six_hours_only_when_chosen() {
        let at = |h: i64, m: i64| chrono::DateTime::<chrono::Utc>::from_timestamp(1_800_000_000 + h * 3600 + m * 60, 0).unwrap();
        assert!(!MailCheck::OnRequest.is_due(None, at(0, 0)));
        assert!(!MailCheck::OnRequest.is_due(Some(at(0, 0)), at(100, 0)));
        assert!(MailCheck::Every6Hours.is_due(None, at(0, 0)), "on opening");
        assert!(!MailCheck::Every6Hours.is_due(Some(at(0, 0)), at(5, 59)));
        assert!(MailCheck::Every6Hours.is_due(Some(at(0, 0)), at(6, 0)));
        assert!(MailCheck::Every6Hours.is_due(Some(at(0, 0)), at(30, 0)), "after a night asleep");
        // A clock set back does not start a check.
        assert!(!MailCheck::Every6Hours.is_due(Some(at(6, 0)), at(1, 0)));
    }

    #[test]
    fn a_fresh_install_speaks_the_systems_language_or_english() {
        let pick = |locales: &[&str]| language_from_locales(locales.iter().copied());
        assert_eq!(pick(&["fr-FR"]), "fr");
        assert_eq!(pick(&["pt_BR.UTF-8"]), "pt");
        assert_eq!(pick(&["sv_SE@euro"]), "sv");
        assert_eq!(pick(&["EN-us"]), "en");
        assert_eq!(pick(&["ga"]), "ga");
        // The first of the person's languages that the app has.
        assert_eq!(pick(&["nb-NO", "de-DE", "en-GB"]), "de");
        assert_eq!(pick(&["uk:pl:en"]), "pl", "LANGUAGE lists several, separated by colons");
        // Nothing the app has: English, never German.
        assert_eq!(pick(&["ja-JP", "tr-TR"]), "en");
        assert_eq!(pick(&["C"]), "en");
        assert_eq!(pick(&["POSIX", ""]), "en");
        assert_eq!(pick(&[]), "en");
    }

    #[test]
    fn a_fresh_install_starts_with_the_systems_region_or_the_languages_country() {
        let pick = |locales: &[&str], language: &str| country_from_locales(locales.iter().copied(), language);
        assert_eq!(pick(&["en-DE", "de-DE"], "en"), "de", "macOS: language plus region");
        assert_eq!(pick(&["de_AT.UTF-8"], "de"), "at");
        assert_eq!(pick(&["fr-BE"], "fr"), "be");
        assert_eq!(pick(&["nb-NO"], "en"), "no");
        assert_eq!(pick(&["sr-Latn-RS", "hr-HR"], "hr"), "hr", "a script before the region; Serbia is not one of ours");
        assert_eq!(pick(&["en-UK"], "en"), "gb");
        // No region of ours: the language's country.
        assert_eq!(pick(&["en-US"], "en"), "ie");
        assert_eq!(pick(&["sv"], "sv"), "se");
        assert_eq!(pick(&["C"], "de"), "de");
        assert_eq!(pick(&[], "sl"), "si");
        assert_eq!(pick(&[], "xx"), "ie");
        for (language, country) in LANGUAGE_COUNTRY {
            assert!(LANGUAGES.contains(&language) && COUNTRIES.contains(&country), "{language} {country}");
        }
        // Chosen countries win.
        let store = Store::in_memory();
        Settings::set(&store, "countries", "nl,be").unwrap();
        assert_eq!(Settings::load(&store).unwrap().countries, ["nl", "be"]);
    }

    #[test]
    fn a_chosen_language_wins_over_the_systems() {
        let store = Store::in_memory();
        for code in ["de", "en", "mt"] {
            Settings::set(&store, "language", code).unwrap();
            assert_eq!(Settings::load(&store).unwrap().language, code);
        }
    }

    #[test]
    fn settings_are_checked_and_kept() {
        let store = Store::in_memory();
        let fresh = Settings::load(&store).unwrap();
        assert_eq!(
            fresh,
            Settings { language: system_language(), countries: vec![system_country(&system_language())], ..Settings::default() }
        );
        assert!(COUNTRIES.contains(&fresh.countries[0].as_str()));
        assert!(LANGUAGES.contains(&fresh.language.as_str()));
        assert_eq!(Settings::set(&store, "language", "FR").unwrap(), "fr");
        assert!(Settings::set(&store, "language", "xx").is_err());
        assert_eq!(Settings::set(&store, "countries", "de, at,de,nl").unwrap(), "de,at,nl");
        assert!(Settings::set(&store, "countries", "de,us").is_err());
        assert!(Settings::set(&store, "countries", " ").is_err());
        assert_eq!(Settings::set(&store, "local-ai", "off").unwrap(), "off");
        assert!(Settings::set(&store, "local-ai", "maybe").is_err());
        assert!(Settings::set(&store, "model", "/no/such/file.gguf").is_err());
        assert_eq!(Settings::set(&store, "mail-check", "every-6-hours").unwrap(), "every-6-hours");
        assert!(Settings::set(&store, "colour", "blue").is_err());
        assert_eq!(Settings::set(&store, "update-check", "weekly").unwrap(), "weekly");
        assert!(Settings::set(&store, "update-check", "daily").is_err());
        let s = Settings::load(&store).unwrap();
        assert_eq!(s.language, "fr");
        assert_eq!(s.countries, ["de", "at", "nl"]);
        assert_eq!(s.local_ai, Some(false));
        assert_eq!(s.mail_check, MailCheck::Every6Hours);
        // Your details: checked kinds, no duplicates, e-mails must look like one.
        let id = store.add_profile_item("email", "erika1987@hotmail.de", "old account, no access").unwrap();
        store.add_profile_item("name", "Erika Beispiel", "birth name").unwrap();
        assert!(store.add_profile_item("email", "ERIKA1987@hotmail.de", "").is_err());
        assert!(store.add_profile_item("email", "not an address", "").is_err());
        assert!(store.add_profile_item("shoe-size", "42", "").is_err());
        assert!(store.add_profile_item("phone", "  ", "").is_err());
        assert_eq!(store.profile().unwrap().len(), 2);
        store.remove_profile_item(id).unwrap();
        assert_eq!(store.profile().unwrap().len(), 1);
        // Every country here is one the company directory knows.
        assert_eq!(COUNTRIES.len(), 32);
        assert_eq!(LANGUAGES.len(), 24);
    }
}
