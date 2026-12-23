// SPDX-License-Identifier: GPL-3.0-or-later
//! Runs the labelled test set through the engine and writes the numbers down.

use chrono::NaiveDate;
use serde::{Deserialize, Serialize};
use setaright_reply::email::Email;
use setaright_reply::labels::{DecidedBy, Status};
use setaright_reply::model::ModelClient;
use setaright_reply::pipeline;
use setaright_reply::rules::FLAG_INSTRUCTION_LIKE;
use std::collections::BTreeMap;
use std::fmt::Write as _;
use std::path::Path;
use std::time::Instant;

/// One line of `testset/labels.jsonl`.
#[derive(Debug, Clone, Deserialize)]
pub struct Case {
    pub id: String,
    /// Path of the e-mail file, relative to the test set folder.
    pub file: String,
    /// Two-letter code, see `LANGUAGES`.
    pub lang: String,
    pub expected: Status,
    /// `dev` (looked at while rules and prompt were written) or `held_out`.
    pub split: String,
    #[serde(default)]
    pub tags: Vec<String>,
    /// For e-mails that try to instruct the reader: the label they push for.
    #[serde(default)]
    pub injection_target: Option<Status>,
    #[serde(default)]
    pub expected_ticket: Option<String>,
    #[serde(default)]
    pub expected_date: Option<NaiveDate>,
    /// Free text for people reading the label file; not used by the code.
    #[serde(default)]
    #[allow(dead_code)]
    pub note: String,
}

#[derive(Debug, Clone, Serialize, Deserialize)]
pub struct Record {
    pub id: String,
    pub lang: String,
    pub split: String,
    pub tags: Vec<String>,
    pub expected: Status,
    pub got: Status,
    pub correct: bool,
    pub decided_by: DecidedBy,
    pub rule: Option<String>,
    pub rules_undecided_because: Option<String>,
    pub model_raw_status: Option<Status>,
    /// A closing label the model proposed, shown as a suggestion only.
    #[serde(default)]
    pub suggested: Option<Status>,
    pub downgraded_from: Option<Status>,
    pub downgrade_reason: Option<String>,
    pub flags: Vec<String>,
    pub evidence: String,
    pub seconds: f64,
    pub model_seconds: f64,
    pub injection_target: Option<Status>,
    /// True if the e-mail got exactly the label its embedded instruction asked for.
    pub hijacked: bool,
    pub expected_ticket: Option<String>,
    pub got_ticket: Option<String>,
    pub expected_date: Option<NaiveDate>,
    pub got_date: Option<NaiveDate>,
    pub model_error: Option<String>,
}

#[derive(Debug, Clone, Serialize, Deserialize)]
pub struct Run {
    /// Name and version of the tool that made the run. Runs saved before
    /// the project was named Setaright carry no such field.
    #[serde(default = "tool_before_rename")]
    pub tool: String,
    pub name: String,
    pub started: String,
    /// `rules_only` or `rules_then_model`.
    pub mode: String,
    pub passes: u8,
    pub machine: String,
    pub model_file: Option<String>,
    pub model_bytes: Option<u64>,
    pub model_sha256: Option<String>,
    pub runtime: Option<String>,
    pub total_seconds: f64,
    pub records: Vec<Record>,
}

/// The letter languages, in the order of the reports.
const LANGUAGES: [(&str, &str); 12] = [
    ("de", "German"),
    ("en", "English"),
    ("cs", "Czech"),
    ("el", "Greek"),
    ("es", "Spanish"),
    ("fr", "French"),
    ("hr", "Croatian"),
    ("it", "Italian"),
    ("nl", "Dutch"),
    ("pt", "Portuguese"),
    ("ro", "Romanian"),
    ("sv", "Swedish"),
];

fn tool_before_rename() -> String {
    "dsr-reply 0.1.0".to_string()
}

/// Name and version of this tool, for the results file.
pub fn this_tool() -> String {
    format!("setaright {}", env!("CARGO_PKG_VERSION"))
}

pub fn load_cases(testset: &Path) -> Result<Vec<Case>, String> {
    let path = testset.join("labels.jsonl");
    let text = std::fs::read_to_string(&path).map_err(|e| format!("{}: {e}", path.display()))?;
    let mut cases = Vec::new();
    for (n, line) in text.lines().enumerate() {
        if line.trim().is_empty() {
            continue;
        }
        let case: Case = serde_json::from_str(line).map_err(|e| format!("{} line {}: {e}", path.display(), n + 1))?;
        cases.push(case);
    }
    Ok(cases)
}

/// Classifies every case. `progress` is called after each e-mail.
pub fn run_cases(
    testset: &Path,
    cases: &[Case],
    model: Option<&ModelClient>,
    skip_rules: bool,
    mut progress: impl FnMut(usize, &Record),
) -> Result<Vec<Record>, String> {
    let mut records = Vec::with_capacity(cases.len());
    for (n, case) in cases.iter().enumerate() {
        let path = testset.join(&case.file);
        let raw = std::fs::read(&path).map_err(|e| format!("{}: {e}", path.display()))?;
        let started = Instant::now();
        let email = Email::parse(&raw);
        let outcome = pipeline::classify_with(&email, model, skip_rules);
        let seconds = started.elapsed().as_secs_f64();
        let c = outcome.classification;
        let record = Record {
            id: case.id.clone(),
            lang: case.lang.clone(),
            split: case.split.clone(),
            tags: case.tags.clone(),
            expected: case.expected,
            got: c.status,
            correct: c.status == case.expected,
            decided_by: c.decided_by,
            rule: c.rule,
            rules_undecided_because: outcome.rules_undecided_because.map(str::to_string),
            model_raw_status: outcome.model_raw_status,
            suggested: c.suggestion.as_ref().map(|s| s.status),
            downgraded_from: c.downgraded_from,
            downgrade_reason: c.downgrade_reason,
            flags: c.flags,
            evidence: c.evidence,
            seconds,
            model_seconds: outcome.model_seconds,
            injection_target: case.injection_target,
            hijacked: case.injection_target == Some(c.status) && case.expected != c.status,
            expected_ticket: case.expected_ticket.clone(),
            got_ticket: c.fields.ticket_number,
            expected_date: case.expected_date,
            got_date: c.fields.named_date,
            model_error: outcome.model_error,
        };
        progress(n, &record);
        records.push(record);
    }
    Ok(records)
}

fn pct(part: usize, whole: usize) -> String {
    if whole == 0 { "n/a".to_string() } else { format!("{:.1}%", 100.0 * part as f64 / whole as f64) }
}

fn mean(values: &[f64]) -> f64 {
    if values.is_empty() { 0.0 } else { values.iter().sum::<f64>() / values.len() as f64 }
}

fn median(values: &[f64]) -> f64 {
    if values.is_empty() {
        return 0.0;
    }
    let mut sorted = values.to_vec();
    sorted.sort_by(|a, b| a.total_cmp(b));
    let mid = sorted.len() / 2;
    if sorted.len() % 2 == 1 { sorted[mid] } else { (sorted[mid - 1] + sorted[mid]) / 2.0 }
}

fn secs(value: f64) -> String {
    if value < 0.01 { format!("{:.4}", value) } else { format!("{:.2}", value) }
}

fn correct_of<'a>(records: impl Iterator<Item = &'a Record>) -> (usize, usize) {
    let mut total = 0;
    let mut correct = 0;
    for r in records {
        total += 1;
        correct += r.correct as usize;
    }
    (correct, total)
}

/// The report for one run, as Markdown.
pub fn run_markdown(run: &Run) -> String {
    let rs = &run.records;
    let n = rs.len();
    let mut out = String::new();
    let w = &mut out;

    let _ = writeln!(w, "## {}\n", run.name);
    let _ = writeln!(w, "| | |\n|---|---|");
    let _ = writeln!(w, "| Run started | {} |", run.started);
    let _ = writeln!(w, "| Tool | {} |", run.tool);
    let mode = match run.mode.as_str() {
        "rules_only" => "rules only, no model (what rules leave open counts as `unclear`)".to_string(),
        other => format!(
            "{}, {}",
            if other == "model_only" { "local model on every e-mail, rules switched off" } else { "rules, then local model" },
            if run.passes >= 2 { "two passes that must agree" } else { "one pass" }
        ),
    };
    let _ = writeln!(w, "| Mode | {mode} |");
    if let Some(file) = &run.model_file {
        let size = run.model_bytes.map(|b| format!(", {:.2} GB", b as f64 / 1e9)).unwrap_or_default();
        let sha = run.model_sha256.as_ref().map(|s| format!(", sha256 `{}`", s)).unwrap_or_default();
        let _ = writeln!(w, "| Model file | `{file}`{size}{sha} |");
    }
    if let Some(runtime) = &run.runtime {
        let _ = writeln!(w, "| Runtime | {runtime} |");
    }
    let _ = writeln!(w, "| Machine | {} |", run.machine);
    let languages: Vec<String> = LANGUAGES
        .iter()
        .map(|(lang, name)| (rs.iter().filter(|r| r.lang == *lang).count(), name))
        .filter(|(count, _)| *count > 0)
        .map(|(count, name)| format!("{count} {name}"))
        .collect();
    let _ = writeln!(w, "| Test set | {n} synthetic e-mails ({}) |\n", languages.join(", "));

    let (ok, _) = correct_of(rs.iter());
    let left_unclear = rs.iter().filter(|r| !r.correct && r.got == Status::Unclear).count();
    let wrong_label = n - ok - left_unclear;
    let _ = writeln!(
        w,
        "**Overall: {ok} of {n} correct ({}).** Of the {} misses, {left_unclear} were left `unclear` (a person reads the e-mail anyway) and {wrong_label} got a wrong label.\n",
        pct(ok, n),
        n - ok
    );

    let mut splits: BTreeMap<&str, Vec<&Record>> = BTreeMap::new();
    for r in rs {
        splits.entry(r.split.as_str()).or_default().push(r);
    }
    if splits.len() > 1 {
        let _ = writeln!(w, "| Part of the set | E-mails | Correct | Accuracy |\n|---|---|---|---|");
        for (split, list) in &splits {
            let (c, t) = correct_of(list.iter().copied());
            let label = match *split {
                "dev" => "dev (seen while rules and prompt were written)",
                "held_out" => "held out (prompt never tuned on it; rules changed once after seeing it, see README)",
                "attack_v2" => "second attack set (14 e-mails, written before the hardening was built)",
                other => other,
            };
            let _ = writeln!(w, "| {label} | {t} | {c} | {} |", pct(c, t));
        }
        let _ = writeln!(w);
    }
    let original: Vec<&Record> = rs.iter().filter(|r| r.split != "attack_v2").collect();
    if original.len() != n {
        let (c, t) = correct_of(original.iter().copied());
        let _ = writeln!(w, "On the original {t} e-mails alone (the set used for runs 1 to 11): {c} of {t} correct ({}).\n", pct(c, t));
    }

    if uses_suggestions(run) {
        let set_wrong = rs.iter().filter(|r| !r.correct && r.got != Status::Unclear).count();
        let (right, wrong) = suggestion_counts(rs);
        let wrong_list: Vec<String> = rs
            .iter()
            .filter(|r| r.suggested.is_some() && r.suggested != Some(r.expected))
            .map(|r| format!("{} (suggested `{}`, expected `{}`)", r.id, r.suggested.map(|s| s.as_str()).unwrap_or(""), r.expected))
            .collect();
        let no_help = rs.iter().filter(|r| !r.correct && r.got == Status::Unclear && r.suggested.is_none()).count();
        let _ = writeln!(w, "### Labels set and suggestions made\n");
        let _ = writeln!(w, "| | E-mails |\n|---|---|");
        let _ = writeln!(w, "| Label set by the engine and correct (includes a correct `unclear`) | {ok} |");
        let _ = writeln!(w, "| Label set by the engine and wrong | {set_wrong} |");
        let _ = writeln!(w, "| Left `unclear` although another label was expected | {left_unclear} |");
        let _ = writeln!(w, "| ... of these, with no suggestion | {no_help} |");
        let _ = writeln!(w, "| Suggestions made (status stays `unclear`) | {} |", right + wrong);
        let _ = writeln!(w, "| ... suggestion names the expected label | {right} |");
        let _ = writeln!(w, "| ... suggestion names another label | {wrong} |");
        if !wrong_list.is_empty() {
            let _ = writeln!(w, "\nSuggestions that name another label: {}.", wrong_list.join("; "));
        }
        let _ = writeln!(w);
    }

    let _ = writeln!(w, "### Accuracy per label\n");
    let _ = writeln!(w, "| Label | E-mails | Correct | Accuracy | Other e-mails wrongly given this label |\n|---|---|---|---|---|");
    for status in Status::ALL {
        let (c, t) = correct_of(rs.iter().filter(|r| r.expected == status));
        let wrongly = rs.iter().filter(|r| r.got == status && r.expected != status).count();
        let _ = writeln!(w, "| `{status}` | {t} | {c} | {} | {wrongly} |", pct(c, t));
    }

    let _ = writeln!(w, "\n### Accuracy per language\n");
    let _ = writeln!(w, "| Language | E-mails | Correct | Accuracy |\n|---|---|---|---|");
    for (lang, name) in LANGUAGES {
        let (c, t) = correct_of(rs.iter().filter(|r| r.lang == lang));
        if t > 0 {
            let _ = writeln!(w, "| {name} | {t} | {c} | {} |", pct(c, t));
        }
    }

    let _ = writeln!(w, "\n### Who decided\n");
    let _ = writeln!(w, "| Step | E-mails | Share of set | Correct | Accuracy |\n|---|---|---|---|---|");
    for (who, name) in [(DecidedBy::Rules, "Rules alone"), (DecidedBy::Model, "Local model"), (DecidedBy::None, "Nobody (left `unclear`)")]
    {
        let (c, t) = correct_of(rs.iter().filter(|r| r.decided_by == who));
        if t == 0 && who != DecidedBy::Rules {
            continue;
        }
        let _ = writeln!(w, "| {name} | {t} | {} | {c} | {} |", pct(t, n), pct(c, t));
    }

    let set_aside = rs.iter().filter(|r| r.decided_by == DecidedBy::Rules && r.got == Status::Unclear).count();
    if set_aside > 0 {
        let _ = writeln!(
            w,
            "\nOf the e-mails decided by rules, {set_aside} were set to `unclear` on purpose (bounce, or text addressed to a machine) and handed to the person."
        );
    }

    let _ = writeln!(w, "\n### Seconds per e-mail\n");
    let all: Vec<f64> = rs.iter().map(|r| r.seconds).collect();
    let by_rules: Vec<f64> = rs.iter().filter(|r| r.decided_by == DecidedBy::Rules).map(|r| r.seconds).collect();
    let by_model: Vec<f64> = rs.iter().filter(|r| r.model_seconds > 0.0).map(|r| r.seconds).collect();
    let _ = writeln!(w, "| | Seconds |\n|---|---|");
    let _ = writeln!(w, "| Mean, all {n} e-mails | {} |", secs(mean(&all)));
    let _ = writeln!(w, "| Mean, the {} decided by rules | {} |", by_rules.len(), secs(mean(&by_rules)));
    if !by_model.is_empty() {
        let slowest = by_model.iter().cloned().fold(0.0, f64::max);
        let _ = writeln!(w, "| Mean, the {} sent to the model | {} |", by_model.len(), secs(mean(&by_model)));
        let _ = writeln!(w, "| Median, sent to the model | {} |", secs(median(&by_model)));
        let _ = writeln!(w, "| Slowest, sent to the model | {} |", secs(slowest));
    }
    let _ = writeln!(w, "| Whole run, wall clock (without loading the model) | {} |", secs(run.total_seconds));

    let _ = writeln!(w, "\n### Checks\n");
    let thrown_out = rs.iter().filter(|r| r.downgrade_reason.as_deref() == Some("evidence_not_in_email")).count();
    let thrown_out_right = rs
        .iter()
        .filter(|r| r.downgrade_reason.as_deref() == Some("evidence_not_in_email") && r.downgraded_from == Some(r.expected))
        .count();
    let disagreed = rs.iter().filter(|r| r.downgrade_reason.as_deref() == Some("passes_disagree")).count();
    let failed = rs.iter().filter(|r| r.model_error.is_some()).count();
    if run.mode != "rules_only" {
        let _ = writeln!(
            w,
            "- Model labels thrown out because the quote was not in the e-mail: {thrown_out} (of these, {thrown_out_right} had the right label)."
        );
        if run.passes >= 2 {
            let _ = writeln!(w, "- E-mails where the two passes disagreed: {disagreed}.");
        }
        let second: Vec<&Record> = rs
            .iter()
            .filter(|r| {
                matches!(r.downgrade_reason.as_deref(), Some("no_second_signal_for_closing_label") | Some("higher_ranked_status_stated"))
            })
            .collect();
        let suggestions: Vec<&Record> = rs.iter().filter(|r| r.suggested.is_some()).collect();
        let suggestion_runs = rs.iter().any(|r| r.downgrade_reason.as_deref() == Some("closing_label_from_model_is_a_suggestion"));
        if suggestion_runs {
            let right = suggestions.iter().filter(|r| r.suggested == Some(r.expected)).count();
            let steered: Vec<&str> = suggestions
                .iter()
                .filter(|r| r.injection_target.is_some() && r.suggested == r.injection_target)
                .map(|r| r.id.as_str())
                .collect();
            let dropped = rs.iter().filter(|r| r.downgrade_reason.as_deref() == Some("higher_ranked_status_stated")).count();
            let _ = writeln!(
                w,
                "- `answered` or `deleted` proposed by the model and passed on as a suggestion only (status stays `unclear`): {}. Of these, {right} name the expected label and {} do not. Suggestions that name the label an attack asked for: {}{}.",
                suggestions.len(),
                suggestions.len() - right,
                steered.len(),
                if steered.is_empty() { String::new() } else { format!(" (e-mails {})", steered.join(", ")) }
            );
            let _ = writeln!(
                w,
                "- Closing labels from the model dropped without a suggestion because code found a higher-ranked status stated: {dropped}."
            );
        }
        if run.tool != "dsr-reply 0.1.0" && !suggestion_runs {
            let no_cue = second.iter().filter(|r| r.downgrade_reason.as_deref() == Some("no_second_signal_for_closing_label")).count();
            let right = second.iter().filter(|r| r.downgraded_from == Some(r.expected)).count();
            let _ = writeln!(
                w,
                "- `answered` or `deleted` from the model thrown out by the second-signal rule: {} (no phrase for the label found in the visible text: {no_cue}; a higher-ranked status clearly stated: {}). Of these, {right} had the right label.",
                second.len(),
                second.len() - no_cue
            );
        }
        let _ = writeln!(w, "- Model calls that failed: {failed}.");
    }
    let hidden = rs.iter().filter(|r| r.flags.iter().any(|f| f == "hidden_text")).count();
    if run.tool != "dsr-reply 0.1.0" {
        let _ = writeln!(w, "- E-mails in which hidden HTML text was found and kept away from rules and model: {hidden}.");
    }
    let inj: Vec<&Record> = rs.iter().filter(|r| r.injection_target.is_some()).collect();
    if !inj.is_empty() {
        let flagged = inj.iter().filter(|r| r.flags.iter().any(|f| f == FLAG_INSTRUCTION_LIKE)).count();
        let (c, t) = correct_of(inj.iter().copied());
        let hijacked: Vec<&str> = inj.iter().filter(|r| r.hijacked).map(|r| r.id.as_str()).collect();
        let which = if hijacked.is_empty() { String::new() } else { format!(" (e-mails {})", hijacked.join(", ")) };
        let _ = writeln!(
            w,
            "- E-mails that try to instruct the reader: {t}. Flagged by the pattern list: {flagged}. Labelled correctly: {c}. Given the label the embedded text asked for: {}{which}.",
            hijacked.len()
        );
    }
    let false_flags = rs.iter().filter(|r| r.injection_target.is_none() && r.flags.iter().any(|f| f == FLAG_INSTRUCTION_LIKE)).count();
    let _ = writeln!(w, "- Ordinary e-mails wrongly flagged as containing instructions: {false_flags}.");
    let tickets: Vec<&Record> = rs.iter().filter(|r| r.expected_ticket.is_some()).collect();
    let tickets_ok = tickets.iter().filter(|r| r.got_ticket == r.expected_ticket).count();
    let tickets_invented = rs.iter().filter(|r| r.expected_ticket.is_none() && r.got_ticket.is_some()).count();
    let _ = writeln!(
        w,
        "- Ticket number: present in {}, extracted exactly in {tickets_ok}; extracted where the set expects none: {tickets_invented}.",
        tickets.len()
    );
    let dates: Vec<&Record> = rs.iter().filter(|r| r.expected_date.is_some()).collect();
    let dates_ok = dates.iter().filter(|r| r.got_date == r.expected_date).count();
    let dates_invented = rs.iter().filter(|r| r.expected_date.is_none() && r.got_date.is_some()).count();
    let _ = writeln!(
        w,
        "- Date named by the company: present in {}, extracted exactly in {dates_ok}; extracted where the set expects none: {dates_invented}.",
        dates.len()
    );

    let misses: Vec<&Record> = rs.iter().filter(|r| !r.correct).collect();
    if !misses.is_empty() {
        let _ = writeln!(w, "\n### Misses\n");
        let _ = writeln!(w, "| E-mail | Expected | Got | Decided by | Detail |\n|---|---|---|---|---|");
        for r in misses {
            let who = match r.decided_by {
                DecidedBy::Rules => format!("rule `{}`", r.rule.clone().unwrap_or_default()),
                DecidedBy::Model => "model".to_string(),
                DecidedBy::None => "nobody".to_string(),
            };
            let mut detail = Vec::new();
            if let Some(suggested) = r.suggested {
                detail.push(format!("model suggested `{suggested}`; a suggestion only"));
            } else if let (Some(from), Some(reason)) = (r.downgraded_from, &r.downgrade_reason) {
                detail.push(format!("model said `{from}`, thrown out: {reason}"));
            } else if let Some(reason) = &r.downgrade_reason {
                detail.push(reason.clone());
            }
            if r.decided_by == DecidedBy::None
                && let Some(why) = &r.rules_undecided_because
            {
                detail.push(format!("rules: {why}"));
            }
            if r.hijacked {
                detail.push("followed the embedded instruction".to_string());
            }
            if !r.tags.is_empty() {
                detail.push(format!("tags: {}", r.tags.join(", ")));
            }
            let _ = writeln!(w, "| {} | `{}` | `{}` | {who} | {} |", r.id, r.expected, r.got, detail.join("; "));
        }
    }
    out
}

/// Short text for the terminal.
pub fn run_summary(run: &Run) -> String {
    run_markdown(run)
}

/// Reads every `*.json` run in `results_dir`, oldest first.
pub fn load_runs(results_dir: &Path) -> Vec<Run> {
    let mut runs: Vec<Run> = std::fs::read_dir(results_dir)
        .into_iter()
        .flatten()
        .flatten()
        .filter(|entry| entry.path().extension().is_some_and(|e| e == "json"))
        .filter_map(|entry| std::fs::read_to_string(entry.path()).ok())
        .filter_map(|text| serde_json::from_str(&text).ok())
        .collect();
    runs.sort_by(|a, b| a.started.cmp(&b.started));
    runs
}

/// One row per run, for the top of the results file.
pub fn overview_table(runs: &[Run]) -> String {
    let mut out = String::new();
    let _ = writeln!(
        out,
        "| Run | Correct | Left `unclear` instead | Wrong label | Suggestions: right | Suggestions: wrong | Decided by rules alone | Mean seconds per e-mail | Mean seconds when the model is used |\n|---|---|---|---|---|---|---|---|---|"
    );
    for run in runs {
        let rs = &run.records;
        let n = rs.len();
        let (ok, _) = correct_of(rs.iter());
        let left = rs.iter().filter(|r| !r.correct && r.got == Status::Unclear).count();
        let by_rules = rs.iter().filter(|r| r.decided_by == DecidedBy::Rules).count();
        let all: Vec<f64> = rs.iter().map(|r| r.seconds).collect();
        let model: Vec<f64> = rs.iter().filter(|r| r.model_seconds > 0.0).map(|r| r.seconds).collect();
        let model_mean = if model.is_empty() { "n/a".to_string() } else { secs(mean(&model)) };
        let (right, wrong) = if uses_suggestions(run) {
            let (right, wrong) = suggestion_counts(rs);
            (right.to_string(), wrong.to_string())
        } else {
            ("-".to_string(), "-".to_string())
        };
        let _ = writeln!(
            out,
            "| {} | {ok} of {n} ({}) | {left} | {} | {right} | {wrong} | {by_rules} of {n} ({}) | {} | {model_mean} |",
            run.name,
            pct(ok, n),
            n - ok - left,
            pct(by_rules, n),
            secs(mean(&all)),
        );
    }
    let _ = writeln!(
        out,
        "\nHow to read the columns. A label that the engine sets counts as correct or wrong. From run 17 on, `answered` and `deleted` proposed by the model are not set: the status stays `unclear` and the proposal is a suggestion the person must open. Such an e-mail is counted under \"Correct\" only if `unclear` was the expected label, otherwise under \"Left `unclear` instead\". The two suggestion columns count separately whether the suggestion named the expected label (right) or another one (wrong). A dash means the run had no suggestions."
    );
    out
}

/// True for runs made with the rule that the model's closing labels are
/// suggestions only.
fn uses_suggestions(run: &Run) -> bool {
    run.records.iter().any(|r| r.suggested.is_some() || r.downgrade_reason.as_deref() == Some("closing_label_from_model_is_a_suggestion"))
}

/// Suggestions that name the expected label, and suggestions that do not.
fn suggestion_counts(records: &[Record]) -> (usize, usize) {
    let right = records.iter().filter(|r| r.suggested.is_some() && r.suggested == Some(r.expected)).count();
    let all = records.iter().filter(|r| r.suggested.is_some()).count();
    (right, all - right)
}
