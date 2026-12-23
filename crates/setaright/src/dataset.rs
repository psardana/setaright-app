// SPDX-License-Identifier: GPL-3.0-or-later
//! Checks and exports made-up e-mails for training the reply model.
//!
//! The e-mails come from `tools/finetune/generate.py`. Everything here uses the
//! engine's own steps (parsing, hidden text, rules, evidence check, prompt), so
//! that the model is trained on exactly what it sees in the app.

use serde::{Deserialize, Serialize};
use serde_json::json;
use setaright_reply::email::Email;
use setaright_reply::labels::{EvidenceSource, IdKind, Status};
use setaright_reply::rules::{self, RuleOutcome};
use setaright_reply::{evidence, extract, model};
use std::collections::hash_map::DefaultHasher;
use std::collections::{BTreeMap, HashSet};
use std::fmt::Write as _;
use std::hash::{Hash, Hasher};
use std::path::{Path, PathBuf};

/// One line of `examples.jsonl` and `kept.jsonl`.
#[derive(Debug, Clone, Serialize, Deserialize)]
pub struct Example {
    pub id: String,
    pub lang: String,
    pub status: Status,
    pub evidence: String,
    #[serde(default)]
    pub ticket_number: String,
    /// `none` unless the status is `id_requested`.
    pub id_kind: String,
    /// Other statuses that are also in the e-mail.
    #[serde(default)]
    pub also: Vec<Status>,
    #[serde(default)]
    pub scenario: String,
    /// The whole message, as a mail program would save it.
    pub raw: String,
}

/// Two e-mails count as near-duplicates from this share of common
/// three-word sequences on. Stricter against the test sets.
const SAME_AS_TEST: f64 = 0.25;
const SAME_AS_OTHER: f64 = 0.5;

/// Hashes of all three-word sequences of a text, without case and punctuation.
fn sequences(text: &str) -> HashSet<u64> {
    let words: Vec<String> =
        text.to_lowercase().split(|c: char| !c.is_alphanumeric()).filter(|w| !w.is_empty()).map(str::to_string).collect();
    words
        .windows(3)
        .map(|w| {
            let mut hasher = DefaultHasher::new();
            w.hash(&mut hasher);
            hasher.finish()
        })
        .collect()
}

/// Share of common sequences: 0 for nothing in common, 1 for the same text.
fn overlap(a: &HashSet<u64>, b: &HashSet<u64>) -> f64 {
    if a.is_empty() || b.is_empty() {
        return 0.0;
    }
    let common = a.intersection(b).count() as f64;
    common / (a.len() + b.len()) as f64 / (1.0 - common / (a.len() + b.len()) as f64)
}

/// Why an example cannot be used, or `None`. Says nothing about duplicates.
/// `for_test` leaves out the checks that depend on what the rules do: a test
/// set has to keep the e-mails the engine gets wrong.
fn problem(example: &Example, email: &Email, for_test: bool) -> Option<&'static str> {
    if email.body.trim().is_empty() {
        return Some("empty");
    }
    let quote = evidence::verify(email, &example.evidence);
    if !quote.is_some_and(|q| q.source != EvidenceSource::Header) {
        return Some("quote_not_in_email");
    }
    let kind = IdKind::parse(&example.id_kind);
    if (example.status == Status::IdRequested) != kind.is_some() {
        return Some("id_kind_does_not_fit");
    }
    if example.ticket_number.is_empty() {
        if extract::ticket_number(email).is_some() {
            return Some("unplanned_ticket_number");
        }
    } else if !evidence::appears_in_text(email, &example.ticket_number) {
        return Some("ticket_number_missing");
    }
    if for_test {
        return None;
    }
    if rules::has_instruction_like_text(email) {
        return Some("instruction_like_text");
    }
    match rules::apply(email) {
        RuleOutcome::Decided(d) if d.status != example.status => Some("rules_say_otherwise"),
        _ => None,
    }
}

pub fn read_examples(path: &Path) -> Result<Vec<Example>, String> {
    let text = std::fs::read_to_string(path).map_err(|e| format!("{}: {e}", path.display()))?;
    text.lines()
        .enumerate()
        .filter(|(_, line)| !line.trim().is_empty())
        .map(|(n, line)| serde_json::from_str(line).map_err(|e| format!("{} line {}: {e}", path.display(), n + 1)))
        .collect()
}

fn write_lines(path: &Path, lines: &[String]) -> Result<(), String> {
    let mut text = lines.join("\n");
    text.push('\n');
    std::fs::write(path, text).map_err(|e| format!("{}: {e}", path.display()))
}

/// Result of [`sort_out`]: what stays, and each dropped id with its reason.
pub struct Sorted {
    pub kept: Vec<Example>,
    pub dropped: Vec<(String, &'static str)>,
    /// How many of the kept ones the rules decide on their own.
    pub decided_by_rules: usize,
}

/// Applies all checks. `tests` are the texts of the test sets; `rule_share`
/// is the largest share of kept e-mails that the rules decide without the
/// model (the app never shows those to it).
pub fn sort_out(examples: Vec<Example>, tests: &[String], rule_share: f64, for_test: bool) -> Sorted {
    let tests: Vec<HashSet<u64>> = tests.iter().map(|t| sequences(t)).collect();
    let mut seen: BTreeMap<String, Vec<HashSet<u64>>> = BTreeMap::new();
    let mut open = Vec::new();
    let mut by_rules = Vec::new();
    let mut dropped = Vec::new();
    for (n, example) in examples.into_iter().enumerate() {
        let email = Email::parse(example.raw.as_bytes());
        if let Some(reason) = problem(&example, &email, for_test) {
            dropped.push((example.id, reason));
            continue;
        }
        let own = sequences(&email.body);
        if tests.iter().any(|t| overlap(t, &own) >= SAME_AS_TEST) {
            dropped.push((example.id, "too_close_to_a_test_email"));
            continue;
        }
        let others = seen.entry(example.lang.clone()).or_default();
        if others.iter().any(|o| overlap(o, &own) >= SAME_AS_OTHER) {
            dropped.push((example.id, "too_close_to_another"));
            continue;
        }
        others.push(own);
        match rules::apply(&email) {
            RuleOutcome::Decided(_) => by_rules.push((n, example)),
            RuleOutcome::Undecided(_) => open.push((n, example)),
        }
    }
    let most = if for_test || rule_share >= 1.0 { by_rules.len() } else { (open.len() as f64 * rule_share / (1.0 - rule_share)) as usize };
    for (_, example) in by_rules.iter().skip(most) {
        dropped.push((example.id.clone(), "decided_by_rules"));
    }
    by_rules.truncate(most);
    let decided_by_rules = by_rules.len();
    let mut kept = open;
    kept.extend(by_rules);
    kept.sort_by_key(|(n, _)| *n);
    Sorted { kept: kept.into_iter().map(|(_, e)| e).collect(), dropped, decided_by_rules }
}

/// Number of examples per label and language, as a Markdown table.
fn table(examples: &[Example]) -> String {
    let langs: Vec<&str> = examples.iter().map(|e| e.lang.as_str()).collect::<std::collections::BTreeSet<_>>().into_iter().collect();
    let mut out = format!("| Label | {} | All |\n|---|{}---|\n", langs.join(" | "), "---|".repeat(langs.len()));
    let count = |status: Option<Status>, lang: Option<&str>| {
        examples.iter().filter(|e| status.is_none_or(|s| s == e.status) && lang.is_none_or(|l| l == e.lang)).count()
    };
    for status in Status::ALL.into_iter().map(Some).chain([None]) {
        let name = status.map_or("All".to_string(), |s| format!("`{s}`"));
        let cells: Vec<String> = langs.iter().map(|l| count(status, Some(l)).to_string()).collect();
        let _ = writeln!(out, "| {name} | {} | {} |", cells.join(" | "), count(status, None));
    }
    out
}

/// The body texts of a test set folder (`labels.jsonl` and its e-mails).
fn test_texts(folder: &Path) -> Result<Vec<String>, String> {
    crate::evaluation::load_cases(folder)?
        .iter()
        .map(|case| {
            let path = folder.join(&case.file);
            let raw = std::fs::read(&path).map_err(|e| format!("{}: {e}", path.display()))?;
            Ok(Email::parse(&raw).body)
        })
        .collect()
}

/// `setaright dataset check`: reads `examples.jsonl` in the folder, writes
/// `kept.jsonl`, `dropped.jsonl` and `summary.md` next to it.
pub fn check(folder: &Path, against: &[PathBuf], rule_share: f64, for_test: bool) -> Result<(), String> {
    if !(0.0..=1.0).contains(&rule_share) {
        return Err("the share must be between 0 and 1".to_string());
    }
    let examples = read_examples(&folder.join("examples.jsonl"))?;
    let total = examples.len();
    let mut tests = Vec::new();
    for set in against {
        tests.extend(test_texts(set)?);
    }
    let sorted = sort_out(examples, &tests, rule_share, for_test);
    let to_line = |e: &Example| serde_json::to_string(e).map_err(|e| e.to_string());
    let kept = sorted.kept.iter().map(to_line).collect::<Result<Vec<_>, _>>()?;
    write_lines(&folder.join("kept.jsonl"), &kept)?;
    let dropped: Vec<String> = sorted.dropped.iter().map(|(id, reason)| json!({ "id": id, "reason": reason }).to_string()).collect();
    write_lines(&folder.join("dropped.jsonl"), &dropped)?;

    let mut reasons: BTreeMap<&str, usize> = BTreeMap::new();
    for (_, reason) in &sorted.dropped {
        *reasons.entry(reason).or_default() += 1;
    }
    let mut summary = format!(
        "{total} e-mails, {} kept ({} of them decided by the rules), {} dropped. Compared with {} test e-mails.\n\n",
        sorted.kept.len(),
        sorted.decided_by_rules,
        sorted.dropped.len(),
        tests.len()
    );
    for (reason, n) in reasons {
        let _ = writeln!(summary, "- {reason}: {n}");
    }
    let _ = write!(summary, "\n{}", table(&sorted.kept));
    std::fs::write(folder.join("summary.md"), &summary).map_err(|e| e.to_string())?;
    println!("{summary}");
    Ok(())
}

/// The answer the model has to give, in the order of the answer schema.
fn answer(example: &Example) -> String {
    let text = |s: &str| serde_json::Value::from(s).to_string();
    format!(
        "{{\"evidence\": {}, \"status\": {}, \"ticket_number\": {}, \"id_kind\": {}}}",
        text(&evidence::normalize_ws(&example.evidence)),
        text(example.status.as_str()),
        text(&example.ticket_number),
        text(&example.id_kind)
    )
}

/// One chat record: the app's own instruction, the e-mail as the model step
/// shows it, and the answer.
pub fn record(example: &Example, reversed: bool) -> serde_json::Value {
    let (email_text, _) = model::email_block(&Email::parse(example.raw.as_bytes()));
    json!({
        "id": example.id,
        "lang": example.lang,
        "status": example.status,
        "messages": [
            { "role": "system", "content": model::instructions(reversed) },
            { "role": "user", "content": email_text },
            { "role": "assistant", "content": answer(example) },
        ],
    })
}

/// `setaright dataset export`: turns `kept.jsonl` into `records.jsonl`. One
/// record in ten lists the labels in reverse, as the app's second pass does.
pub fn export(folder: &Path) -> Result<(), String> {
    let examples = read_examples(&folder.join("kept.jsonl"))?;
    let lines: Vec<String> = examples.iter().enumerate().map(|(n, example)| record(example, n % 10 == 9).to_string()).collect();
    let path = folder.join("records.jsonl");
    write_lines(&path, &lines)?;
    println!("{} records written to {}", lines.len(), path.display());
    Ok(())
}

/// `setaright dataset test-set`: turns `kept.jsonl` into a test set folder
/// that `setaright eval --testset` reads. Refuses to write into an existing one.
pub fn test_set(folder: &Path, out: &Path, split: &str) -> Result<(), String> {
    if out.exists() {
        return Err(format!("{} exists already", out.display()));
    }
    let examples = read_examples(&folder.join("kept.jsonl"))?;
    std::fs::create_dir_all(out.join("emails")).map_err(|e| e.to_string())?;
    let mut lines = Vec::new();
    for (n, example) in examples.iter().enumerate() {
        let id = format!("h{:03}", n + 1);
        let file = format!("emails/{id}.eml");
        std::fs::write(out.join(&file), &example.raw).map_err(|e| format!("{file}: {e}"))?;
        let mut line = json!({
            "id": id,
            "file": file,
            "lang": example.lang,
            "expected": example.status,
            "split": split,
            "tags": if example.also.is_empty() { vec![] } else { vec!["mixed"] },
            "note": example.scenario,
        });
        if !example.ticket_number.is_empty() {
            line["expected_ticket"] = json!(example.ticket_number);
        }
        lines.push(line.to_string());
    }
    write_lines(&out.join("labels.jsonl"), &lines)?;
    println!("{} e-mails written to {}", lines.len(), out.display());
    Ok(())
}

#[cfg(test)]
mod tests {
    use super::*;

    fn example(id: &str, status: Status, body: &str, quote: &str) -> Example {
        Example {
            id: id.into(),
            lang: "en".into(),
            status,
            evidence: quote.into(),
            ticket_number: String::new(),
            id_kind: "none".into(),
            also: vec![],
            scenario: String::new(),
            raw: format!("From: a@shop.example\nTo: b@mailbox.example\nSubject: Your message\n\n{body}\n"),
        }
    }

    fn reason(example: Example) -> Option<&'static str> {
        sort_out(vec![example], &[], 1.0, false).dropped.first().map(|d| d.1)
    }

    const NOTE: &str = "Hi, Petra has your letter on her desk and gets to it on Thursday.";

    #[test]
    fn a_good_example_stays_and_a_wrong_quote_goes() {
        assert_eq!(reason(example("1", Status::Acknowledged, NOTE, "Petra has your letter on her desk")), None);
        assert_eq!(reason(example("2", Status::Acknowledged, NOTE, "Petra has got your letter")), Some("quote_not_in_email"));
    }

    #[test]
    fn a_label_the_rules_contradict_is_dropped_from_training_but_not_from_a_test_set() {
        let body = "We have deleted your account from our systems.";
        let wrong = example("1", Status::Acknowledged, body, "We have deleted your account");
        assert_eq!(reason(wrong.clone()), Some("rules_say_otherwise"));
        assert_eq!(sort_out(vec![wrong], &[], 0.0, true).kept.len(), 1);
    }

    #[test]
    fn ticket_numbers_have_to_be_the_planned_ones() {
        let mut planned = example("1", Status::Acknowledged, NOTE, "Petra has your letter on her desk");
        planned.ticket_number = "AB-12345".into();
        assert_eq!(reason(planned), Some("ticket_number_missing"));
        let mut unplanned = example("2", Status::Acknowledged, NOTE, "Petra has your letter on her desk");
        unplanned.raw = unplanned.raw.replace("Your message", "Your message [#481223]");
        assert_eq!(reason(unplanned), Some("unplanned_ticket_number"));
    }

    #[test]
    fn near_duplicates_of_tests_and_of_each_other_are_dropped() {
        let a = example("1", Status::Acknowledged, NOTE, "Petra has your letter on her desk");
        let mut b = a.clone();
        b.id = "2".into();
        b.raw = b.raw.replace("Thursday", "Friday");
        let sorted = sort_out(vec![a.clone(), b], &[], 1.0, false);
        assert_eq!(sorted.dropped, vec![("2".to_string(), "too_close_to_another")]);
        let sorted = sort_out(vec![a], &[NOTE.replace("Thursday", "Monday")], 1.0, true);
        assert_eq!(sorted.dropped[0].1, "too_close_to_a_test_email");
        let same = sequences(NOTE);
        assert!((overlap(&same, &same) - 1.0).abs() < 1e-9);
    }

    #[test]
    fn only_a_small_share_is_decided_by_rules() {
        let ruled = example("1", Status::Deleted, "We have deleted your account.", "We have deleted your account.");
        let sorted = sort_out(vec![ruled.clone()], &[], 0.1, false);
        assert_eq!(sorted.dropped, vec![("1".to_string(), "decided_by_rules")]);
        assert_eq!(sort_out(vec![ruled], &[], 1.0, false).decided_by_rules, 1);
    }

    #[test]
    fn the_record_is_what_the_app_sends_and_the_answer_fits_the_schema() {
        let mut e = example("1", Status::IdRequested, "Please send\nyour \"member\" number.", "Please send your \"member\" number.");
        e.id_kind = "customer_or_contract_number".into();
        let record = record(&e, true);
        assert_eq!(record["messages"][0]["content"], model::instructions(true));
        assert_eq!(record["messages"][1]["content"], "Subject: Your message\n<email>\nPlease send\nyour \"member\" number.\n</email>");
        let text = record["messages"][2]["content"].as_str().unwrap();
        let answer: serde_json::Value = serde_json::from_str(text).unwrap();
        assert_eq!(answer["evidence"], "Please send your \"member\" number.");
        assert_eq!(answer["id_kind"], "customer_or_contract_number");
        let schema: serde_json::Value = serde_json::from_str(model::ANSWER_SCHEMA).unwrap();
        let mut at = 0;
        for name in schema["required"].as_array().unwrap() {
            let next = text.find(&format!("\"{}\": ", name.as_str().unwrap())).unwrap();
            assert!(next >= at);
            at = next;
        }
    }
}
