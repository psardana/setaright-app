// SPDX-License-Identifier: GPL-3.0-or-later
//! The first screen: pages in the browser, served by this program to this
//! machine only.
//!
//! What it shows is what the command line shows: the requests with their
//! labels and due dates, one reply in full with the quoted passage marked,
//! and one letter in full before it is sent. What it can change is what the
//! command line can change: confirm or choose a label from the fixed list,
//! accept the model's suggestion, send one draft after its confirmation
//! phrase was typed. It cannot draft, edit, fetch, delete or send in bulk.
//!
//! Guards, all in this file:
//! - The server listens on 127.0.0.1 only and answers only requests whose
//!   `Host` is 127.0.0.1 or localhost on its own port (no DNS rebinding).
//! - Every page sits below a random token made at start-up; without it
//!   every address answers "not found".
//! - A change (POST) is accepted only when the browser says it comes from
//!   this same page (`Origin`, and `Sec-Fetch-Site` when sent).
//! - Every text from the store, a reply or a record is HTML-escaped. The
//!   pages carry no script, and the content security policy allows none,
//!   no pictures, no frames, no outside addresses.
//! - Sending checks that the letter is still exactly the text the page
//!   showed; if it changed in between, nothing is sent.

use chrono::NaiveDate;
use setaright_core::hub::{self, StatusRow};
use setaright_core::letters::{self, SendOutcome};
use setaright_core::secret::SecretStore;
use setaright_core::store::{Account, Draft, Store, StoredReply};
use setaright_core::templates::LetterKind;
use setaright_reply::Email;
use setaright_reply::deadline::{DeadlineState, HolidayCalendar};
use setaright_reply::labels::Status;
use std::io::Read;
use std::path::PathBuf;

pub struct App {
    pub store: Store,
    /// The secret part of every address, made at start-up.
    pub token: String,
    pub port: u16,
    pub local_test_ca: Option<PathBuf>,
    pub today: Box<dyn Fn() -> NaiveDate>,
    pub holidays: HolidayCalendar,
    /// Where an account's password is kept.
    pub secrets_for: SecretsFor,
}

/// Gives the password store for an account.
pub type SecretsFor = Box<dyn Fn(&Account) -> Box<dyn SecretStore>>;

/// What the handler needs from a browser request.
pub struct WebRequest<'a> {
    pub method: &'a str,
    pub url: &'a str,
    pub host: Option<&'a str>,
    pub origin: Option<&'a str>,
    pub fetch_site: Option<&'a str>,
    pub body: &'a [u8],
}

#[derive(Debug)]
pub struct WebResponse {
    pub status: u16,
    pub content_type: &'static str,
    pub body: String,
    /// For a redirect after a change.
    pub location: Option<String>,
}

const HTML: &str = "text/html; charset=utf-8";
const MAX_BODY: usize = 64 * 1024;

/// Headers sent with every answer.
pub const SECURITY_HEADERS: [(&str, &str); 8] = [
    ("Content-Security-Policy", "default-src 'none'; style-src 'self'; form-action 'self'; frame-ancestors 'none'; base-uri 'none'"),
    ("X-Content-Type-Options", "nosniff"),
    ("X-Frame-Options", "DENY"),
    // Not `no-referrer`: with it, browsers send `Origin: null` on the page's
    // own forms and the origin check below would refuse them. `same-origin`
    // still sends nothing to any other site.
    ("Referrer-Policy", "same-origin"),
    ("Cache-Control", "no-store"),
    ("Cross-Origin-Opener-Policy", "same-origin"),
    ("Cross-Origin-Resource-Policy", "same-origin"),
    ("Permissions-Policy", "camera=(), microphone=(), geolocation=()"),
];

/// A random token of 32 bytes as hex.
pub fn new_token() -> Result<String, String> {
    use ring::rand::SecureRandom;
    let mut bytes = [0u8; 32];
    ring::rand::SystemRandom::new().fill(&mut bytes).map_err(|_| "could not get random bytes for the page token".to_string())?;
    Ok(hex(&bytes))
}

fn hex(bytes: &[u8]) -> String {
    bytes.iter().map(|b| format!("{b:02x}")).collect()
}

/// Fingerprint of a letter as shown, to notice a change before sending.
pub fn fingerprint(text: &str) -> String {
    hex(ring::digest::digest(&ring::digest::SHA256, text.as_bytes()).as_ref())
}

fn same_bytes(a: &str, b: &str) -> bool {
    a.len() == b.len() && a.bytes().zip(b.bytes()).fold(0u8, |acc, (x, y)| acc | (x ^ y)) == 0
}

/// HTML-escapes text for element content and attribute values.
pub fn esc(text: &str) -> String {
    let mut out = String::with_capacity(text.len());
    for c in text.chars() {
        match c {
            '&' => out.push_str("&amp;"),
            '<' => out.push_str("&lt;"),
            '>' => out.push_str("&gt;"),
            '"' => out.push_str("&quot;"),
            '\'' => out.push_str("&#39;"),
            c if c.is_control() && c != '\n' && c != '\t' => out.push(' '),
            c => out.push(c),
        }
    }
    out
}

fn day(date: NaiveDate) -> String {
    date.format("%-d %b %Y").to_string()
}

fn label_name(status: Status) -> &'static str {
    match status {
        Status::AutoReply => "Automatic reply",
        Status::Acknowledged => "Acknowledged",
        Status::IdRequested => "ID requested",
        Status::ClarificationRequested => "Clarification requested",
        Status::ExtensionClaimed => "More time claimed",
        Status::Answered => "Answered",
        Status::Refused => "Refused",
        Status::Deleted => "Deleted",
        Status::Undeliverable => "Not delivered",
        Status::PortalRequested => "Points to a form or portal",
        Status::Unclear => "Unclear",
    }
}

fn label_pill(status: Status) -> String {
    let tone = match status {
        Status::IdRequested | Status::ClarificationRequested | Status::Refused | Status::Undeliverable | Status::PortalRequested => "warn",
        Status::Answered | Status::Deleted => "good",
        _ => "plain",
    };
    format!(r#"<span class="pill {tone}">{}</span>"#, label_name(status))
}

fn kind_name(kind: &str) -> &'static str {
    match kind {
        "access" => "Access request",
        "erasure" => "Erasure request",
        "reminder" => "Reminder",
        "id_reply" | "id-reply" => "Reply to the ID request",
        "clarification_reply" | "clarification-reply" => "Answer to the company's question",
        _ => "Letter",
    }
}

fn letter_name(kind: LetterKind) -> &'static str {
    match kind {
        LetterKind::Access => "Access request",
        LetterKind::Erasure => "Erasure request",
        LetterKind::Reminder => "Reminder",
        LetterKind::IdReply => "Reply to the ID request",
        LetterKind::ClarificationReply => "Answer to the company's question",
    }
}

/// The deadline function's rule codes in plain words. A code not listed
/// here is shown as it is.
fn rule_text(code: &str) -> String {
    match code {
        "one_month_from_receipt" => "One month from the day the request arrived (Art. 12(3) GDPR).",
        "three_months_dsg_ekd" => "Three months from the day the request arrived (§ 16 Abs. 3 DSG-EKD, the church's data protection law).",
        "extension_not_applied_dsg_ekd" => "More time under the church law is not calculated: the date stays as it is.",
        "moved_to_next_working_day" => "The last day fell on a weekend or holiday, so it moves to the next working day.",
        "unconfirmed_replies_ignored" => "Replies you have not confirmed are not counted.",
        "acknowledgement_does_not_move_the_date" => "A confirmation of receipt does not move the date.",
        "closed_by_reply" => "A reply you confirmed closes the request.",
        "overdue" => "The last day has passed without a reply that closes the request.",
        "extension_notice_within_first_month_three_months_total" => {
            "The company claimed more time within the first month: three months in total."
        }
        "extension_notice_after_first_month_not_applied" => {
            "The company claimed more time after the first month had ended; that is not applied."
        }
        "extension_reasons_not_checked" => "Whether the company's reasons for more time hold up is not checked.",
        "id_requested_period_not_running" => "The company asked for proof of identity; no date is counted until you supply it.",
        "id_requested_new_month_from_proof" => "A full new month is counted from the day you supplied proof of identity.",
        "id_request_effect_on_period_is_unsettled" => {
            "How a request for ID affects the period is not settled in law; the tool takes the reading that is safest for the company."
        }
        "clarification_requested_effect_on_period_not_modelled" => {
            "A request for clarification may affect the period; the tool does not count that."
        }
        other => return other.to_string(),
    }
    .to_string()
}

fn matched_text(code: &str) -> &str {
    match code {
        "in_reply_to" => "it answers your letter directly",
        "references" => "it refers to your letter",
        "delivery_report" => "it is a delivery report quoting your letter",
        "sender_domain_and_subject" => "its sender's domain and subject (no direct reference to your letter)",
        other => other,
    }
}

fn who_name(who: &str) -> &'static str {
    match who {
        "rules" => "Rules",
        "model" => "Local model",
        "person" => "You",
        _ => "Nobody",
    }
}

impl WebResponse {
    fn page(status: u16, body: String) -> WebResponse {
        WebResponse { status, content_type: HTML, body, location: None }
    }

    fn redirect(location: String) -> WebResponse {
        WebResponse { status: 303, content_type: HTML, body: String::new(), location: Some(location) }
    }

    fn plain(status: u16, text: &str) -> WebResponse {
        WebResponse { status, content_type: "text/plain; charset=utf-8", body: text.to_string(), location: None }
    }
}

/// Fixed messages shown after a change. The address carries only the key.
fn notice(key: &str) -> Option<&'static str> {
    Some(match key {
        "confirmed" => "Label confirmed by you.",
        "changed" => "Label set by you and confirmed.",
        "accepted" => "Suggestion accepted by you and confirmed.",
        "sent" => "Sent. The message is recorded with this request.",
        _ => return None,
    })
}

impl App {
    fn base(&self) -> String {
        format!("/{}", self.token)
    }

    fn allowed_hosts(&self) -> [String; 2] {
        [format!("127.0.0.1:{}", self.port), format!("localhost:{}", self.port)]
    }

    fn allowed_origins(&self) -> [String; 2] {
        [format!("http://127.0.0.1:{}", self.port), format!("http://localhost:{}", self.port)]
    }

    /// Answers one request. Plain function, so the guards can be tested
    /// without a socket.
    pub fn handle(&self, request: &WebRequest<'_>) -> WebResponse {
        let host_ok = request.host.is_some_and(|h| self.allowed_hosts().iter().any(|a| a.eq_ignore_ascii_case(h.trim())));
        if !host_ok {
            return WebResponse::plain(421, "This page only answers on 127.0.0.1 or localhost.");
        }
        let (path, query) = request.url.split_once('?').unwrap_or((request.url, ""));
        let mut parts = path.trim_start_matches('/').splitn(2, '/');
        let token = parts.next().unwrap_or("");
        let rest = parts.next().unwrap_or("");
        if !same_bytes(token, &self.token) {
            return WebResponse::plain(404, "Not found.");
        }
        let post = match request.method {
            "GET" | "HEAD" => false,
            "POST" => true,
            _ => return WebResponse::plain(405, "Not allowed."),
        };
        if post {
            let origin_ok = request.origin.is_some_and(|o| self.allowed_origins().iter().any(|a| a == o.trim()));
            let site_ok = request.fetch_site.is_none_or(|s| s == "same-origin");
            if !origin_ok || !site_ok {
                return WebResponse::plain(403, "Changes are accepted only from this page itself.");
            }
            if request.body.len() > MAX_BODY {
                return WebResponse::plain(413, "Too much data.");
            }
        }
        let form: Vec<(String, String)> = form_urlencoded::parse(request.body).into_owned().collect();
        let field = |name: &str| form.iter().find(|(k, _)| k == name).map(|(_, v)| v.as_str());
        let done = form_urlencoded::parse(query.as_bytes()).find(|(k, _)| k == "done").and_then(|(_, v)| notice(&v));

        let segments: Vec<&str> = rest.split('/').filter(|s| !s.is_empty()).collect();
        let number = |text: &str| text.parse::<i64>().ok();
        let result = match (post, segments.as_slice()) {
            (false, []) => self.status_page(),
            (false, ["style.css"]) => {
                return WebResponse { status: 200, content_type: "text/css; charset=utf-8", body: STYLE.to_string(), location: None };
            }
            (false, ["request", id]) => match number(id) {
                Some(id) => self.request_page(id, done),
                None => Err(NotFound),
            },
            (false, ["reply", id]) => match number(id) {
                Some(id) => self.reply_page(id, done, None),
                None => Err(NotFound),
            },
            (true, ["reply", id, "decide"]) => match number(id) {
                Some(id) => self.decide(id, field("choice"), field("label")),
                None => Err(NotFound),
            },
            (false, ["letters"]) => self.letters_page(),
            (false, ["letter", id]) => match number(id) {
                Some(id) => self.letter_page(id, None),
                None => Err(NotFound),
            },
            (true, ["letter", id, "send"]) => match number(id) {
                Some(id) => self.send(id, field("typed").unwrap_or(""), field("seen").unwrap_or("")),
                None => Err(NotFound),
            },
            _ => Err(NotFound),
        };
        match result {
            Ok(response) => response,
            Err(NotFound) => WebResponse::page(404, self.frame("Not found", "", "<p>There is nothing at this address.</p>")),
        }
    }

    fn frame(&self, title: &str, nav: &str, content: &str) -> String {
        let base = self.base();
        let tab = |key: &str, href: &str, text: &str| {
            let current = if key == nav { r#" aria-current="page""# } else { "" };
            format!(r#"<a href="{base}{href}"{current}>{text}</a>"#)
        };
        let waiting = self.store.drafts().map(|d| d.iter().filter(|d| d.sent_on.is_none()).count()).unwrap_or(0);
        format!(
            r#"<!doctype html>
<html lang="en">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>{title} · Setaright</title>
<link rel="stylesheet" href="{base}/style.css">
</head>
<body>
<header class="top">
  <span class="brand">Setaright</span>
  <nav>{requests}{letters}</nav>
  <span class="today">{today}</span>
</header>
<main>
{content}
</main>
<footer>Runs on this computer only. Nothing on this page is sent anywhere unless you send a letter.</footer>
</body>
</html>
"#,
            title = esc(title),
            requests = tab("requests", "/", "Requests"),
            letters = tab("letters", "/letters", &format!("Letters not sent ({waiting})")),
            today = esc(&day((self.today)())),
        )
    }

    fn rows(&self) -> Result<Vec<StatusRow>, NotFound> {
        hub::status_rows(&self.store, (self.today)(), self.holidays).map_err(|_| NotFound)
    }

    fn status_page(&self) -> Result<WebResponse, NotFound> {
        let base = self.base();
        let rows = self.rows()?;
        let replies = self.store.replies(None).map_err(|_| NotFound)?;
        let mut html = String::from("<h1>Requests</h1>\n");

        let open: Vec<&StoredReply> = replies.iter().filter(|r| !r.confirmed).collect();
        if !open.is_empty() {
            html.push_str(&format!(
                r#"<section class="callout"><p><strong>{} {} wait for you.</strong> A label counts only once you have read the reply and confirmed it.</p><ul>"#,
                open.len(),
                if open.len() == 1 { "reply" } else { "replies" }
            ));
            for reply in &open {
                let company = rows.iter().find(|r| r.request_id == reply.request_id).map(|r| r.company.as_str()).unwrap_or("");
                let suggestion = reply
                    .open_suggestion()
                    .map(|s| format!(r#" <span class="pill accent">Suggestion: {}</span>"#, label_name(s.status)))
                    .unwrap_or_default();
                html.push_str(&format!(
                    r#"<li><a href="{base}/reply/{id}">Reply from {company}, {date}</a> {pill}{suggestion}</li>"#,
                    id = reply.id,
                    company = esc(company),
                    date = esc(&day(reply.received_on)),
                    pill = label_pill(reply.effective_status()),
                ));
            }
            html.push_str("</ul></section>\n");
        }

        if rows.is_empty() {
            html.push_str(r#"<p class="muted">No requests yet. A letter you send from here, or one you enter with <code>setaright request add</code>, shows up in this list.</p>"#);
            return Ok(WebResponse::page(200, self.frame("Requests", "requests", &html)));
        }
        html.push_str(r#"<div class="table"><div class="row head"><span>Company</span><span>Current label</span><span>Due</span><span>Overdue</span></div>"#);
        for row in &rows {
            let label = match row.label {
                None => r#"<span class="muted">No reply yet</span>"#.to_string(),
                Some(label) => {
                    let mut cell = label_pill(label);
                    if let Some(s) = row.suggested {
                        cell.push_str(&format!(r#" <span class="pill accent">Suggestion: {}</span>"#, label_name(s)));
                    }
                    let by = who_name(row.decided_by.as_deref().unwrap_or(""));
                    let confirmed = if row.confirmed == Some(true) { "confirmed by you" } else { "not confirmed" };
                    cell.push_str(&format!(r#"<p class="sub">{by}, {confirmed}</p>"#));
                    cell
                }
            };
            let due = match (row.state, row.due_date) {
                (DeadlineState::WaitingForPerson, _) => r#"<span class="muted">Waiting for your proof</span>"#.to_string(),
                (DeadlineState::Closed, Some(date)) => format!(r#"{} <span class="muted">(closed)</span>"#, esc(&day(date))),
                (DeadlineState::Closed, None) => "Closed".to_string(),
                (_, Some(date)) => esc(&day(date)),
                (_, None) => "–".to_string(),
            };
            let overdue = if row.overdue { r#"<span class="pill bad">Yes</span>"# } else { "No" };
            let highlight = if row.suggested.is_some() || row.confirmed == Some(false) { " attention" } else { "" };
            html.push_str(&format!(
                r#"<a class="row{highlight}" href="{base}/request/{id}"><span>{company}<p class="sub">{kind}, sent {sent}</p></span><span>{label}</span><span>{due}</span><span>{overdue}</span></a>"#,
                id = row.request_id,
                company = esc(&row.company),
                kind = kind_name(&row.kind),
                sent = esc(&day(row.sent_on)),
            ));
        }
        html.push_str("</div>\n");
        html.push_str(r#"<p class="note">Due dates follow Art. 12(3) GDPR and count only labels you confirmed. “Overdue” states what the calendar says, not that a company broke the law.</p>"#);
        Ok(WebResponse::page(200, self.frame("Requests", "requests", &html)))
    }

    fn request_page(&self, id: i64, done: Option<&str>) -> Result<WebResponse, NotFound> {
        let base = self.base();
        let rows = self.rows()?;
        let row = rows.iter().find(|r| r.request_id == id).ok_or(NotFound)?;
        let request = self.store.requests().map_err(|_| NotFound)?.into_iter().find(|r| r.id == id).ok_or(NotFound)?;
        let mut html = String::new();
        if let Some(text) = done {
            html.push_str(&format!(r#"<p class="done">{}</p>"#, esc(text)));
        }
        html.push_str(&format!(
            r#"<p class="crumb"><a href="{base}/">Requests</a></p><h1>{company}</h1><p class="sub">{kind}, sent {sent}</p>"#,
            company = esc(&row.company),
            kind = kind_name(&row.kind),
            sent = esc(&day(row.sent_on)),
        ));
        html.push_str(r#"<section class="card"><table class="facts">"#);
        html.push_str(&format!(r#"<tr><th>Written to</th><td>{}</td></tr>"#, esc(&row.to_address)));
        if !request.address_source.is_empty() {
            html.push_str(&format!(r#"<tr><th>Address from</th><td>{}</td></tr>"#, esc(&request.address_source)));
        }
        let due = match (row.state, row.due_date) {
            (DeadlineState::WaitingForPerson, _) => "Waiting for your proof of identity".to_string(),
            (DeadlineState::Closed, Some(date)) => format!("{} (closed)", day(date)),
            (DeadlineState::Closed, None) => "Closed".to_string(),
            (_, Some(date)) => day(date),
            (_, None) => "–".to_string(),
        };
        html.push_str(&format!(r#"<tr><th>Due</th><td>{}</td></tr>"#, esc(&due)));
        html.push_str(&format!(
            r#"<tr><th>Overdue</th><td>{}</td></tr>"#,
            if row.overdue { r#"<span class="pill bad">Yes, by the calendar</span>"# } else { "No" }
        ));
        html.push_str("</table>");
        if !row.rules_applied.is_empty() || !row.notes.is_empty() {
            html.push_str(r#"<p class="label">How the date was worked out</p><ul class="small">"#);
            for line in row.rules_applied.iter().chain(row.notes.iter()) {
                html.push_str(&format!("<li>{}</li>", esc(&rule_text(line))));
            }
            html.push_str("</ul>");
        }
        if row.overdue && row.sent_by_tool {
            html.push_str(&format!(
                r#"<p class="small">A reminder with the fixed text can be drafted at the command line: <code>setaright draft reminder --request {id}</code>. It is sent only after you have read it here and confirmed it.</p>"#
            ));
        }
        html.push_str("</section>");

        html.push_str(r#"<h2>Replies</h2>"#);
        let replies = self.store.replies(Some(id)).map_err(|_| NotFound)?;
        if replies.is_empty() {
            html.push_str(r#"<p class="muted">No reply has arrived for this request.</p>"#);
        } else {
            html.push_str(r#"<div class="table">"#);
            for reply in &replies {
                let state = if reply.confirmed { "confirmed by you" } else { "not confirmed" };
                let suggestion = reply
                    .open_suggestion()
                    .map(|s| format!(r#" <span class="pill accent">Suggestion: {}</span>"#, label_name(s.status)))
                    .unwrap_or_default();
                html.push_str(&format!(
                    r#"<a class="row two" href="{base}/reply/{rid}"><span>{date}<p class="sub">{sender}</p></span><span>{pill}{suggestion}<p class="sub">{who}, {state}</p></span></a>"#,
                    rid = reply.id,
                    date = esc(&day(reply.received_on)),
                    sender = esc(&reply.sender),
                    pill = label_pill(reply.effective_status()),
                    who = who_name(&hub::who_decided(reply)),
                ));
            }
            html.push_str("</div>");
        }

        html.push_str(r#"<h2>Sent for this request</h2>"#);
        if row.sent.is_empty() {
            html.push_str(&format!(
                r#"<p class="small muted">Entered by hand, not sent by this tool. Replies are matched against &lt;{}&gt;.</p>"#,
                esc(&row.message_id)
            ));
        } else {
            html.push_str(r#"<ul class="small">"#);
            for message in &row.sent {
                html.push_str(&format!(
                    "<li>{} · {} to {} · &lt;{}&gt;</li>",
                    esc(&day(message.sent_on)),
                    kind_name(&message.kind),
                    esc(&message.to_address),
                    esc(&message.message_id)
                ));
            }
            html.push_str("</ul>");
        }
        Ok(WebResponse::page(200, self.frame(&row.company, "requests", &html)))
    }

    fn reply_page(&self, id: i64, done: Option<&str>, problem: Option<&str>) -> Result<WebResponse, NotFound> {
        let base = self.base();
        let reply = self.store.replies(None).map_err(|_| NotFound)?.into_iter().find(|r| r.id == id).ok_or(NotFound)?;
        let request = self.store.requests().map_err(|_| NotFound)?.into_iter().find(|r| r.id == reply.request_id);
        let email = Email::parse(&self.store.reply_raw(id).map_err(|_| NotFound)?);

        let mut html = String::new();
        if let Some(text) = done {
            html.push_str(&format!(r#"<p class="done">{}</p>"#, esc(text)));
        }
        if let Some(text) = problem {
            html.push_str(&format!(r#"<p class="problem">{}</p>"#, esc(text)));
        }
        match &request {
            Some(r) => html.push_str(&format!(
                r#"<p class="crumb"><a href="{base}/">Requests</a> › <a href="{base}/request/{rid}">{company}</a></p>"#,
                rid = r.id,
                company = esc(&r.company)
            )),
            None => html.push_str(&format!(r#"<p class="crumb"><a href="{base}/">Requests</a></p>"#)),
        }

        // Left: the reply as a person would read it.
        let suggestion = reply.open_suggestion();
        let quote = suggestion.map(|s| s.evidence.as_str()).unwrap_or(reply.evidence.as_str());
        let found = (!quote.is_empty()).then(|| hub::find_quote(&email.body, quote)).flatten();
        let body = if email.body.trim().is_empty() {
            r#"<span class="muted">(no text)</span>"#.to_string()
        } else {
            match &found {
                Some(range) => format!(
                    "{}<mark>{}</mark>{}",
                    esc(&email.body[..range.start]),
                    esc(&email.body[range.clone()]),
                    esc(&email.body[range.end..])
                ),
                None => esc(&email.body),
            }
        };
        let mut left = format!(
            r#"<section class="card"><p class="label">Reply from {sender}, {date}</p><p class="subject">{subject}</p><div class="letter">{body}</div>"#,
            sender = esc(&reply.sender),
            date = esc(&day(reply.received_on)),
            subject = esc(&reply.subject),
        );
        if found.is_some() {
            left.push_str(r#"<p class="small muted">The marked passage is what the label rests on.</p>"#);
        } else if !quote.is_empty() {
            left.push_str(&format!(
                r#"<p class="small">The quote the label rests on is not in the text above; it is from the subject or a header line: <q>{}</q></p>"#,
                esc(quote)
            ));
        }
        if email.quote_removed {
            left.push_str(r#"<p class="small muted">The earlier message quoted below the reply is not shown.</p>"#);
        }
        if !email.hidden_text.is_empty() {
            left.push_str(r#"<div class="hidden"><p><strong>This e-mail hides text</strong> that a mail program would not show. The engine did not read it. It says:</p><ul>"#);
            for hidden in &email.hidden_text {
                left.push_str(&format!("<li>{}</li>", esc(hidden)));
            }
            left.push_str("</ul></div>");
        }
        left.push_str(&format!(
            r#"<p class="small muted">Tied to this request because {}.</p></section>"#,
            esc(matched_text(&reply.matched_by))
        ));

        // Right: what the engine made of it and what the person can do.
        let mut right = String::from(r#"<section class="card side">"#);
        let label = reply.effective_status();
        right.push_str(&format!(
            r#"<p class="label">Label</p><p class="big">{}</p><p class="sub">{}, {}</p>"#,
            label_name(label),
            who_name(&hub::who_decided(&reply)),
            if reply.confirmed { "confirmed by you" } else { "not confirmed" }
        ));
        if reply.corrected_status.is_some() {
            right.push_str(&format!(r#"<p class="small muted">You changed it from {}.</p>"#, label_name(reply.status)));
        }
        if !reply.flags.is_empty() {
            right.push_str(&format!(r#"<p class="small">Flags: {}</p>"#, esc(&reply.flags.join(", "))));
        }
        let action = format!("{base}/reply/{id}/decide");
        if let Some(s) = suggestion {
            right.push_str(&format!(
                r#"<div class="suggest"><p class="label">The local model suggests</p><p class="big">{name}</p><p class="small">Based on the marked passage. It counts for nothing until you decide.</p><form method="post" action="{action}"><input type="hidden" name="choice" value="accept"><button class="primary" type="submit">Accept: {name}</button></form></div>"#,
                name = label_name(s.status),
            ));
        }
        if !reply.confirmed {
            right.push_str(&format!(
                r#"<form method="post" action="{action}"><input type="hidden" name="choice" value="agree"><button type="submit"{primary}>Confirm: {name}</button></form>"#,
                name = label_name(label),
                primary = if suggestion.is_some() { "" } else { r#" class="primary""# },
            ));
        }
        right.push_str(&format!(
            r#"<form method="post" action="{action}" class="choose"><input type="hidden" name="choice" value="label"><label for="label">{text}</label><select id="label" name="label">"#,
            text = if reply.confirmed { "Change the label" } else { "Or choose another label" }
        ));
        for status in Status::ALL {
            let selected = if status == label { " selected" } else { "" };
            right.push_str(&format!(r#"<option value="{}"{selected}>{}</option>"#, status.as_str(), label_name(status)));
        }
        right.push_str(r#"</select><button type="submit">Set this label</button></form>"#);
        right.push_str(r#"<p class="small muted">Only confirmed labels move a due date or close a request. Labels are a fixed list; the tool gives no advice on what to do next.</p></section>"#);

        html.push_str(&format!(r#"<div class="split">{left}{right}</div>"#));
        Ok(WebResponse::page(200, self.frame(&format!("Reply #{id}"), "requests", &html)))
    }

    fn decide(&self, id: i64, choice: Option<&str>, label: Option<&str>) -> Result<WebResponse, NotFound> {
        let reply = self.store.replies(None).map_err(|_| NotFound)?.into_iter().find(|r| r.id == id).ok_or(NotFound)?;
        let (corrected, key) = match choice {
            Some("agree") if !reply.confirmed => (None, "confirmed"),
            Some("accept") => match reply.open_suggestion() {
                Some(s) => (Some(s.status), "accepted"),
                None => return self.reply_page(id, None, Some("There is no open suggestion to accept.")),
            },
            Some("label") => match label.and_then(Status::parse) {
                Some(status) if status == reply.status => (None, "changed"),
                Some(status) => (Some(status), "changed"),
                None => return self.reply_page(id, None, Some("That is not one of the fixed labels.")),
            },
            _ => return self.reply_page(id, None, Some("Nothing was changed.")),
        };
        match self.store.confirm(id, corrected) {
            Ok(()) => Ok(WebResponse::redirect(format!("{}/reply/{id}?done={key}", self.base()))),
            Err(e) => self.reply_page(id, None, Some(&e)),
        }
    }

    fn letters_page(&self) -> Result<WebResponse, NotFound> {
        let base = self.base();
        let drafts: Vec<Draft> = self.store.drafts().map_err(|_| NotFound)?.into_iter().filter(|d| d.sent_on.is_none()).collect();
        let mut html = String::from("<h1>Letters not sent</h1>");
        if drafts.is_empty() {
            html.push_str(r#"<p class="muted">No letter is waiting. Letters are drafted at the command line, for example <code>setaright draft access --account LABEL --company-slug SLUG</code>, and then read and sent here.</p>"#);
        } else {
            html.push_str(r#"<div class="table"><div class="row head two"><span>Letter</span><span>To</span></div>"#);
            for draft in &drafts {
                html.push_str(&format!(
                    r#"<a class="row two" href="{base}/letter/{id}"><span>{kind} to {company}<p class="sub">Drafted {date}</p></span><span>{to}</span></a>"#,
                    id = draft.id,
                    kind = letter_name(draft.kind),
                    company = esc(&draft.company),
                    date = esc(&day(draft.created_on)),
                    to = esc(&draft.to_address),
                ));
            }
            html.push_str("</div>");
        }
        Ok(WebResponse::page(200, self.frame("Letters not sent", "letters", &html)))
    }

    fn letter_page(&self, id: i64, problem: Option<&str>) -> Result<WebResponse, NotFound> {
        let base = self.base();
        let draft = self.store.draft(id).map_err(|_| NotFound)?;
        let account = self.store.account_by_id(draft.account_id).map_err(|_| NotFound)?;
        let message = letters::outgoing(&self.store, &draft, &account).map_err(|_| NotFound)?;
        let review = letters::preview(&self.store, id).map_err(|_| NotFound)?;

        let mut html = format!(r#"<p class="crumb"><a href="{base}/letters">Letters not sent</a></p>"#);
        if let Some(text) = problem {
            html.push_str(&format!(r#"<p class="problem">{}</p>"#, esc(text)));
        }
        let state = match draft.sent_on {
            Some(date) => format!(r#"<span class="pill good">Sent {}</span>"#, esc(&day(date))),
            None => r#"<span class="pill warn">Not sent yet</span>"#.to_string(),
        };
        html.push_str(&format!(
            r#"<section class="card"><div class="titlebar"><h1>{kind} to {company}</h1>{state}</div><table class="facts">"#,
            kind = letter_name(draft.kind),
            company = esc(&draft.company),
        ));
        html.push_str(&format!(
            r#"<tr><th>From</th><td>{} &lt;{}&gt;</td></tr><tr><th>To</th><td>{}</td></tr><tr><th>Subject</th><td>{}</td></tr>"#,
            esc(&message.from_name),
            esc(&message.from_address),
            esc(&message.to_address),
            esc(&message.subject)
        ));
        if let Some(reply_to) = &message.in_reply_to {
            html.push_str(&format!(r#"<tr><th>In reply to</th><td>&lt;{}&gt;</td></tr>"#, esc(reply_to)));
        }
        if !draft.address_source.is_empty() {
            html.push_str(&format!(r#"<tr><th>Address from</th><td>{}</td></tr>"#, esc(&draft.address_source)));
        }
        html.push_str(&format!(r#"<tr><th>Letter text</th><td>{}</td></tr></table>"#, esc(&draft.template)));
        html.push_str(&format!(r#"<div class="letter boxed">{}</div>"#, esc(&message.body)));
        html.push_str(r#"<p class="small muted">The text above is the whole message. Only your name, your address, the company and dates were filled into the letter text named above; the tool does not write or change sentences.</p>"#);

        if draft.sent_on.is_none() {
            let phrase = letters::confirmation_phrase(id);
            html.push_str(&format!(
                r#"<form method="post" action="{base}/letter/{id}/send" class="send"><input type="hidden" name="seen" value="{seen}"><label for="typed">To send exactly this one message, type <code>{phrase}</code></label><div class="sendrow"><input id="typed" name="typed" type="text" autocomplete="off" spellcheck="false" required><button class="primary" type="submit">Send this one message</button><a class="button" href="{base}/letters">Keep as draft</a></div><p class="small muted">It goes out from your own mailbox ({account}, {host}). For a new request the one-month period starts the day it is sent.</p></form>"#,
                seen = fingerprint(&review),
                phrase = esc(&phrase),
                account = esc(&account.label),
                host = esc(&account.smtp_host),
            ));
        }
        html.push_str("</section>");
        Ok(WebResponse::page(200, self.frame(&format!("Letter #{id}"), "letters", &html)))
    }

    fn send(&self, id: i64, typed: &str, seen: &str) -> Result<WebResponse, NotFound> {
        let draft = self.store.draft(id).map_err(|_| NotFound)?;
        if draft.sent_on.is_some() {
            return self.letter_page(id, Some("This letter was already sent. It is not sent again."));
        }
        let account = self.store.account_by_id(draft.account_id).map_err(|_| NotFound)?;
        let secrets = (self.secrets_for)(&account);
        let mut changed = false;
        let outcome =
            letters::send_draft(&self.store, secrets.as_ref(), id, (self.today)(), self.local_test_ca.as_deref(), |review, _phrase| {
                if same_bytes(&fingerprint(review), seen) {
                    typed.to_string()
                } else {
                    changed = true;
                    String::new()
                }
            });
        match outcome {
            Ok(SendOutcome::Sent { request_id, .. }) => {
                Ok(WebResponse::redirect(format!("{}/request/{request_id}?done=sent", self.base())))
            }
            Ok(SendOutcome::NotConfirmed) if changed => {
                self.letter_page(id, Some("Not sent: the letter changed after this page was opened. Read it again below."))
            }
            Ok(SendOutcome::NotConfirmed) => {
                self.letter_page(id, Some(&format!("Not sent: type exactly “{}” to send this letter.", letters::confirmation_phrase(id))))
            }
            Err(e) => self.letter_page(id, Some(&format!("Not sent: {e}"))),
        }
    }
}

/// Nothing at this address.
struct NotFound;

/// Opens the listening socket on this machine only. Port 0 picks a free one.
pub fn bind(port: u16) -> Result<(tiny_http::Server, u16), String> {
    let server = tiny_http::Server::http(("127.0.0.1", port)).map_err(|e| format!("could not listen on 127.0.0.1:{port}: {e}"))?;
    let port = server.server_addr().to_ip().map(|a| a.port()).ok_or_else(|| "the server has no IP address".to_string())?;
    Ok((server, port))
}

fn header<'a>(request: &'a tiny_http::Request, name: &'static str) -> Option<&'a str> {
    request.headers().iter().find(|h| h.field.equiv(name)).map(|h| h.value.as_str())
}

/// Answers requests one after the other until the process is stopped.
pub fn run(server: tiny_http::Server, app: &App) {
    for mut request in server.incoming_requests() {
        let local = request.remote_addr().is_some_and(|a| a.ip().is_loopback());
        let mut body = Vec::new();
        let too_big = request.as_reader().take(MAX_BODY as u64 + 1).read_to_end(&mut body).is_err() || body.len() > MAX_BODY;
        let response = if !local {
            WebResponse::plain(403, "This page only answers this computer.")
        } else if too_big {
            WebResponse::plain(413, "Too much data.")
        } else {
            let method = request.method().as_str().to_string();
            let url = request.url().to_string();
            app.handle(&WebRequest {
                method: &method,
                url: &url,
                host: header(&request, "Host"),
                origin: header(&request, "Origin"),
                fetch_site: header(&request, "Sec-Fetch-Site"),
                body: &body,
            })
        };
        let mut answer = tiny_http::Response::from_string(response.body).with_status_code(response.status);
        let mut headers: Vec<(&str, String)> = vec![("Content-Type", response.content_type.to_string())];
        headers.extend(SECURITY_HEADERS.iter().map(|(k, v)| (*k, v.to_string())));
        if let Some(location) = response.location {
            headers.push(("Location", location));
        }
        for (name, value) in headers {
            if let Ok(h) = tiny_http::Header::from_bytes(name.as_bytes(), value.as_bytes()) {
                answer.add_header(h);
            }
        }
        let _ = request.respond(answer);
    }
}

const STYLE: &str = r#":root{--bg:#f6f5f2;--surface:#ffffff;--surface-2:#f0eee9;--text:#1d1d1b;--muted:#6b6a65;--border:#dddad2;--accent:#2f5bd3;--accent-bg:#e7edfb;--good:#1f6b43;--good-bg:#e3f2e8;--warn:#8a5a00;--warn-bg:#fbf0d9;--bad:#a32020;--bad-bg:#fbe4e2;--mark:#fff1a6;--radius:8px}
@media (prefers-color-scheme:dark){:root{--bg:#161615;--surface:#201f1d;--surface-2:#2a2926;--text:#ecebe6;--muted:#a09e96;--border:#3a3935;--accent:#8fb0ff;--accent-bg:#22304f;--good:#8fd6ab;--good-bg:#1c3326;--warn:#f0c46b;--warn-bg:#3a2e14;--bad:#ff9a92;--bad-bg:#43201d;--mark:#5c4f10}}
*{box-sizing:border-box}
body{margin:0;background:var(--bg);color:var(--text);font:15px/1.5 -apple-system,BlinkMacSystemFont,"Segoe UI",Helvetica,Arial,sans-serif}
a{color:var(--accent)}
.top{display:flex;align-items:center;gap:20px;padding:12px 24px;border-bottom:1px solid var(--border);background:var(--surface)}
.brand{font-weight:600}
.top nav{display:flex;gap:16px;flex:1}
.top nav a{text-decoration:none;color:var(--muted);padding:4px 0}
.top nav a[aria-current=page]{color:var(--text);border-bottom:2px solid var(--accent)}
.today{color:var(--muted);font-size:13px}
main{max-width:1080px;margin:0 auto;padding:20px 24px 40px}
footer{max-width:1080px;margin:0 auto;padding:0 24px 24px;color:var(--muted);font-size:12px}
h1{font-size:22px;font-weight:600;margin:4px 0 12px}
h2{font-size:16px;font-weight:600;margin:24px 0 8px}
.crumb{font-size:13px;margin:0 0 4px;color:var(--muted)}
.sub{font-size:12px;color:var(--muted);margin:2px 0 0}
.muted{color:var(--muted)}
.small{font-size:13px}
.note{font-size:12px;color:var(--muted);margin:8px 2px 0}
.label{font-size:12px;color:var(--muted);margin:0 0 4px}
.big{font-size:18px;font-weight:600;margin:0}
.subject{font-weight:600;margin:0 0 10px}
code{font:13px ui-monospace,SFMono-Regular,Menlo,monospace;background:var(--surface-2);padding:1px 5px;border-radius:4px}
.table{border:1px solid var(--border);border-radius:12px;overflow:hidden;background:var(--surface)}
.row{display:grid;grid-template-columns:minmax(0,1.5fr) minmax(0,1.7fr) minmax(0,1.1fr) 80px;gap:12px;align-items:center;padding:10px 14px;border-bottom:1px solid var(--border);color:inherit;text-decoration:none}
.row.two{grid-template-columns:minmax(0,1fr) minmax(0,1.4fr)}
.row:last-child{border-bottom:none}
a.row:hover{background:var(--surface-2)}
.row.head{font-size:12px;color:var(--muted);background:var(--surface-2)}
.row.attention{background:var(--accent-bg)}
.pill{display:inline-block;font-size:12px;padding:2px 9px;border-radius:var(--radius);background:var(--surface-2);color:var(--muted);white-space:nowrap}
.pill.good{background:var(--good-bg);color:var(--good)}
.pill.warn{background:var(--warn-bg);color:var(--warn)}
.pill.bad{background:var(--bad-bg);color:var(--bad)}
.pill.accent{background:var(--accent-bg);color:var(--accent)}
.card{background:var(--surface);border:1px solid var(--border);border-radius:12px;padding:16px 20px;margin:0 0 12px}
.callout{background:var(--accent-bg);border-radius:12px;padding:12px 16px;margin:0 0 16px}
.callout p{margin:0 0 6px}.callout ul{margin:0;padding-left:20px}
.done{background:var(--good-bg);color:var(--good);border-radius:var(--radius);padding:8px 12px}
.problem{background:var(--bad-bg);color:var(--bad);border-radius:var(--radius);padding:8px 12px}
.split{display:grid;grid-template-columns:minmax(0,1.4fr) minmax(0,1fr);gap:12px;align-items:start}
.letter{white-space:pre-wrap;overflow-wrap:anywhere;font-size:14px;line-height:1.6}
.letter.boxed{border:1px solid var(--border);border-radius:var(--radius);padding:14px 16px;margin:12px 0 8px}
mark{background:var(--mark);color:inherit;padding:0 1px}
.hidden{border:1px dashed var(--warn);border-radius:var(--radius);padding:8px 12px;margin-top:12px;font-size:13px}
.suggest{border-top:1px solid var(--border);border-bottom:1px solid var(--border);margin:12px 0;padding:12px 0}
.side form{margin:10px 0}
.choose{display:flex;flex-direction:column;gap:6px}
.facts{width:100%;border-collapse:collapse;font-size:14px}
.facts th{width:120px;text-align:left;font-weight:normal;color:var(--muted);padding:3px 0;vertical-align:top}
.facts td{padding:3px 0;overflow-wrap:anywhere}
.titlebar{display:flex;align-items:center;justify-content:space-between;gap:12px}
.titlebar h1{margin:0 0 8px}
.send{border-top:1px solid var(--border);margin-top:14px;padding-top:14px}
.sendrow{display:flex;gap:10px;flex-wrap:wrap;align-items:center;margin:8px 0}
input[type=text],select{font:inherit;padding:7px 10px;border:1px solid var(--border);border-radius:var(--radius);background:var(--surface);color:var(--text)}
button,.button{font:inherit;padding:7px 14px;border:1px solid var(--border);border-radius:var(--radius);background:var(--surface);color:var(--text);cursor:pointer;text-decoration:none;display:inline-block}
button.primary{background:var(--accent);border-color:var(--accent);color:#fff}
@media (prefers-color-scheme:dark){button.primary{color:#0e1a33}}
@media (max-width:720px){.split{grid-template-columns:1fr}.row{grid-template-columns:1fr 1fr}.row.head{display:none}.top{flex-wrap:wrap;padding:12px 16px}main{padding:16px}}
"#;
