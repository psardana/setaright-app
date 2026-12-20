// SPDX-License-Identifier: GPL-3.0-or-later
//! A letter on paper as a PDF, laid out for a window envelope (DIN 5008,
//! form B): the sender at the top right, the company's address in the
//! window, the date, the subject in bold, then the letter's text as the
//! person read it. The font (DejaVu Sans) is built into the program, so
//! every letter language prints the same on every computer.

use krilla::Document;
use krilla::geom::{PathBuilder, Point};
use krilla::metadata::Metadata;
use krilla::page::PageSettings;
use krilla::paint::Stroke;
use krilla::text::{Font, TextDirection};
use skrifa::MetadataProvider;
use skrifa::instance::{LocationRef, Size};

/// Everything printed on the letter.
#[derive(Debug, Clone, PartialEq, Eq)]
pub struct PaperLetter {
    /// The person: name, postal address lines, e-mail address.
    pub sender: Vec<String>,
    /// The company's name, then its postal address lines.
    pub recipient: Vec<String>,
    /// The date as written in the letter's language.
    pub date: String,
    pub subject: String,
    pub body: String,
}

const MM: f32 = 72.0 / 25.4;
const PAGE_W: f32 = 210.0 * MM;
const PAGE_H: f32 = 297.0 * MM;
const LEFT: f32 = 25.0 * MM;
const RIGHT: f32 = 20.0 * MM;
const BOTTOM: f32 = 22.0 * MM;
const TEXT_SIZE: f32 = 10.5;
const LEADING: f32 = 14.5;

#[derive(Clone, Copy, PartialEq)]
enum Face {
    Regular,
    Bold,
}

/// One piece of text at its place: baseline position, face, size.
struct Run {
    x: f32,
    y: f32,
    face: Face,
    size: f32,
    text: String,
}

struct Fonts {
    regular: &'static [u8],
    bold: &'static [u8],
}

impl Fonts {
    fn new() -> Fonts {
        Fonts { regular: dejavu::sans::regular(), bold: dejavu::sans::bold() }
    }

    fn data(&self, face: Face) -> &'static [u8] {
        match face {
            Face::Regular => self.regular,
            Face::Bold => self.bold,
        }
    }

    /// Width of `text` in points (advance widths; no kerning, so a line is
    /// never wider than measured by more than a hair).
    fn width(&self, face: Face, size: f32, text: &str) -> f32 {
        let Ok(font) = skrifa::FontRef::new(self.data(face)) else {
            return text.chars().count() as f32 * size * 0.6;
        };
        let charmap = font.charmap();
        let metrics = font.glyph_metrics(Size::new(size), LocationRef::default());
        text.chars().map(|c| charmap.map(c).and_then(|g| metrics.advance_width(g)).unwrap_or(size * 0.6)).sum()
    }

    /// Breaks one line of text into lines no wider than `max`. A line that
    /// starts with "1. " or "- " keeps its continuation lines indented under
    /// the text after the mark.
    fn wrap(&self, face: Face, size: f32, line: &str, max: f32) -> Vec<(f32, String)> {
        let indent = list_mark(line).map(|mark| self.width(face, size, mark)).unwrap_or(0.0);
        let mut out: Vec<(f32, String)> = Vec::new();
        let mut current = String::new();
        let mut offset = 0.0;
        for word in line.split(' ') {
            let candidate = if current.is_empty() { word.to_string() } else { format!("{current} {word}") };
            if current.is_empty() || self.width(face, size, &candidate) <= max - offset {
                current = candidate;
            } else {
                out.push((offset, std::mem::take(&mut current)));
                offset = indent;
                current = word.to_string();
            }
            // A single word longer than the line: cut it.
            while self.width(face, size, &current) > max - offset && current.chars().count() > 1 {
                let mut cut = String::new();
                for c in current.chars() {
                    if self.width(face, size, &format!("{cut}{c}")) > max - offset && !cut.is_empty() {
                        break;
                    }
                    cut.push(c);
                }
                let rest = current[cut.len()..].to_string();
                out.push((offset, cut));
                offset = indent;
                current = rest;
            }
        }
        out.push((offset, current));
        out
    }
}

/// "1. " or "- " or "a) " at the start of a line.
fn list_mark(line: &str) -> Option<&str> {
    let (first, _) = line.split_once(' ')?;
    let numbered = first.len() <= 4
        && (first.ends_with('.') || first.ends_with(')'))
        && first[..first.len() - 1].chars().all(|c| c.is_ascii_alphanumeric());
    (numbered || first == "-" || first == "•").then(|| &line[..first.len() + 1])
}

/// Lays the letter out on A4 pages and returns the PDF file's bytes.
pub fn render(letter: &PaperLetter) -> Result<Vec<u8>, String> {
    let fonts = Fonts::new();
    let width = PAGE_W - LEFT - RIGHT;
    let mut pages: Vec<Vec<Run>> = vec![Vec::new()];

    // Sender, top right.
    let mut y = 20.0 * MM;
    for line in &letter.sender {
        let w = fonts.width(Face::Regular, 9.0, line);
        pages[0].push(Run { x: PAGE_W - RIGHT - w, y, face: Face::Regular, size: 9.0, text: line.clone() });
        y += 11.5;
    }
    // Return address in small print above the window, then the address.
    let back = letter.sender.iter().take(letter.sender.len().saturating_sub(1).max(1)).cloned().collect::<Vec<_>>().join(" · ");
    let (back_size, mut back_text) = (7.0, back);
    while fonts.width(Face::Regular, back_size, &back_text) > 80.0 * MM && back_text.chars().count() > 2 {
        back_text.pop();
    }
    pages[0].push(Run { x: LEFT, y: 57.0 * MM, face: Face::Regular, size: back_size, text: back_text });
    let mut y = 66.0 * MM;
    for line in letter.recipient.iter().take(6) {
        pages[0].push(Run { x: LEFT, y, face: Face::Regular, size: TEXT_SIZE, text: line.clone() });
        y += 13.0;
    }
    // Date, right aligned under the window.
    let w = fonts.width(Face::Regular, TEXT_SIZE, &letter.date);
    pages[0].push(Run { x: PAGE_W - RIGHT - w, y: 100.0 * MM, face: Face::Regular, size: TEXT_SIZE, text: letter.date.clone() });

    // Subject, bold, then the text.
    let mut y = 110.0 * MM;
    for (offset, line) in fonts.wrap(Face::Bold, 11.0, letter.subject.trim(), width) {
        pages[0].push(Run { x: LEFT + offset, y, face: Face::Bold, size: 11.0, text: line });
        y += LEADING;
    }
    y += LEADING;
    let top_next = 25.0 * MM;
    let last_y = PAGE_H - BOTTOM;
    for raw in letter.body.trim_end().lines() {
        let raw = raw.trim_end();
        if raw.is_empty() {
            y += LEADING * 0.7;
            continue;
        }
        for (offset, line) in fonts.wrap(Face::Regular, TEXT_SIZE, raw, width) {
            if y > last_y {
                pages.push(Vec::new());
                y = top_next;
            }
            pages.last_mut().unwrap().push(Run { x: LEFT + offset, y, face: Face::Regular, size: TEXT_SIZE, text: line });
            y += LEADING;
        }
    }

    // Page numbers when there is more than one page: "2 / 3".
    let count = pages.len();
    if count > 1 {
        for (n, page) in pages.iter_mut().enumerate() {
            let text = format!("{} / {count}", n + 1);
            let w = fonts.width(Face::Regular, 8.0, &text);
            page.push(Run { x: PAGE_W - RIGHT - w, y: PAGE_H - 12.0 * MM, face: Face::Regular, size: 8.0, text });
        }
    }

    let regular = Font::new(fonts.regular.into(), 0).ok_or("the built-in font could not be read")?;
    let bold = Font::new(fonts.bold.into(), 0).ok_or("the built-in font could not be read")?;
    let mut document = Document::new();
    document.set_metadata(Metadata::new().title(letter.subject.trim().to_string()).creator("Setaright".to_string()));
    let settings = PageSettings::from_wh(PAGE_W, PAGE_H).ok_or("bad page size")?;
    for (n, runs) in pages.iter().enumerate() {
        let mut page = document.start_page_with(settings.clone());
        let mut surface = page.surface();
        if n == 0 {
            // Fold marks (105 mm and 210 mm) and the hole-punch mark.
            surface.set_stroke(Some(Stroke { width: 0.4, ..Default::default() }));
            for (at, length) in [(105.0, 5.0), (210.0, 5.0), (148.5, 8.0)] {
                let mut path = PathBuilder::new();
                path.move_to(4.0 * MM, at * MM);
                path.line_to((4.0 + length) * MM, at * MM);
                if let Some(path) = path.finish() {
                    surface.draw_path(&path);
                }
            }
            surface.set_stroke(None);
        }
        for run in runs {
            let font = if run.face == Face::Bold { bold.clone() } else { regular.clone() };
            surface.draw_text(Point::from_xy(run.x, run.y), font, run.size, &run.text, false, TextDirection::Auto);
        }
        surface.finish();
        page.finish();
    }
    document.finish().map_err(|e| format!("the PDF could not be made: {e:?}"))
}

#[cfg(test)]
mod tests {
    use super::*;

    fn letter(body: &str) -> PaperLetter {
        PaperLetter {
            sender: vec!["Erika Mustermann".into(), "Musterweg 1".into(), "12345 Musterstadt".into(), "erika@example.org".into()],
            recipient: vec![
                "Dialogwerk Adressen GmbH".into(),
                "Datenschutzbeauftragter".into(),
                "Postfach 00 00".into(),
                "00000 Musterstadt".into(),
            ],
            date: "14. Dezember 2026".into(),
            subject: "Auskunft nach Art. 15 DSGVO".into(),
            body: body.into(),
        }
    }

    #[test]
    fn a_letter_becomes_a_pdf_with_its_words_in_it() {
        let pdf = render(&letter(
            "Sehr geehrte Damen und Herren,\n\nÄÖÜ ß, ελληνικά, български, łódź, ħ.\n\nMit freundlichen Grüßen\nErika Mustermann",
        ))
        .unwrap();
        assert!(pdf.starts_with(b"%PDF-"), "a PDF file");
        assert!(pdf.len() > 3_000 && pdf.len() < 400_000, "fonts are subset, not whole: {} bytes", pdf.len());
    }

    /// How many pages the PDF has (its page tree's count).
    fn page_count(pdf: &[u8]) -> usize {
        let text = String::from_utf8_lossy(pdf);
        let at = text.find("/Count ").expect("a page tree");
        text[at + 7..].chars().take_while(char::is_ascii_digit).collect::<String>().parse().unwrap()
    }

    #[test]
    fn long_letters_go_on_to_further_pages() {
        assert_eq!(page_count(&render(&letter("kurz")).unwrap()), 1);
        let long = (0..60)
            .map(|n| {
                format!("Absatz {n}: hiermit bitte ich um Auskunft nach Art. 15 der Datenschutz-Grundverordnung, und zwar vollständig.")
            })
            .collect::<Vec<_>>()
            .join("\n\n");
        assert!(page_count(&render(&letter(&long)).unwrap()) >= 3);
    }

    /// Writes a sample letter for looking at: SETARIGHT_PDF_OUT=file.pdf.
    #[test]
    #[ignore]
    fn write_a_sample_letter() {
        let body = "An: Dialogwerk Adressen GmbH\nDatum: 14. Dezember 2026\n\nSehr geehrte Damen und Herren,\n\nhiermit bitte ich um Auskunft nach Art. 15 der Datenschutz-Grundverordnung (DSGVO).\n\nBitte teilen Sie mir mit, ob Sie personenbezogene Daten über mich verarbeiten. Falls ja, bitte ich um\n\n1. eine Kopie dieser Daten (Art. 15 Abs. 3 DSGVO) und\n2. die Informationen nach Art. 15 Abs. 1 DSGVO, insbesondere die Verarbeitungszwecke, die Kategorien der Daten, die Empfänger oder Kategorien von Empfängern, die geplante Speicherdauer und die Herkunft der Daten.\n\nΕλληνικά, български, łódź, ħ: every letter language prints.\n\nMit freundlichen Grüßen\nErika Mustermann";
        std::fs::write(std::env::var("SETARIGHT_PDF_OUT").unwrap(), render(&letter(body)).unwrap()).unwrap();
    }

    #[test]
    fn lines_wrap_inside_the_margins_and_lists_keep_their_indent() {
        let fonts = Fonts::new();
        let width = PAGE_W - LEFT - RIGHT;
        let text = "2. die Informationen nach Art. 15 Abs. 1 DSGVO, insbesondere die Verarbeitungszwecke, die Kategorien der Daten, die Empfänger oder Kategorien von Empfängern, die geplante Speicherdauer und die Herkunft der Daten.";
        let lines = fonts.wrap(Face::Regular, TEXT_SIZE, text, width);
        assert!(lines.len() >= 2);
        assert_eq!(lines[0].0, 0.0);
        assert!(lines[1].0 > 0.0, "continuation lines are indented under the text");
        for (offset, line) in &lines {
            assert!(offset + fonts.width(Face::Regular, TEXT_SIZE, line) <= width + 0.01, "{line}");
        }
        assert_eq!(lines.iter().map(|(_, l)| l.as_str()).collect::<Vec<_>>().join(" "), text, "no word lost");
        // A word longer than a line is cut, never lost.
        let word = "x".repeat(400);
        let cut = fonts.wrap(Face::Regular, TEXT_SIZE, &word, width);
        assert!(cut.len() > 1 && cut.iter().map(|(_, l)| l.len()).sum::<usize>() == 400);
        assert_eq!(list_mark("1. eins"), Some("1. "));
        assert_eq!(list_mark("Absatz 1 hier"), None);
    }
}
