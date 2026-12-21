// SPDX-License-Identifier: GPL-3.0-or-later
//! Texts on the screens, in the person's language, from Fluent files
//! (`locales/*.ftl`, Project Fluent's format, which handles plurals and
//! grammar per language). All 24 official EU languages; German and English
//! by hand, the other 22 translated by machine and marked as not yet
//! reviewed (backlog A3). A message missing in a language falls
//! back to English, then to its ID, so a gap shows up instead of
//! breaking the screen.
//!
//! Letter texts are not here: they are the fixed templates in
//! `templates/`, which need a lawyer's review per language.

pub use fluent_bundle::FluentValue;
use fluent_bundle::{FluentArgs, FluentBundle, FluentResource};

/// The language files built into the program: code and content.
/// English first: it is the fallback. German and English are written by
/// hand; the other 22 were translated by machine (see `REVIEWED`).
pub const FILES: [(&str, &str); 24] = [
    ("en", include_str!("../locales/en.ftl")),
    ("de", include_str!("../locales/de.ftl")),
    ("bg", include_str!("../locales/bg.ftl")),
    ("cs", include_str!("../locales/cs.ftl")),
    ("da", include_str!("../locales/da.ftl")),
    ("el", include_str!("../locales/el.ftl")),
    ("es", include_str!("../locales/es.ftl")),
    ("et", include_str!("../locales/et.ftl")),
    ("fi", include_str!("../locales/fi.ftl")),
    ("fr", include_str!("../locales/fr.ftl")),
    ("ga", include_str!("../locales/ga.ftl")),
    ("hr", include_str!("../locales/hr.ftl")),
    ("hu", include_str!("../locales/hu.ftl")),
    ("it", include_str!("../locales/it.ftl")),
    ("lt", include_str!("../locales/lt.ftl")),
    ("lv", include_str!("../locales/lv.ftl")),
    ("mt", include_str!("../locales/mt.ftl")),
    ("nl", include_str!("../locales/nl.ftl")),
    ("pl", include_str!("../locales/pl.ftl")),
    ("pt", include_str!("../locales/pt.ftl")),
    ("ro", include_str!("../locales/ro.ftl")),
    ("sk", include_str!("../locales/sk.ftl")),
    ("sl", include_str!("../locales/sl.ftl")),
    ("sv", include_str!("../locales/sv.ftl")),
];

pub struct Texts {
    chosen: Option<FluentBundle<FluentResource>>,
    english: FluentBundle<FluentResource>,
}

fn bundle(code: &str, source: &str) -> Result<FluentBundle<FluentResource>, String> {
    let resource = FluentResource::try_new(source.to_string()).map_err(|(_, errors)| format!("{code}.ftl: {errors:?}"))?;
    let language = code.parse().map_err(|e| format!("{code}: {e}"))?;
    let mut bundle = FluentBundle::new(vec![language]);
    // Plain text for the screens; no invisible direction marks.
    bundle.set_use_isolating(false);
    bundle.add_resource(resource).map_err(|errors| format!("{code}.ftl: {errors:?}"))?;
    Ok(bundle)
}

/// Languages whose texts were written or checked by a native speaker. The
/// others were translated by machine (backlog A3) and the app says so.
pub const REVIEWED: [&str; 2] = ["de", "en"];

pub fn reviewed(code: &str) -> bool {
    REVIEWED.contains(&code)
}

/// The languages that have a text file so far.
pub fn available() -> Vec<&'static str> {
    FILES.iter().map(|(code, _)| *code).collect()
}

impl Texts {
    /// Texts for a language code; English where the language has no file.
    pub fn new(code: &str) -> Result<Texts, String> {
        let english = bundle("en", FILES[0].1)?;
        let chosen = match FILES.iter().find(|(c, _)| *c == code && *c != "en") {
            Some((c, source)) => Some(bundle(c, source)?),
            None => None,
        };
        Ok(Texts { chosen, english })
    }

    /// The text for a message ID.
    pub fn get(&self, id: &str) -> String {
        self.format(id, None)
    }

    /// The text for a message ID with values, e.g. `days` or `company`.
    pub fn with(&self, id: &str, values: &[(&str, FluentValue<'_>)]) -> String {
        let mut args = FluentArgs::new();
        for (name, value) in values {
            args.set(*name, value.clone());
        }
        self.format(id, Some(&args))
    }

    fn format(&self, id: &str, args: Option<&FluentArgs<'_>>) -> String {
        for bundle in self.chosen.iter().chain(std::iter::once(&self.english)) {
            if let Some(pattern) = bundle.get_message(id).and_then(|m| m.value()) {
                let mut errors = Vec::new();
                return bundle.format_pattern(pattern, args, &mut errors).to_string();
            }
        }
        id.to_string()
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    fn ids(source: &str) -> Vec<String> {
        source
            .lines()
            .filter(|l| !l.starts_with(['#', ' ', '*', '[']) && l.contains(" ="))
            .map(|l| l.split(" =").next().unwrap().trim().to_string())
            .collect()
    }

    #[test]
    fn every_language_has_every_message_and_parses() {
        let english = ids(FILES[0].1);
        assert!(english.len() > 30);
        for (code, source) in FILES {
            bundle(code, source).unwrap();
            let here = ids(source);
            for id in &english {
                assert!(here.contains(id), "{code}.ftl lacks {id}");
            }
            for id in &here {
                assert!(english.contains(id), "{code}.ftl has {id}, which en.ftl lacks");
            }
        }
    }

    #[test]
    fn plurals_values_and_fallbacks() {
        let de = Texts::new("de").unwrap();
        assert_eq!(de.with("overdue-days", &[("days", 1.into())]), "seit 1 Tag abgelaufen");
        assert_eq!(de.with("overdue-days", &[("days", 11.into())]), "seit 11 Tagen abgelaufen");
        assert_eq!(de.with("send-button", &[("company", "Bergblick Versicherung".into())]), "An Bergblick Versicherung senden");
        assert_eq!(de.get("label-id_requested"), "Ausweis verlangt");
        let en = Texts::new("en").unwrap();
        assert_eq!(en.with("days-left", &[("days", 1.into())]), "1 day left");
        // A language without a file shows English; an unknown ID shows itself.
        assert_eq!(Texts::new("xx").unwrap().get("closed"), "Closed");
        // Every EU language has its file; only German and English are reviewed.
        assert_eq!(available().len(), crate::settings::LANGUAGES.len());
        for code in crate::settings::LANGUAGES {
            assert!(available().contains(&code), "{code}");
            assert_ne!(Texts::new(code).unwrap().get("nav-overview"), "nav-overview");
        }
        assert!(reviewed("de") && reviewed("en") && !reviewed("fr"));
        // A plural with more than two forms (Polish).
        let pl = Texts::new("pl").unwrap();
        assert_ne!(pl.with("days-left", &[("days", 2.into())]), pl.with("days-left", &[("days", 5.into())]));
        assert_eq!(de.get("no-such-message"), "no-such-message");
    }

    /// In Croatian, Lithuanian and Latvian the "one" form is also used for 21,
    /// 31 and so on, in Slovenian for 101: it must say the number, not "one".
    #[test]
    fn the_one_form_says_the_number_where_it_covers_more_than_one() {
        for (code, n) in [("hr", 21), ("lt", 21), ("lv", 21), ("sl", 101)] {
            let t = Texts::new(code).unwrap();
            let number = n.to_string();
            for id in ["check-mail-done", "overview-title", "found-drafted", "ai-read", "replies-deleted-all", "days-left", "overdue-days"]
            {
                let text = t.with(id, &[("count", n.into()), ("days", n.into())]);
                assert!(text.contains(&number), "{code} {id}: {text}");
            }
            let text =
                t.with("found-summary", &[("date", "x".into()), ("messages", n.into()), ("mailboxes", n.into()), ("companies", n.into())]);
            assert_eq!(text.matches(&number).count(), 3, "{code}: {text}");
        }
        // French and Portuguese use the "one" form for 0 as well.
        for code in ["fr", "pt"] {
            let t = Texts::new(code).unwrap();
            let text =
                t.with("found-summary", &[("date", "x".into()), ("messages", 0.into()), ("mailboxes", 1.into()), ("companies", 0.into())]);
            assert!(text.contains("0 m"), "{code}: {text}");
        }
    }

    #[test]
    fn every_fixed_label_has_a_name_and_a_line() {
        let de = Texts::new("de").unwrap();
        for status in setaright_reply::labels::Status::ALL {
            let name = de.get(&format!("label-{}", status.as_str()));
            assert!(!name.starts_with("label-"), "{status}");
            assert!(!de.get(&format!("label-{}-desc", status.as_str())).starts_with("label-"));
        }
    }
}
