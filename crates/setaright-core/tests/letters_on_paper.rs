// SPDX-License-Identifier: GPL-3.0-or-later
//! Every built-in letter, in every language, as it goes on paper: the PDF
//! prints the company and the date, so the text must not repeat them, and
//! nothing else may change except the German and English reply line.

use chrono::NaiveDate;
use setaright_core::letters::for_post;
use setaright_core::templates::{Language, LetterKind, Templates, Values};

const REPLY_LINES: [(&str, &str); 2] = [
    ("Bitte antworten Sie mir per E-Mail an diese Adresse.", "Bitte antworten Sie mir per Post an die oben angegebene Anschrift."),
    ("Please reply by e-mail to this address.", "Please reply by post to the address given above."),
];

#[test]
fn only_the_head_and_the_reply_line_change_on_paper() {
    // No such folder: every text is the built-in one.
    let templates = Templates::with_folder(std::path::Path::new("no-own-texts-here"));
    let day = NaiveDate::from_ymd_opt(2026, 12, 15).unwrap();
    let values = Values {
        name: "Erika Mustermann".into(),
        address: "Musterweg 1\n12345 Musterstadt".into(),
        company: "Bergblick Versicherung AG".into(),
        today: day,
        request_date: Some(day),
        due_date: Some(day),
        request_article: Some(15),
        details: vec![],
    };
    for kind in [LetterKind::Access, LetterKind::Erasure, LetterKind::Reminder] {
        for language in Language::ALL {
            let (mail, _) = templates.render_with(kind, language, None, &values).unwrap();
            let paper = for_post(&mail.body, &values.company, language);
            assert!(!paper.contains("Bergblick Versicherung AG"), "{kind:?} {language:?}: {paper}");
            // What is left is the e-mail text without its head, word for word.
            let rest = mail.body.trim_start_matches('\n').splitn(4, '\n').nth(3).unwrap();
            let mut expected = rest.to_string();
            for (by_mail, by_post) in REPLY_LINES {
                expected = expected.replace(by_mail, by_post);
            }
            assert_eq!(paper, expected, "{kind:?} {language:?}");
            for line in ["E-Mail an diese Adresse", "by e-mail to this address"] {
                assert!(!paper.contains(line), "{kind:?} {language:?}");
            }
        }
    }
}
