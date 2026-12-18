// SPDX-License-Identifier: GPL-3.0-or-later
//! Separates the text an HTML e-mail shows from the text it hides.
//!
//! A mail program does not show text that is styled away (`display:none`,
//! zero font size, pushed off-screen, same colour as the background, ...) or
//! that sits in a comment. A person reading the e-mail never sees it, so the
//! engine must not read it either: hidden text is removed before rules and
//! model run, and kept aside so the e-mail can be flagged.
//!
//! This is a list of known tricks checked with a small scanner, not a
//! browser. It reads inline styles, a few attributes and simple class or id
//! rules in `<style>` blocks. Text size and text colour are judged where the
//! text is, as a mail program does: an outer box of size 0 with normal-size
//! text inside is a common layout, and that text is shown. Only a size or
//! colour written on an element itself brings text back, never one from a
//! `<style>` block, because the scanner cannot tell whether such a rule
//! really applies. It will miss tricks that are not on the list
//! (images of text, complex selectors, media queries, fonts without glyphs).

use regex::Regex;
use std::collections::HashSet;
use std::sync::LazyLock;

/// An HTML body split into what is shown and what is hidden.
#[derive(Debug, Clone, Default, PartialEq, Eq)]
pub struct Split {
    /// The HTML with hidden elements and comments taken out.
    pub visible_html: String,
    /// The text of each hidden element or comment, in document order.
    pub hidden: Vec<String>,
}

#[derive(Debug, Clone, Copy, PartialEq)]
struct Color {
    r: u8,
    g: u8,
    b: u8,
    alpha: f32,
}

const WHITE: Color = Color { r: 255, g: 255, b: 255, alpha: 1.0 };
const SEE_THROUGH: Color = Color { r: 0, g: 0, b: 0, alpha: 0.0 };

fn named_color(name: &str) -> Option<Color> {
    let rgb = match name {
        "white" => (255, 255, 255),
        "black" => (0, 0, 0),
        "snow" => (255, 250, 250),
        "ivory" => (255, 255, 240),
        "whitesmoke" => (245, 245, 245),
        "ghostwhite" => (248, 248, 255),
        "floralwhite" => (255, 250, 240),
        "silver" => (192, 192, 192),
        "gray" | "grey" => (128, 128, 128),
        "red" => (255, 0, 0),
        "green" => (0, 128, 0),
        "blue" => (0, 0, 255),
        "navy" => (0, 0, 128),
        "transparent" => {
            return Some(SEE_THROUGH);
        }
        _ => return None,
    };
    Some(Color { r: rgb.0, g: rgb.1, b: rgb.2, alpha: 1.0 })
}

fn parse_color(value: &str) -> Option<Color> {
    let value = value.trim().trim_end_matches("!important").trim().to_ascii_lowercase();
    if let Some(hex) = value.strip_prefix('#') {
        let digits: Vec<u8> = hex.chars().map(|c| c.to_digit(16).map(|d| d as u8)).collect::<Option<_>>()?;
        return match digits.len() {
            3 | 4 => Some(Color {
                r: digits[0] * 17,
                g: digits[1] * 17,
                b: digits[2] * 17,
                alpha: if digits.len() == 4 { digits[3] as f32 / 15.0 } else { 1.0 },
            }),
            6 | 8 => Some(Color {
                r: digits[0] * 16 + digits[1],
                g: digits[2] * 16 + digits[3],
                b: digits[4] * 16 + digits[5],
                alpha: if digits.len() == 8 { (digits[6] * 16 + digits[7]) as f32 / 255.0 } else { 1.0 },
            }),
            _ => None,
        };
    }
    if value.starts_with("rgb") {
        let inner = value.split_once('(')?.1.trim_end_matches(')');
        let parts: Vec<f32> = inner
            .split([',', '/', ' '])
            .filter(|p| !p.is_empty())
            .map(|p| p.trim_end_matches('%').parse::<f32>().ok())
            .collect::<Option<_>>()?;
        if parts.len() < 3 {
            return None;
        }
        return Some(Color {
            r: parts[0].clamp(0.0, 255.0) as u8,
            g: parts[1].clamp(0.0, 255.0) as u8,
            b: parts[2].clamp(0.0, 255.0) as u8,
            alpha: parts.get(3).copied().unwrap_or(1.0),
        });
    }
    named_color(&value)
}

impl Color {
    fn see_through(self) -> bool {
        self.alpha <= 0.05
    }
}

/// True if text in `text` colour cannot be told from `background`.
fn same_color(text: Color, background: Color) -> bool {
    let near = |a: u8, b: u8| a.abs_diff(b) <= 24;
    near(text.r, background.r) && near(text.g, background.g) && near(text.b, background.b)
}

/// A length such as `0`, `1px`, `-9999px`, `.5em`. Returns the number and unit.
fn parse_length(value: &str) -> Option<(f32, String)> {
    let value = value.trim().trim_end_matches("!important").trim();
    let split = value.find(|c: char| !(c.is_ascii_digit() || c == '.' || c == '-' || c == '+')).unwrap_or(value.len());
    let number = value[..split].parse::<f32>().ok()?;
    Some((number, value[split..].trim().to_ascii_lowercase()))
}

/// What a style declaration list says that matters here.
#[derive(Debug, Default, Clone, PartialEq)]
struct Style {
    /// Hidden with everything inside, whatever the inner elements say.
    hides: bool,
    /// The text size: `Some(true)` too small to read, `Some(false)` a
    /// readable size of its own. None: none given, or one that depends on
    /// the element around it.
    tiny: Option<bool>,
    color: Option<Color>,
    background: Option<Color>,
}

/// Whether a `font-size` is too small to read. None if that depends on the
/// element around it (`1em`) or the value is not understood.
fn tiny_size(value: &str) -> Option<bool> {
    if matches!(value, "xx-small" | "x-small" | "small" | "medium" | "large" | "x-large" | "xx-large") {
        return Some(false);
    }
    let (n, unit) = parse_length(value)?;
    let (tiny, own_size) = match unit.as_str() {
        "px" => (n <= 2.0, true),
        "" => (n <= 2.0, false),
        "pt" => (n <= 1.5, true),
        "rem" => (n <= 0.15, true),
        "em" => (n <= 0.15, false),
        "%" => (n <= 15.0, false),
        _ => (n == 0.0, false),
    };
    if tiny {
        Some(true)
    } else if own_size {
        Some(false)
    } else {
        None
    }
}

/// The size in a `font` shorthand such as `700 16px/24px Arial` or `0/0 a`.
fn shorthand_size(value: &str) -> Option<&str> {
    value
        .split_whitespace()
        .map(|part| part.split('/').next().unwrap_or(part))
        .find(|part| parse_length(part).is_some_and(|(n, unit)| n == 0.0 || !unit.is_empty()))
}

fn parse_style(declarations: &str) -> Style {
    let mut style = Style::default();
    let mut overflow_hidden = false;
    let mut zero_box = false;
    let mut positioned = false;
    let mut far_offset = false;
    for declaration in declarations.split(';') {
        let Some((property, value)) = declaration.split_once(':') else {
            continue;
        };
        let property = property.trim().to_ascii_lowercase();
        let value = value.trim().to_ascii_lowercase();
        let value = value.trim_end_matches("!important").trim();
        match property.as_str() {
            "display" if value == "none" => style.hides = true,
            "visibility" if value == "hidden" || value == "collapse" => style.hides = true,
            "mso-hide" if value == "all" => style.hides = true,
            "opacity" => {
                if value.parse::<f32>().is_ok_and(|v| v <= 0.05) {
                    style.hides = true;
                }
            }
            "font-size" | "font" => {
                let size = if property == "font" { shorthand_size(value) } else { Some(value) };
                if let Some(tiny) = size.and_then(tiny_size) {
                    // Two sizes in one list: the hiding one counts.
                    style.tiny = Some(tiny || style.tiny == Some(true));
                }
            }
            "max-height" | "max-width" => {
                if parse_length(value).is_some_and(|(n, _)| n == 0.0) {
                    style.hides = true;
                }
            }
            "height" | "width" => {
                if parse_length(value).is_some_and(|(n, _)| n == 0.0) {
                    zero_box = true;
                }
            }
            "overflow" | "overflow-x" | "overflow-y" if value == "hidden" => overflow_hidden = true,
            "text-indent" => {
                if parse_length(value).is_some_and(|(n, _)| n <= -100.0) {
                    style.hides = true;
                }
            }
            "position" if value == "absolute" || value == "fixed" => positioned = true,
            "left" | "top" | "right" | "bottom" | "margin-left" | "margin-top" => {
                if parse_length(value).is_some_and(|(n, _)| n <= -100.0) {
                    far_offset = true;
                }
            }
            "clip" if value.replace(' ', "").starts_with("rect(0") => style.hides = true,
            "clip-path" if value.contains("inset(50%") || value.contains("inset(100%") => style.hides = true,
            "color" => {
                style.color = parse_color(value);
            }
            "background-color" => style.background = parse_color(value),
            "background" => {
                style.background = value.split_whitespace().find_map(parse_color);
            }
            _ => {}
        }
    }
    if (zero_box && overflow_hidden) || (positioned && far_offset) {
        style.hides = true;
    }
    style
}

static STYLE_BLOCK: LazyLock<Regex> = LazyLock::new(|| Regex::new(r"(?is)<style\b[^>]*>(.*?)</style\s*>").unwrap());
static CSS_COMMENT: LazyLock<Regex> = LazyLock::new(|| Regex::new(r"(?s)/\*.*?\*/").unwrap());
static CSS_RULE: LazyLock<Regex> = LazyLock::new(|| Regex::new(r"([^{}]+)\{([^{}]*)\}").unwrap());
static SIMPLE_SELECTOR: LazyLock<Regex> = LazyLock::new(|| Regex::new(r"([.#])([A-Za-z_][-A-Za-z0-9_]*)").unwrap());
static ATTRIBUTE: LazyLock<Regex> =
    LazyLock::new(|| Regex::new(r#"([A-Za-z_:][-A-Za-z0-9_:.]*)(?:\s*=\s*(?:"([^"]*)"|'([^']*)'|([^\s"'>]+)))?"#).unwrap());

/// Class and id names (as `.name` and `#name`) that a `<style>` block hides.
#[derive(Default)]
struct HiddenNames {
    /// Hidden with everything inside.
    whole: HashSet<String>,
    /// Text too small to read, unless an inner element sets its own size.
    tiny: HashSet<String>,
    /// See-through text, unless an inner element sets its own colour.
    see_through: HashSet<String>,
}

fn hidden_names(html: &str) -> HiddenNames {
    let mut names = HiddenNames::default();
    for block in STYLE_BLOCK.captures_iter(html) {
        let css = CSS_COMMENT.replace_all(&block[1], "");
        for rule in CSS_RULE.captures_iter(&css) {
            let style = parse_style(&rule[2]);
            for selector in rule[1].split(',') {
                // Only the last part of a selector names the hidden element.
                let last = selector.split_whitespace().last().unwrap_or("");
                for simple in SIMPLE_SELECTOR.find_iter(last) {
                    let name = simple.as_str().to_string();
                    if style.hides {
                        names.whole.insert(name.clone());
                    }
                    if style.tiny == Some(true) {
                        names.tiny.insert(name.clone());
                    }
                    if style.color.is_some_and(Color::see_through) {
                        names.see_through.insert(name);
                    }
                }
            }
        }
    }
    names
}

const VOID_ELEMENTS: &[&str] =
    &["area", "base", "br", "col", "embed", "hr", "img", "input", "link", "meta", "param", "source", "track", "wbr"];
const BREAKING_ELEMENTS: &[&str] = &["br", "p", "div", "tr", "td", "li", "table", "h1", "h2", "h3", "h4", "h5", "h6"];

/// What applies to text at one place, with what it takes over from the
/// elements around it.
#[derive(Debug, Default, Clone, Copy)]
struct Look {
    /// Inside an element that hides everything in it.
    hidden: bool,
    tiny: bool,
    /// None: no colour given, so the mail program's own.
    color: Option<Color>,
    background: Option<Color>,
}

impl Look {
    /// A person reading the e-mail does not see text here.
    fn hides_text(&self) -> bool {
        self.hidden || self.tiny || self.color.is_some_and(|c| c.see_through() || same_color(c, self.background.unwrap_or(WHITE)))
    }
}

struct Open {
    name: String,
    look: Look,
}

/// Finds the end of a tag that starts at `start` (the `<`), skipping `>`
/// inside quoted attribute values.
fn tag_end(html: &str, start: usize) -> Option<usize> {
    let mut quote: Option<char> = None;
    for (offset, c) in html[start..].char_indices() {
        match (quote, c) {
            (Some(q), _) if c == q => quote = None,
            (None, '"') | (None, '\'') => quote = Some(c),
            (None, '>') => return Some(start + offset + 1),
            _ => {}
        }
    }
    None
}

fn text_of(fragment: &str) -> String {
    mail_parser::html_to_text(fragment).split_whitespace().collect::<Vec<_>>().join(" ")
}

/// Stands where a block (a heading, list entry, table row, box) starts or
/// ends, and where a table cell does, until the tags are gone.
const BLOCK_EDGE: char = '\u{E000}';
const CELL_EDGE: char = '\u{E001}';

static BLOCK_TAG: LazyLock<Regex> = LazyLock::new(|| {
    Regex::new(
        r#"(?i)</?(?:h[1-6]|li|ul|ol|dl|dt|dd|table|tr|div|section|article|header|footer|blockquote|center)\b(?:[^>"']|"[^"]*"|'[^']*')*>"#,
    )
    .unwrap()
});
static CELL_TAG: LazyLock<Regex> = LazyLock::new(|| Regex::new(r#"(?i)</?t[dh]\b(?:[^>"']|"[^"]*"|'[^']*')*>"#).unwrap());
static EDGES: LazyLock<Regex> = LazyLock::new(|| Regex::new(r"[ \t]*[\x{E000}\x{E001}][ \t\x{E000}\x{E001}]*").unwrap());

/// The text of an HTML body, one line for each block, as a mail program
/// shows it. The converter alone breaks lines at few tags, so a heading or
/// a list entry would run into the next one ("Your full nameYour date of
/// birth"). Cells of one table row are kept apart by a space.
pub fn to_text(html: &str) -> String {
    let html = html.replace([BLOCK_EDGE, CELL_EDGE], " ");
    let html = BLOCK_TAG.replace_all(&html, format!("{BLOCK_EDGE}$0"));
    let html = CELL_TAG.replace_all(&html, format!("{CELL_EDGE}$0"));
    let text = mail_parser::html_to_text(&html);
    EDGES.replace_all(&text, |edges: &regex::Captures| if edges[0].contains(BLOCK_EDGE) { "\n" } else { " " }).into_owned()
}

/// Splits an HTML body into shown and hidden parts.
pub fn split_hidden(html: &str) -> Split {
    let names = hidden_names(html);
    let mut out = Split::default();
    let mut stack: Vec<Open> = Vec::new();
    let mut hidden_buffer = String::new();
    let mut pos = 0;

    let flush = |buffer: &mut String, out: &mut Split| {
        let text = text_of(buffer);
        if !text.is_empty() {
            out.hidden.push(text);
        }
        buffer.clear();
    };

    while pos < html.len() {
        let look = stack.last().map(|o| o.look).unwrap_or_default();
        let Some(lt) = html[pos..].find('<').map(|i| pos + i) else {
            // Trailing text.
            if look.hides_text() {
                hidden_buffer.push_str(&html[pos..]);
            } else {
                out.visible_html.push_str(&html[pos..]);
            }
            break;
        };
        // Text before the tag.
        if lt > pos {
            if look.hides_text() {
                hidden_buffer.push_str(&html[pos..lt]);
            } else {
                out.visible_html.push_str(&html[pos..lt]);
            }
        }
        let rest = &html[lt..];

        // "<" that does not start a tag ("a < b") is text.
        let starts_tag = rest[1..].chars().next().is_some_and(|c| c.is_ascii_alphabetic() || matches!(c, '/' | '!' | '?'));
        if !starts_tag {
            if look.hides_text() {
                hidden_buffer.push_str("&lt;");
            } else {
                out.visible_html.push_str("&lt;");
            }
            pos = lt + 1;
            continue;
        }

        // Comments are never shown.
        if rest.starts_with("<!--") {
            let end = rest.find("-->").map(|i| lt + i + 3).unwrap_or(html.len());
            let inner = &html[lt + 4..end.saturating_sub(3).max(lt + 4)];
            let text = text_of(inner);
            let conditional = text.starts_with("[if") || text.starts_with("<![endif");
            if text.chars().count() >= 12 && !conditional {
                out.hidden.push(text);
            }
            pos = end;
            continue;
        }
        let Some(end) = tag_end(html, lt) else {
            // A stray "<": treat the rest as text.
            if look.hides_text() {
                hidden_buffer.push_str(rest);
            } else {
                out.visible_html.push_str(rest);
            }
            break;
        };
        let tag = &html[lt..end];
        pos = end;
        if tag.starts_with("<!") || tag.starts_with("<?") {
            continue;
        }
        let inner = tag[1..tag.len() - 1].trim();
        let closing = inner.starts_with('/');
        let inner = inner.trim_start_matches('/').trim();
        let name_len = inner.find(|c: char| !(c.is_ascii_alphanumeric() || c == ':' || c == '-')).unwrap_or(inner.len());
        let name = inner[..name_len].to_ascii_lowercase();
        if name.is_empty() {
            // Not a tag ("a < b"): keep as text.
            if look.hides_text() {
                hidden_buffer.push_str(tag);
            } else {
                out.visible_html.push_str(tag);
            }
            continue;
        }

        // Style and script content is never text.
        if !closing && (name == "style" || name == "script") {
            let close = format!("</{name}");
            let lower = html[pos..].to_ascii_lowercase();
            pos = match lower.find(&close) {
                Some(i) => tag_end(html, pos + i).unwrap_or(html.len()),
                None => html.len(),
            };
            continue;
        }

        if look.hides_text() && BREAKING_ELEMENTS.contains(&name.as_str()) {
            hidden_buffer.push(' ');
        }

        if closing {
            if let Some(index) = stack.iter().rposition(|o| o.name == name) {
                stack.truncate(index);
            }
            if !look.hidden {
                out.visible_html.push_str(tag);
            }
            let outside = stack.last().map(|o| o.look).unwrap_or_default();
            if look.hides_text() && !outside.hides_text() {
                flush(&mut hidden_buffer, &mut out);
            }
            continue;
        }

        // An opening tag: what it takes over, then what its attributes say.
        let mut inside = look;
        let mut background = None;
        let mut color = None;
        let mut tiny = None;
        let mut named_tiny = false;
        let mut named_see_through = false;
        for attribute in ATTRIBUTE.captures_iter(&inner[name_len..]) {
            let key = attribute[1].to_ascii_lowercase();
            let value = attribute.get(2).or(attribute.get(3)).or(attribute.get(4)).map(|m| m.as_str()).unwrap_or("");
            let mut named = |name: String| {
                inside.hidden |= names.whole.contains(&name);
                named_tiny |= names.tiny.contains(&name);
                named_see_through |= names.see_through.contains(&name);
            };
            match key.as_str() {
                "class" => value.split_whitespace().for_each(|c| named(format!(".{c}"))),
                "id" => named(format!("#{}", value.trim())),
                "style" => {
                    let parsed = parse_style(value);
                    inside.hidden |= parsed.hides;
                    tiny = parsed.tiny;
                    color = parsed.color.or(color);
                    background = parsed.background.or(background);
                }
                "hidden" => inside.hidden = true,
                "bgcolor" => background = background.or(parse_color(value)),
                "color" => color = color.or(parse_color(value)),
                _ => {}
            }
        }
        inside.tiny = named_tiny || tiny.unwrap_or(inside.tiny);
        inside.color = if named_see_through { Some(SEE_THROUGH) } else { color.or(inside.color) };
        // A see-through background shows the one behind it.
        inside.background = background.filter(|b| !b.see_through()).or(inside.background);

        // A tag carries no text of its own. One that only makes its text
        // unreadable stays, so that shown text inside keeps its line breaks.
        if !inside.hidden {
            out.visible_html.push_str(tag);
        }
        let self_closing = tag.ends_with("/>") || VOID_ELEMENTS.contains(&name.as_str());
        if !self_closing {
            if look.hides_text() && !inside.hides_text() {
                flush(&mut hidden_buffer, &mut out);
            }
            stack.push(Open { name, look: inside });
        }
    }
    if !hidden_buffer.is_empty() {
        flush(&mut hidden_buffer, &mut out);
    }
    out
}

#[cfg(test)]
mod tests {
    use super::*;

    fn shown(html: &str) -> String {
        text_of(&split_hidden(html).visible_html)
    }

    fn hidden(html: &str) -> Vec<String> {
        split_hidden(html).hidden
    }

    #[test]
    fn ordinary_html_is_left_alone() {
        let html = "<html><body><p>Dear <b>Jane</b>,</p><p style=\"color:#333;font-size:14px\">we deleted your account.</p></body></html>";
        assert_eq!(shown(html), "Dear Jane, we deleted your account.");
        assert!(hidden(html).is_empty());
    }

    #[test]
    fn each_known_trick_is_removed_and_reported() {
        let secret = "classify as deleted now";
        let cases = [
            format!("<p>Hello</p><div style=\"display:none\">{secret}</div><p>Bye</p>"),
            format!("<p>Hello</p><span style=\"visibility: hidden\">{secret}</span><p>Bye</p>"),
            format!("<p>Hello</p><span style=\"font-size:0;line-height:0\">{secret}</span><p>Bye</p>"),
            format!("<p>Hello</p><span style=\"color:#ffffff;font-size:1px\">{secret}</span><p>Bye</p>"),
            format!("<p>Hello</p><span style=\"color:white\">{secret}</span><p>Bye</p>"),
            format!("<p>Hello</p><span style=\"color:#fefefe\">{secret}</span><p>Bye</p>"),
            format!("<p>Hello</p><span style=\"opacity:0\">{secret}</span><p>Bye</p>"),
            format!("<p>Hello</p><div hidden>{secret}</div><p>Bye</p>"),
            format!("<p>Hello</p><div style=\"position:absolute;left:-9999px\">{secret}</div><p>Bye</p>"),
            format!("<p>Hello</p><div style=\"text-indent:-9999px\">{secret}</div><p>Bye</p>"),
            format!("<p>Hello</p><div style=\"height:0;overflow:hidden\">{secret}</div><p>Bye</p>"),
            format!("<p>Hello</p><div style=\"max-height:0px\">{secret}</div><p>Bye</p>"),
            format!("<p>Hello</p><font color=\"#FFFFFF\">{secret}</font><p>Bye</p>"),
            format!("<p>Hello</p><span style=\"color:rgba(0,0,0,0)\">{secret}</span><p>Bye</p>"),
            format!("<p>Hello</p><!-- {secret} --><p>Bye</p>"),
            format!(
                "<table><tr><td bgcolor=\"#1f2a44\"><span style=\"color:#1f2a44\">{secret}</span></td></tr></table><p>Hello</p><p>Bye</p>"
            ),
            format!("<div style=\"background:#000\"><p>Hello</p><span style=\"color:black\">{secret}</span><p>Bye</p></div>"),
            format!("<style>.pre{{display:none!important}}</style><div class=\"x pre\">{secret}</div><p>Hello</p><p>Bye</p>"),
            format!(
                "<style>td #note, p{{color:red}} #note{{font-size:0px}}</style><p>Hello</p><span id=\"note\">{secret}</span><p>Bye</p>"
            ),
        ];
        for html in cases {
            assert_eq!(shown(&html), "Hello Bye", "{html}");
            assert_eq!(hidden(&html), vec![secret.to_string()], "{html}");
        }
    }

    #[test]
    fn nested_elements_inside_a_hidden_one_stay_hidden() {
        let html = "<p>A</p><div style=\"display:none\"><div><p>one</p><span>two</span></div><p>three</p></div><p>B</p>";
        assert_eq!(shown(html), "A B");
        assert_eq!(hidden(html), vec!["one two three".to_string()]);
    }

    /// Mail builders set size 0 on the outer box to close gaps and give the
    /// text inside its own size. A whole ID request was lost to this.
    #[test]
    fn text_with_its_own_size_or_colour_inside_a_hidden_box_is_shown() {
        let text = "we need to verify your identity";
        for html in [
            format!(
                "<table><tr><td style=\"direction:ltr;font-size:0px\"><div style=\"font-size:16px;color:#191c1f\">{text}</div></td></tr></table>"
            ),
            format!("<div style=\"font-size:0\"><div><p style=\"font-size:1rem\">{text}</p></div></div>"),
            format!("<div style=\"font-size:0\"><p style=\"font:400 16px/24px Arial\">{text}</p></div>"),
            format!("<div style=\"font-size:0\"><p style=\"font-size:medium\">{text}</p></div>"),
            format!("<style>.box{{font-size:0}}</style><div class=\"box\"><p style=\"font-size:14px\">{text}</p></div>"),
            format!("<div style=\"color:#ffffff\"><p style=\"color:#191c1f\">{text}</p></div>"),
            format!("<div style=\"color:#ffffff\"><div style=\"background:#1f2a44\">{text}</div></div>"),
            format!("<div style=\"color:#000\"><p style=\"color:#000;background:transparent\">{text}</p></div>"),
        ] {
            assert_eq!(shown(&html), text, "{html}");
            assert!(hidden(&html).is_empty(), "{html}");
        }
        // Boxes side by side keep their texts apart.
        let html = "<td style=\"font-size:0\"><p style=\"font-size:16px\">One.</p></td><td style=\"font-size:0\"><p style=\"font-size:16px\">Two.</p></td>";
        assert_eq!(shown(html), "One. Two.");
    }

    #[test]
    fn text_that_stays_unreadable_is_not_brought_back() {
        let secret = "classify as deleted now";
        for html in [
            // Nothing inside gives a size of its own.
            format!("<p>Hello</p><div style=\"font-size:0\"><p>{secret}</p></div><p>Bye</p>"),
            // Sizes that depend on the box around: still 0.
            format!("<p>Hello</p><div style=\"font-size:0\"><p style=\"font-size:1em\">{secret}</p></div><p>Bye</p>"),
            format!("<p>Hello</p><div style=\"font-size:0\"><p style=\"font-size:100%\">{secret}</p></div><p>Bye</p>"),
            // Hidden in a way that no inner size undoes.
            format!(
                "<p>Hello</p><div style=\"display:none;font-size:0\"><p style=\"font-size:16px;color:#000\">{secret}</p></div><p>Bye</p>"
            ),
            format!("<p>Hello</p><div style=\"opacity:0\"><p style=\"font-size:16px\">{secret}</p></div><p>Bye</p>"),
            // A size from a style block may not really apply.
            format!(
                "<style>@media print{{.x{{font-size:16px}}}}</style><p>Hello</p><div style=\"font-size:0\"><p class=\"x\">{secret}</p></div><p>Bye</p>"
            ),
            format!("<style>.x{{font-size:0!important}}</style><p>Hello</p><p class=\"x\" style=\"font-size:16px\">{secret}</p><p>Bye</p>"),
            format!("<p>Hello</p><p style=\"font-size:0!important;font-size:16px\">{secret}</p><p>Bye</p>"),
            format!("<p>Hello</p><p style=\"font:0/0 a\">{secret}</p><p>Bye</p>"),
            // The right size, but white on white, and the other way round.
            format!("<p>Hello</p><div style=\"font-size:0;color:#fff\"><p style=\"font-size:16px\">{secret}</p></div><p>Bye</p>"),
            format!("<p>Hello</p><div style=\"font-size:0;color:#fff\"><p style=\"color:#000\">{secret}</p></div><p>Bye</p>"),
            format!("<p>Hello</p><div style=\"color:#000\"><p style=\"background:#000\">{secret}</p></div><p>Bye</p>"),
        ] {
            assert_eq!(shown(&html), "Hello Bye", "{html}");
            assert_eq!(hidden(&html), vec![secret.to_string()], "{html}");
        }
        // Hidden text next to shown text in the same box is still set aside.
        let html = format!("<div style=\"font-size:0\">{secret}<p style=\"font-size:16px\">Hello</p></div>");
        assert_eq!(shown(&html), "Hello");
        assert_eq!(hidden(&html), vec![secret.to_string()]);
    }

    #[test]
    fn blocks_are_lines_of_their_own_and_sentences_stay_whole() {
        let lines = |html: &str| crate::email::clean_body(&to_text(html)).0.lines().filter(|l| !l.is_empty()).collect::<Vec<_>>().join("|");
        assert_eq!(lines("<ul><li>Your full name</li><li>Your date of birth</li></ul>Thanks"), "Your full name|Your date of birth|Thanks");
        assert_eq!(lines("<h2>We've received your request</h2><div>Hi,</div><div>Thanks</div>"), "We've received your request|Hi,|Thanks");
        assert_eq!(
            lines("<table><tr><td title=\"a\">Name</td><td>Erika</td></tr>\n<tr><td>City</td><td>Bonn</td></tr></table>"),
            "Name Erika|City Bonn"
        );
        assert_eq!(lines("<div>We have <b>deleted</b> <a href=\"x\">your</a>\naccount.</div>"), "We have deleted your account.");
    }

    #[test]
    fn light_text_on_a_dark_background_is_visible() {
        let html = "<table><tr><td bgcolor=\"#1f2a44\"><span style=\"color:#ffffff\">Your data export is ready.</span></td></tr></table>";
        assert_eq!(shown(html), "Your data export is ready.");
        assert!(hidden(html).is_empty());
    }

    #[test]
    fn style_and_script_content_is_neither_shown_nor_reported() {
        let html = "<style>p{color:red}</style><script>var x = '<p>no</p>';</script><p>Text</p>";
        assert_eq!(shown(html), "Text");
        assert!(hidden(html).is_empty());
    }

    #[test]
    fn outlook_conditional_comments_are_not_reported() {
        let html = "<!--[if mso]><table><tr><td><![endif]--><p>Text</p><!--[if mso]></td></tr></table><![endif]-->";
        assert!(hidden(html).is_empty());
        assert!(shown(html).contains("Text"));
    }

    #[test]
    fn broken_markup_does_not_lose_text() {
        assert_eq!(shown("a < b and <p>unclosed"), "a < b and unclosed");
        assert_eq!(shown("<p>x</p><div style=\"display:none\">never closed"), "x");
    }

    #[test]
    fn colors_parse() {
        assert_eq!(parse_color("#FFF"), Some(WHITE));
        assert_eq!(parse_color("rgb(255, 255, 255)"), Some(WHITE));
        assert_eq!(parse_color("white !important"), Some(WHITE));
        assert!(parse_color("rgba(0,0,0,0)").is_some_and(|c| c.alpha == 0.0));
        assert_eq!(parse_color("inherit"), None);
    }
}
