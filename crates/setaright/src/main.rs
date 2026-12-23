// SPDX-License-Identifier: GPL-3.0-or-later
use clap::{Args, Parser, Subcommand};
#[cfg(test)]
mod cli_tests;
mod dataset;
mod evaluation;
mod web;

use setaright_core::{companies, extra, hub, letters, oauth, providers, secret, settings, store, templates, test_servers, tls};

use chrono::NaiveDate;
use evaluation::Run;
use secret::{Keychain, SecretStore};
use setaright_reply::deadline::HolidayCalendar;
use setaright_reply::deadline::{self, DeadlineInput};
use setaright_reply::labels::Status;
use setaright_reply::model::ModelClient;
use setaright_reply::server::{self, LlamaServer};
use setaright_reply::{Email, classify};
use std::io::{IsTerminal, Read};
use std::path::{Path, PathBuf};
use std::process::{Command, ExitCode};
use std::time::{Duration, Instant, SystemTime, UNIX_EPOCH};
use store::{Kind, NewAccount, NewRequest, Store};
use templates::{Language, LetterKind, Templates};

#[derive(Parser)]
#[command(
    name = "setaright",
    version,
    about = "Setaright: send GDPR requests from your own mailbox after confirming each one, read the replies on this machine, track the deadlines."
)]
struct Cli {
    /// Folder for the local store (git-ignored).
    #[arg(long, global = true, default_value = "data")]
    data_dir: PathBuf,
    /// Certificate authority file written by `setaright test-servers`. It is
    /// trusted only for connections to this machine and refused otherwise.
    #[arg(long, global = true)]
    local_test_ca: Option<PathBuf>,
    #[command(subcommand)]
    command: Cmd,
}

#[derive(Subcommand)]
enum DatasetCmd {
    /// Print the instruction the app gives to the local model.
    Prompt {
        /// List the labels in the order of the second pass.
        #[arg(long)]
        reversed: bool,
    },
    /// Run `examples.jsonl` in a folder through the engine's own steps and
    /// write `kept.jsonl`, `dropped.jsonl` and `summary.md`.
    Check {
        folder: PathBuf,
        /// Test set folder; e-mails close to one of its e-mails are dropped.
        #[arg(long, default_value = "testset")]
        against: Vec<PathBuf>,
        /// Largest share of kept e-mails that the rules decide on their own.
        #[arg(long, default_value_t = 0.1)]
        rule_share: f64,
        /// For a test set: keep what the rules decide, right or wrong.
        #[arg(long)]
        for_test: bool,
    },
    /// Write `kept.jsonl` as chat records with the app's exact prompt.
    Export { folder: PathBuf },
    /// Write `kept.jsonl` as a test set folder for `setaright eval --testset`.
    TestSet {
        folder: PathBuf,
        #[arg(long)]
        out: PathBuf,
        #[arg(long, default_value = "ft_holdout")]
        split: String,
    },
}

// Parsed once from the command line; the size of its variants does not matter.
#[allow(clippy::large_enum_variant)]
#[derive(Subcommand)]
enum AccountCmd {
    /// Add a mail account. The app password is asked for at a hidden prompt
    /// and stored in the macOS keychain, nowhere else.
    Add {
        /// Short name for the account on the command line.
        #[arg(long)]
        label: String,
        /// Your name, as it goes into letters and the From line.
        #[arg(long)]
        name: String,
        /// Your postal address, as it goes into letters. Use `\n` or a
        /// comma between lines.
        #[arg(long)]
        postal_address: String,
        /// Your e-mail address at this account.
        #[arg(long)]
        email: String,
        /// Login name. Default: the e-mail address.
        #[arg(long)]
        user: Option<String>,
        /// Fill in the servers from `setaright providers`.
        #[arg(long)]
        preset: Option<String>,
        #[arg(long)]
        imap_host: Option<String>,
        #[arg(long)]
        imap_port: Option<u16>,
        #[arg(long)]
        smtp_host: Option<String>,
        #[arg(long)]
        smtp_port: Option<u16>,
        /// `tls` (port 465) or `starttls` (port 587).
        #[arg(long)]
        smtp_security: Option<String>,
        /// Lift the guard that keeps this tool on this machine. Needed for
        /// any real provider. Your decision, for this account.
        #[arg(long)]
        allow_remote_host: bool,
        /// Sign in through the provider's page in your browser instead of
        /// typing a password: `microsoft` (Outlook.com, Hotmail, Live), or
        /// `custom` with the --oauth-* addresses below.
        #[arg(long)]
        oauth: Option<String>,
        /// The app's client ID from its registration at the provider. Not a
        /// secret.
        #[arg(long, requires = "oauth")]
        client_id: Option<String>,
        /// For `--oauth custom`: the provider's sign-in address.
        #[arg(long, requires = "oauth")]
        oauth_authorize_url: Option<String>,
        /// For `--oauth custom`: the provider's token address.
        #[arg(long, requires = "oauth")]
        oauth_token_url: Option<String>,
        /// For `--oauth custom`: the scopes to ask for, separated by spaces.
        #[arg(long, requires = "oauth")]
        oauth_scopes: Option<String>,
        /// Print the sign-in address instead of opening the browser, for
        /// signing in on another screen.
        #[arg(long, requires = "oauth")]
        no_browser: bool,
        /// An account without a mail connection: Setaright prepares letters
        /// and you send them from your own mail program (`draft export`).
        /// For providers that let no program in, such as Tuta.
        #[arg(long, conflicts_with_all = ["oauth", "preset", "imap_host", "smtp_host"])]
        hand_only: bool,
    },
    /// Log in to an account's servers and out again, reading and sending
    /// nothing.
    Check { label: String },
    /// List accounts. Passwords are never shown.
    List,
    /// Remove an account and its keychain entry.
    Remove { label: String },
}

#[derive(Subcommand)]
enum SettingsCmd {
    /// Show all settings (the default).
    Show,
    /// Change one setting.
    Set { key: String, value: String },
}

#[derive(Subcommand)]
enum CompanyCmd {
    /// Copy company records from a folder on this machine into the data
    /// folder. The folder is the unpacked Datenanfragen.de database or its
    /// `companies` folder. Nothing is downloaded.
    Import {
        folder: PathBuf,
        /// One line saying where the records came from.
        #[arg(long, default_value = "company records imported from a local folder")]
        source: String,
    },
    /// Find companies by name, by a service they run, or by website.
    Find { text: String },
    /// Show one company's record.
    Show { slug: String },
    /// Ask Datenanfragen.de for a newer directory and show what would
    /// change. Downloads only when there is a new version. `--apply` then
    /// takes the version shown; your own corrections are kept.
    Update {
        #[arg(long)]
        apply: bool,
        /// Where the directory is published.
        #[arg(long, default_value = companies::DUMP_URL)]
        url: String,
        /// Lift the this-machine-only guard for this download. Your
        /// decision.
        #[arg(long)]
        allow_remote_host: bool,
    },
    /// Correct a company's record for yourself. Kept across updates.
    Edit {
        slug: String,
        #[arg(long)]
        name: Option<String>,
        #[arg(long)]
        email: Option<String>,
        /// Postal address; `\n` or a comma between lines.
        #[arg(long)]
        address: Option<String>,
        #[arg(long)]
        web: Option<String>,
    },
    /// Add a company that is not in the directory.
    Add {
        /// Short name: lower-case letters, digits and hyphens.
        slug: String,
        #[arg(long)]
        name: String,
        #[arg(long)]
        email: String,
        #[arg(long)]
        address: Option<String>,
        #[arg(long)]
        web: Option<String>,
    },
    /// Drop your own version of a company; the directory's counts again.
    Reset { slug: String },
    /// Print the page where you can suggest a correction to Datenanfragen.de.
    Suggest { slug: String },
    /// Add an extra list from a file on this machine: `cnil` (France,
    /// organisations with a data protection officer, the CSV file from
    /// data.gouv.fr) or `mddr` (Netherlands, My Data Done Right). Replaces an
    /// earlier version of the same list. Nothing is downloaded.
    AddList {
        list: String,
        file: PathBuf,
        /// The date of the list (CNIL: its "last updated" date; My Data Done
        /// Right: the day it was fetched), YYYY-MM-DD.
        #[arg(long)]
        date: String,
    },
    /// Download an extra list from where it is published and keep it:
    /// `cnil` (data.gouv.fr, about 34 MB, checked against its published
    /// size and SHA-1) or `mddr` (My Data Done Right, in pages).
    DownloadList {
        list: String,
        /// Lift the this-machine-only guard for this download. Your decision.
        #[arg(long)]
        allow_remote_host: bool,
    },
    /// Show the extra lists on this machine.
    Lists,
    /// Remove an extra list (`cnil` or `mddr`).
    RemoveList { list: String },
}

#[derive(Subcommand)]
enum TemplateCmd {
    /// List the letters and say which use your own text.
    List,
    /// Print the text in use for one letter, e.g. `template show access de`.
    Show { kind: String, lang: String },
    /// Make your own copy of a letter's text to edit. Prints the file.
    Edit { kind: String, lang: String },
    /// Check your own texts: subject line, placeholders.
    Check,
    /// Remove your own text for a letter; the built-in text is used again.
    Reset { kind: String, lang: String },
}

#[derive(Subcommand)]
enum DraftCmd {
    /// A new access request (Art. 15 GDPR) to a company.
    Access(NewLetterArgs),
    /// A new erasure request (Art. 17 GDPR) to a company.
    Erasure(NewLetterArgs),
    /// A reminder for a request that is overdue.
    Reminder(FollowUpArgs),
    /// The fixed reply to a company's request for proof of identity.
    IdReply(FollowUpArgs),
    /// A letter answering a company's question back. You write the answer
    /// into the marked gap before it can be sent.
    ClarificationReply(FollowUpArgs),
    /// Print one draft in full without sending it.
    Show { draft: i64 },
    /// Put one unsent draft into a text file so you can change its wording.
    Edit { draft: i64 },
    /// Read your edited file back into the draft.
    Save { draft: i64 },
    /// Hand one unsent draft to your own mail program: an e-mail file it
    /// opens as a draft, and a mailto link. Nothing is sent or recorded.
    Export {
        draft: i64,
        /// Open the file in your default mail program.
        #[arg(long)]
        open: bool,
    },
    /// Make the PDF of a letter on paper (for companies without an e-mail
    /// address), to print, sign and post. Nothing is recorded as sent.
    Pdf {
        draft: i64,
        /// Where to write it; default: the data folder's outbox-by-hand.
        #[arg(long)]
        out: Option<PathBuf>,
    },
    /// Record that you sent a draft yourself, from your own mail program
    /// or by post. The one-month period counts from that day.
    Sent {
        draft: i64,
        /// The day you sent it, e.g. 2026-11-12.
        #[arg(long)]
        on: NaiveDate,
    },
}

#[derive(Args)]
struct NewLetterArgs {
    /// Account to send from.
    #[arg(long)]
    account: String,
    /// A company from the directory (see `setaright company find`). Fills
    /// in the company's name and address.
    #[arg(long, conflicts_with_all = ["company", "to"])]
    company_slug: Option<String>,
    /// The company's name, if you type it in yourself.
    #[arg(long, requires = "to")]
    company: Option<String>,
    /// The company's address for data protection requests, if you type it
    /// in yourself.
    #[arg(long, requires = "company")]
    to: Option<String>,
    /// `de` or `en`. Default: the language the company's record names, if
    /// it is one of the two, otherwise `de`.
    #[arg(long)]
    lang: Option<String>,
    #[arg(long)]
    today: Option<NaiveDate>,
}

#[derive(Args)]
struct FollowUpArgs {
    #[arg(long)]
    request: i64,
    /// `de` or `en`.
    #[arg(long, default_value = "de")]
    lang: String,
    #[arg(long)]
    today: Option<NaiveDate>,
}

#[derive(Subcommand)]
enum RequestCmd {
    /// Store one request you have sent.
    Add {
        #[arg(long)]
        company: String,
        /// The address you wrote to.
        #[arg(long)]
        address: String,
        /// `access` (Art. 15) or `erasure` (Art. 17).
        #[arg(long)]
        kind: String,
        /// Day you sent it, e.g. 2026-10-01.
        #[arg(long)]
        sent: NaiveDate,
        /// Message-ID of the sent e-mail.
        #[arg(long)]
        message_id: String,
        /// Subject of the sent e-mail.
        #[arg(long, default_value = "")]
        subject: String,
    },
    /// Store the requests listed in a JSON file.
    Import { file: PathBuf },
    /// List stored requests.
    List,
    /// Record the day you sent the company the proof of identity it asked for.
    IdProof { request: i64, date: NaiveDate },
}

#[derive(Subcommand)]
enum Cmd {
    /// Show the 24 recovery words of this data folder's database (they open
    /// it if the password store is lost). Write them on paper.
    RecoveryWords,
    /// Open an encrypted database whose key is not in this computer's
    /// password store, with its 24 recovery words (typed, not shown).
    Recover,
    /// Print the third-party notices: the licences of the software and data
    /// Setaright is built with.
    Notices,
    /// Label one e-mail (.eml or plain text; `-` reads standard input) and print JSON.
    Classify {
        file: String,
        #[command(flatten)]
        model: ModelArgs,
        /// Print the JSON on one line.
        #[arg(long)]
        compact: bool,
    },
    /// Compute the Art. 12(3) due date from a JSON description (`-` reads standard input).
    Deadline { file: String },
    /// Run the whole test set, print the numbers and update RESULTS.md.
    Eval {
        /// Name of this run in the results file, e.g. `gemma-4-e4b-one-pass`.
        #[arg(long)]
        name: String,
        #[arg(long, default_value = "testset")]
        testset: PathBuf,
        #[arg(long, default_value = "results")]
        results: PathBuf,
        #[arg(long, default_value = "RESULTS.md")]
        out: PathBuf,
        /// Run only one part of the set: `dev` or `held_out`.
        #[arg(long)]
        split: Option<String>,
        /// Switch the rules off and let the model label every e-mail.
        #[arg(long)]
        skip_rules: bool,
        #[command(flatten)]
        model: ModelArgs,
    },
    /// Check and export made-up e-mails for training the reply model.
    Dataset {
        #[command(subcommand)]
        action: DatasetCmd,
    },
    /// Rebuild RESULTS.md from the saved runs.
    Report {
        #[arg(long, default_value = "results")]
        results: PathBuf,
        #[arg(long, default_value = "RESULTS.md")]
        out: PathBuf,
    },
    /// Add, import or list the requests you have sent.
    Request {
        #[command(subcommand)]
        action: RequestCmd,
    },
    /// Read new mail for an account over IMAP (TLS, read-only, only what
    /// arrived since the last fetch), or read a folder of .eml files; match
    /// replies to stored requests and label them. Nothing in the mailbox
    /// is changed and nothing is sent.
    Fetch {
        /// Account to read.
        #[arg(long, conflicts_with = "folder")]
        account: Option<String>,
        /// Folder with .eml files.
        #[arg(long)]
        folder: Option<PathBuf>,
        #[arg(long, default_value = "INBOX")]
        mailbox: String,
        /// Forget where reading stopped and look at the mailbox again from
        /// the earliest request on.
        #[arg(long)]
        rescan: bool,
        /// Day to use for messages without a date. Default: today.
        #[arg(long)]
        today: Option<NaiveDate>,
        #[command(flatten)]
        model: ModelArgs,
    },
    /// List stored replies with the quote that backs each label.
    Replies {
        #[arg(long)]
        request: Option<i64>,
    },
    /// Show one reply in full: its text with the quoted passage marked, the
    /// label or suggestion, and what you can do next.
    Reply { reply: i64 },
    /// Ask the public repository's releases on GitHub whether a newer
    /// version exists. Only the newest release is fetched; nothing about you
    /// is sent, and nothing is downloaded or installed.
    UpdateCheck,
    /// Show or change your settings: language, countries, local AI, model
    /// file, mail checks.
    Settings {
        #[command(subcommand)]
        action: Option<SettingsCmd>,
    },
    /// Open the screen: pages in your browser, served to this computer only.
    /// Shows requests, replies and letters; you can confirm labels and send
    /// one letter at a time after typing its confirmation. Stop with Ctrl-C.
    Serve {
        /// Port on 127.0.0.1; 0 picks a free one.
        #[arg(long, default_value_t = 0)]
        port: u16,
        /// Treat this day as today (for demos and tests).
        #[arg(long)]
        today: Option<NaiveDate>,
    },
    /// Confirm a reply's label after reading the reply, choose another
    /// label from the fixed list with `--as`, or accept the model's
    /// suggestion with `--accept`.
    Confirm {
        reply: i64,
        #[arg(long = "as", conflicts_with = "accept")]
        corrected: Option<String>,
        /// Accept the closing label the model suggested for this reply.
        #[arg(long)]
        accept: bool,
    },
    /// Print one line per request: label, who decided, due date, overdue.
    Status {
        /// Day to evaluate for. Default: today.
        #[arg(long)]
        today: Option<NaiveDate>,
        /// `de` (holidays observed in all German Länder) or `none`.
        #[arg(long, default_value = "de")]
        holidays: String,
        #[arg(long)]
        json: bool,
    },
    /// Add, list or remove mail accounts.
    Account {
        #[command(subcommand)]
        action: AccountCmd,
    },
    /// Show server settings for common providers (data only).
    Providers,
    /// Write a letter from a fixed template and store it as a draft.
    Draft {
        #[command(subcommand)]
        kind: DraftCmd,
    },
    /// The local directory of companies and their data protection contacts.
    Company {
        #[command(subcommand)]
        action: CompanyCmd,
    },
    /// See or change the wording of the letters. Your own text replaces
    /// the built-in one for every letter drafted afterwards.
    Template {
        #[command(subcommand)]
        action: TemplateCmd,
    },
    /// List drafts and sent letters.
    Drafts,
    /// Show one draft in full and send it after you type the confirmation
    /// for that one message.
    Send {
        draft: i64,
        #[arg(long)]
        today: Option<NaiveDate>,
    },
    /// Run throwaway IMAP and SMTP servers on 127.0.0.1 with TLS, for tests
    /// and demos. They pass nothing on and print every command they get.
    TestServers {
        /// Folder whose .eml files are the INBOX.
        #[arg(long)]
        mailbox: PathBuf,
        /// Folder where sent mail is written.
        #[arg(long)]
        outbox: PathBuf,
        /// Where to write the certificate authority to pass as --local-test-ca.
        #[arg(long)]
        ca_file: PathBuf,
        /// Where to write the dummy password made for this run.
        #[arg(long)]
        dummy_password_file: PathBuf,
        #[arg(long)]
        imap_port: Option<u16>,
        #[arg(long)]
        smtp_port: Option<u16>,
        #[arg(long, default_value = "tester")]
        user: String,
        #[arg(long, default_value_t = 1)]
        uid_validity: u32,
    },
}

#[derive(Args)]
struct ModelArgs {
    /// GGUF model file. Starts a llama.cpp server on 127.0.0.1 for this run.
    #[arg(long, conflicts_with = "model_url")]
    model: Option<PathBuf>,
    /// Address of a llama.cpp server that is already running on this machine.
    #[arg(long)]
    model_url: Option<String>,
    /// Path or name of the llama-server program.
    #[arg(long, default_value = "llama-server")]
    llama_server: String,
    /// Port for the server this tool starts. Default: any free port.
    #[arg(long)]
    port: Option<u16>,
    /// 1, or 2 to label twice and keep the label only if both passes agree.
    #[arg(long, default_value_t = 1)]
    passes: u8,
}

/// A model client plus the server process it may own.
struct ModelSetup {
    client: ModelClient,
    _server: Option<LlamaServer>,
    model_file: Option<PathBuf>,
    load_seconds: f64,
}

fn setup_model(args: &ModelArgs) -> Result<Option<ModelSetup>, String> {
    if let Some(url) = &args.model_url {
        // Key for a server started by hand with `--api-key`, if any.
        let client =
            ModelClient::new(url, args.passes).map_err(|e| e.to_string())?.with_api_key(std::env::var("SETARIGHT_MODEL_API_KEY").ok());
        if !client.is_ready() {
            return Err(format!("no llama.cpp server answers at {}", client.base_url()));
        }
        return Ok(Some(ModelSetup { client, _server: None, model_file: None, load_seconds: 0.0 }));
    }
    let Some(model) = &args.model else {
        return Ok(None);
    };
    if !model.is_file() {
        return Err(format!("model file not found: {}", model.display()));
    }
    let log = std::env::temp_dir().join(format!("setaright-llama-server-{}.log", std::process::id()));
    let started = Instant::now();
    let mut server = LlamaServer::start(&args.llama_server, model, args.port, &log)
        .map_err(|e| format!("could not start {}: {e}", args.llama_server))?;
    let client = ModelClient::new(&server.url, args.passes).map_err(|e| e.to_string())?.with_api_key(Some(server.api_key.clone()));
    if !server.wait_ready(&client, Duration::from_secs(300)) {
        return Err(format!("llama-server did not become ready; see its log at {}", log.display()));
    }
    Ok(Some(ModelSetup { client, _server: Some(server), model_file: Some(model.clone()), load_seconds: started.elapsed().as_secs_f64() }))
}

fn read_input(file: &str) -> Result<Vec<u8>, String> {
    if file == "-" {
        let mut buffer = Vec::new();
        std::io::stdin().read_to_end(&mut buffer).map_err(|e| e.to_string())?;
        Ok(buffer)
    } else {
        std::fs::read(file).map_err(|e| format!("{file}: {e}"))
    }
}

fn now_utc() -> chrono::DateTime<chrono::Utc> {
    let secs = SystemTime::now().duration_since(UNIX_EPOCH).map(|d| d.as_secs() as i64).unwrap_or(0);
    chrono::DateTime::from_timestamp(secs, 0).unwrap_or_default()
}

fn command_output(program: &str, args: &[&str]) -> Option<String> {
    let output = Command::new(program).args(args).output().ok()?;
    output.status.success().then(|| String::from_utf8_lossy(&output.stdout).trim().to_string())
}

fn machine() -> String {
    let cpu = command_output("sysctl", &["-n", "machdep.cpu.brand_string"]).unwrap_or_else(|| std::env::consts::ARCH.to_string());
    let ram = command_output("sysctl", &["-n", "hw.memsize"])
        .and_then(|s| s.parse::<u64>().ok())
        .map(|b| format!(", {} GB RAM", b / (1 << 30)))
        .unwrap_or_default();
    let os = command_output("sw_vers", &["-productVersion"]).map(|v| format!(", macOS {v}")).unwrap_or_default();
    format!("{cpu}{ram}{os}")
}

fn sha256(path: &Path) -> Option<String> {
    let out = command_output("shasum", &["-a", "256", path.to_str()?])?;
    out.split_whitespace().next().map(str::to_string)
}

const RESULTS_INTRO: &str = "\
# Results

Measured on the machine named in each run, with the synthetic test set in `testset/`.
This file is written by `setaright eval`; do not edit it by hand.

**Read this before any number below.** Every e-mail in the test set was written by the same author who wrote the rules and the prompt. \
The set is small and it is an easy test: real company replies are longer, messier and more varied. \
The numbers show that the pipeline runs end to end and where it breaks on known cases. \
They do not show how often it would be right on real mail. See the README for what a real test needs.

Runs are listed in the order they were made; the README says what changed between them. \
The project was named Setaright on 11 November 2026. Runs 1 to 10 were made when the tool was still called `dsr-reply`; their numbers stand as measured. \
Times were taken on a laptop that was doing other work at the same time, and the same setting varied by up to a factor of two between runs.

A label counts as correct only if it equals the expected label. \
A miss that was left `unclear` is the safe kind: the person reads the e-mail themselves. A wrong label is the kind that matters.
";

fn write_results(results: &Path, out: &Path) -> Result<(), String> {
    let runs = evaluation::load_runs(results);
    let mut text = String::from(RESULTS_INTRO);
    text.push_str("\n## Overview\n\n");
    text.push_str(&evaluation::overview_table(&runs));
    text.push('\n');
    for run in &runs {
        text.push_str(&evaluation::run_markdown(run));
        text.push('\n');
    }
    std::fs::write(out, text).map_err(|e| format!("{}: {e}", out.display()))
}

/// The database, encrypted as in the app (maintainer's decision Q3): with the
/// key kept in the system password store, made on first use; a database
/// from before encryption is converted once.
fn open_store(data_dir: &Path) -> Result<Store, String> {
    use setaright_core::dbkey::{self, Opened};
    std::fs::create_dir_all(data_dir).map_err(|e| format!("{}: {e}", data_dir.display()))?;
    let path = data_dir.join("setaright.sqlite");
    let secrets = Keychain::new(Keychain::SERVICE);
    match dbkey::open_protected(&path, &secrets)
        .map_err(|e| format!("{e} (the database is encrypted with a key kept in the system password store)"))?
    {
        Opened::Ready { store, new_key } => {
            if new_key {
                eprintln!(
                    "The database in {} is encrypted now; its key is kept in this computer's password store.\nWrite down its 24 recovery words, needed if that store is ever lost: setaright recovery-words",
                    data_dir.display()
                );
            }
            Ok(store)
        }
        Opened::NeedsWords => Err(
            "this database is encrypted and its key is not in this computer's password store. Open it with its 24 recovery words: setaright recover".to_string(),
        ),
    }
}

/// The keychain an account's password lives in. Accounts on this machine
/// (the test servers) use a separate, clearly named service.
fn keychain_for(local: bool) -> Keychain {
    Keychain::new(if local { Keychain::TEST_SERVICE } else { Keychain::SERVICE })
}

/// Reverse video in a terminal, arrows when the output goes elsewhere.
fn reply_mark() -> hub::Mark {
    if std::io::stdout().is_terminal() { hub::Mark::Terminal } else { hub::Mark::Arrows }
}

struct OAuthAccountArgs {
    kind: String,
    label: String,
    name: String,
    postal_address: String,
    email: String,
    user: Option<String>,
    imap_host: Option<String>,
    imap_port: Option<u16>,
    smtp_host: Option<String>,
    smtp_port: Option<u16>,
    smtp_security: Option<String>,
    allow_remote_host: bool,
    client_id: Option<String>,
    authorize_url: Option<String>,
    token_url: Option<String>,
    scopes: Option<String>,
    no_browser: bool,
}

/// Adds an account that signs in through the provider's page in the
/// browser. No password is asked for; the refresh token the provider hands
/// back goes into the keychain.
fn add_oauth_account(store: &Store, args: OAuthAccountArgs, local_test_ca: Option<&Path>) -> Result<(), String> {
    let client_id = args
        .client_id
        .filter(|c| !c.trim().is_empty())
        .ok_or_else(|| "--client-id is needed: the Application (client) ID from the app registration".to_string())?;
    let (endpoints, provider, preset) = match args.kind.as_str() {
        "custom" => {
            let need = |what: &str| format!("--oauth custom needs --{what}");
            (
                oauth::Endpoints {
                    authorize_url: args.authorize_url.clone().ok_or_else(|| need("oauth-authorize-url"))?,
                    token_url: args.token_url.clone().ok_or_else(|| need("oauth-token-url"))?,
                    scopes: args.scopes.clone().ok_or_else(|| need("oauth-scopes"))?,
                    ..Default::default()
                },
                "custom".to_string(),
                None,
            )
        }
        key => {
            let preset =
                oauth::preset(key).ok_or_else(|| format!("no browser sign-in for `{key}`; available: microsoft, google, custom"))?;
            (preset.endpoints(), preset.key.to_string(), Some(preset))
        }
    };
    let need = |what: &str| format!("give --{what}");
    let smtp_security = match args.smtp_security {
        Some(text) => providers::SmtpSecurity::parse(&text).ok_or_else(|| "--smtp-security is `tls` or `starttls`".to_string())?,
        None => preset.map(|p| p.smtp_security).unwrap_or(providers::SmtpSecurity::Tls),
    };
    let account = NewAccount {
        label: args.label,
        from_name: args.name,
        postal_address: args.postal_address.replace("\\n", "\n").replace(", ", "\n"),
        username: args.user.unwrap_or_else(|| args.email.clone()),
        from_address: args.email,
        imap_host: args.imap_host.or(preset.map(|p| p.imap_host.to_string())).ok_or_else(|| need("imap-host"))?,
        imap_port: args.imap_port.or(preset.map(|p| p.imap_port)).unwrap_or(993),
        smtp_host: args.smtp_host.or(preset.map(|p| p.smtp_host.to_string())).ok_or_else(|| need("smtp-host"))?,
        smtp_port: args.smtp_port.or(preset.map(|p| p.smtp_port)).unwrap_or(465),
        smtp_security,
        remote_allowed: args.allow_remote_host,
        oauth: Some(oauth::OAuthLink {
            provider,
            client_id: client_id.trim().to_string(),
            token_url: endpoints.token_url.clone(),
            scopes: endpoints.scopes.clone(),
        }),
    };
    // The guard comes before the browser is opened.
    tls::check_host_allowed(&account.imap_host, account.remote_allowed)?;
    tls::check_host_allowed(&account.smtp_host, account.remote_allowed)?;
    if store.accounts()?.iter().any(|a| a.label == account.label) {
        return Err(format!("an account called `{}` exists already", account.label));
    }
    if let Some(p) = preset {
        println!("Before signing in: {}", p.note);
    }
    let tokens = oauth::sign_in(
        &endpoints,
        &client_id,
        &account.from_address,
        account.remote_allowed,
        local_test_ca,
        std::time::Duration::from_secs(300),
        |address| {
            println!("Sign in at your provider at this address:\n\n  {address}\n");
            println!("Waiting up to 5 minutes for the sign-in to finish …");
            if !args.no_browser
                && let Err(note) = oauth::open_in_browser(address)
            {
                println!("{note}");
            }
            Ok(())
        },
    )?;
    let refresh = tokens
        .refresh
        .ok_or_else(|| "the provider gave no refresh token; was `offline_access` allowed? Nothing was stored.".to_string())?;
    drop(tokens.access);
    let local = tls::is_loopback_host(&account.imap_host) && tls::is_loopback_host(&account.smtp_host);
    let key = secret::account_key(&account.username, &account.imap_host, account.imap_port);
    let id = store.add_account(&account)?;
    if let Err(error) = keychain_for(local).set(&key, &refresh) {
        store.remove_account(&account.label).ok();
        return Err(error);
    }
    let stored = store.account_by_id(id)?;
    println!("Checking: signing in to {} and {} (nothing is read or sent) …", stored.imap_host, stored.smtp_host);
    if let Err(error) = hub::check_account(&stored, &keychain_for(local), local_test_ca) {
        let _ = keychain_for(local).delete(&key);
        store.remove_account(&stored.label).ok();
        let hint = preset.map(|p| format!("\n{}", p.note)).unwrap_or_default();
        return Err(format!("{error}. The account was not kept; nothing was stored.{hint}"));
    }
    println!(
        "account #{id} `{}` stored. It signs in through the browser; the keychain holds a sign-in token under \"{}\", not your password. You can withdraw it at the provider at any time.",
        account.label,
        if local { Keychain::TEST_SERVICE } else { Keychain::SERVICE }
    );
    Ok(())
}

fn companies_in(data_dir: &Path) -> PathBuf {
    data_dir.join("companies")
}

/// Who a new letter goes to, from the command-line choices.
/// The recipient; without --lang and without a language in the record, the
/// letter is in the language set for the screens where letters exist in it.
fn recipient(data_dir: &Path, store: &Store, args: &NewLetterArgs) -> Result<letters::Recipient, String> {
    let chosen = match &args.lang {
        Some(text) => Some(language(text)?),
        None => None,
    };
    letters::recipient(
        &companies_in(data_dir),
        &letters::RecipientChoice {
            slug: args.company_slug.as_deref(),
            company: args.company.as_deref(),
            to: args.to.as_deref(),
            language: chosen,
            fallback: letters::letter_language_for(&settings::Settings::load(store)?.language),
        },
    )
}

fn letter_kind(text: &str) -> Result<LetterKind, String> {
    LetterKind::parse(text).ok_or_else(|| "the letter is one of: access, erasure, reminder, id-reply, clarification-reply".to_string())
}

/// The letter texts in use: built-in ones, replaced by the person's own
/// files in the data folder where they exist.
fn templates_in(data_dir: &Path) -> Templates {
    Templates::with_folder(&data_dir.join("templates"))
}

fn language(text: &str) -> Result<Language, String> {
    Language::parse(text).ok_or_else(|| {
        format!("letters exist in {}", Language::ALL.iter().map(|l| format!("`{}`", l.as_str())).collect::<Vec<_>>().join(", "))
    })
}

fn run() -> Result<(), String> {
    let cli = Cli::parse();
    let data_dir = cli.data_dir;
    let local_test_ca = cli.local_test_ca;
    match cli.command {
        Cmd::Classify { file, model, compact } => {
            let raw = read_input(&file)?;
            let setup = setup_model(&model)?;
            let email = Email::parse(&raw);
            let outcome = classify(&email, setup.as_ref().map(|s| &s.client));
            if let Some(error) = &outcome.model_error {
                eprintln!("warning: {error}");
            }
            let json = if compact {
                serde_json::to_string(&outcome.classification)
            } else {
                serde_json::to_string_pretty(&outcome.classification)
            }
            .map_err(|e| e.to_string())?;
            println!("{json}");
            Ok(())
        }
        Cmd::Deadline { file } => {
            let raw = read_input(&file)?;
            let mut value: serde_json::Value = serde_json::from_slice(&raw).map_err(|e| format!("input is not JSON: {e}"))?;
            if value.get("today").is_none() {
                value["today"] = serde_json::json!(now_utc().date_naive());
            }
            let input: DeadlineInput = serde_json::from_value(value).map_err(|e| format!("input: {e}"))?;
            let result = deadline::compute(&input);
            println!("{}", serde_json::to_string_pretty(&result).map_err(|e| e.to_string())?);
            Ok(())
        }
        Cmd::Eval { name, testset, results, out, split, skip_rules, model } => {
            let mut cases = evaluation::load_cases(&testset)?;
            if let Some(split) = &split {
                cases.retain(|case| &case.split == split);
            }
            if cases.is_empty() {
                return Err("no test e-mails selected".to_string());
            }
            let setup = setup_model(&model)?;
            if skip_rules && setup.is_none() {
                return Err("--skip-rules needs a model".to_string());
            }
            if let Some(s) = &setup
                && s.load_seconds > 0.0
            {
                eprintln!("model loaded in {:.1} s", s.load_seconds);
            }
            let started_at = now_utc();
            let started = Instant::now();
            let total = cases.len();
            let records = evaluation::run_cases(&testset, &cases, setup.as_ref().map(|s| &s.client), skip_rules, |n, record| {
                eprintln!(
                    "[{:>3}/{total}] {:<8} {} expected {:<24} got {:<24} {:>6.2} s",
                    n + 1,
                    record.id,
                    if record.correct { "ok  " } else { "MISS" },
                    record.expected.as_str(),
                    record.got.as_str(),
                    record.seconds
                );
            })?;
            let total_seconds = started.elapsed().as_secs_f64();

            let model_file = setup.as_ref().and_then(|s| s.model_file.clone());
            let run = Run {
                tool: evaluation::this_tool(),
                name: name.clone(),
                started: started_at.format("%Y-%m-%d %H:%M UTC").to_string(),
                mode: if skip_rules {
                    "model_only".to_string()
                } else if setup.is_some() {
                    "rules_then_model".to_string()
                } else {
                    "rules_only".to_string()
                },
                passes: setup.as_ref().map(|s| s.client.passes).unwrap_or(0),
                machine: machine(),
                model_file: model_file.as_ref().and_then(|p| p.file_name()).map(|n| n.to_string_lossy().to_string()).or_else(|| {
                    setup.as_ref().and_then(|s| {
                        let props = s.client.props()?;
                        let path = props["model_path"].as_str()?;
                        Path::new(path).file_name().map(|n| n.to_string_lossy().to_string())
                    })
                }),
                model_bytes: model_file.as_ref().and_then(|p| std::fs::metadata(p).ok()).map(|m| m.len()),
                model_sha256: model_file.as_deref().and_then(sha256),
                runtime: setup
                    .as_ref()
                    .and_then(|_| server::version(&model.llama_server))
                    .map(|v| format!("llama.cpp `llama-server`, {v}")),
                total_seconds,
                records,
            };
            drop(setup);

            std::fs::create_dir_all(&results).map_err(|e| e.to_string())?;
            let path = results.join(format!("{name}.json"));
            let json = serde_json::to_string_pretty(&run).map_err(|e| e.to_string())?;
            std::fs::write(&path, json).map_err(|e| format!("{}: {e}", path.display()))?;
            write_results(&results, &out)?;
            println!("{}", evaluation::run_summary(&run));
            eprintln!("saved {} and updated {}", path.display(), out.display());
            Ok(())
        }
        Cmd::Dataset { action } => match action {
            DatasetCmd::Prompt { reversed } => {
                print!("{}", setaright_reply::model::instructions(reversed));
                Ok(())
            }
            DatasetCmd::Check { folder, against, rule_share, for_test } => dataset::check(&folder, &against, rule_share, for_test),
            DatasetCmd::Export { folder } => dataset::export(&folder),
            DatasetCmd::TestSet { folder, out, split } => dataset::test_set(&folder, &out, &split),
        },
        Cmd::Report { results, out } => write_results(&results, &out),
        Cmd::Request { action } => {
            let store = open_store(&data_dir)?;
            match action {
                RequestCmd::Add { company, address, kind, sent, message_id, subject } => {
                    let kind = Kind::parse(&kind).ok_or_else(|| "kind must be `access` or `erasure`".to_string())?;
                    let id = store.add_request(&NewRequest {
                        company,
                        address,
                        kind,
                        sent_on: sent,
                        message_id,
                        subject,
                        account_id: None,
                        address_source: "entered by hand".to_string(),
                    })?;
                    println!("stored request #{id}");
                }
                RequestCmd::Import { file } => {
                    let text = std::fs::read_to_string(&file).map_err(|e| format!("{}: {e}", file.display()))?;
                    let requests: Vec<NewRequest> = serde_json::from_str(&text).map_err(|e| format!("{}: {e}", file.display()))?;
                    for request in &requests {
                        let id = store.add_request(request)?;
                        println!("stored request #{id}: {}", request.company);
                    }
                }
                RequestCmd::List => {
                    for r in store.requests()? {
                        println!("#{}  {}  {}  sent {}  to {}  <{}>", r.id, r.company, r.kind.as_str(), r.sent_on, r.address, r.message_id);
                    }
                }
                RequestCmd::IdProof { request, date } => {
                    store.set_id_proof(request, date)?;
                    println!("request #{request}: proof of identity supplied on {date}");
                }
            }
            Ok(())
        }
        Cmd::Fetch { account, folder, mailbox, rescan, today, model } => {
            let store = open_store(&data_dir)?;
            let today = today.unwrap_or_else(|| now_utc().date_naive());
            let chosen = settings::Settings::load(&store)?;
            let mut model = model;
            match chosen.local_ai {
                Some(false) if model.model.is_some() || model.model_url.is_some() => {
                    return Err("local AI is switched off in your settings, so replies are labelled by the fixed rules only. To use it: setaright settings set local-ai on".to_string());
                }
                Some(true) if model.model.is_none() && model.model_url.is_none() => match &chosen.model_file {
                    Some(file) => model.model = Some(PathBuf::from(file)),
                    None => eprintln!(
                        "note: local AI is on, but no model file is set (setaright settings set model PATH); using the fixed rules only"
                    ),
                },
                _ => {}
            }
            let setup = setup_model(&model)?;
            let model = setup.as_ref().map(|s| &s.client);
            let report = match (account, folder) {
                (Some(label), _) => {
                    let account = store.account(&label)?;
                    if rescan {
                        store.clear_cursor(account.id, &mailbox)?;
                    }
                    let keychain = keychain_for(account.is_local());
                    hub::fetch_account(&store, &keychain, &account, &mailbox, local_test_ca.as_deref(), model, today)?
                }
                (None, Some(folder)) => hub::take_in(&store, &hub::read_folder(&folder)?, model, today)?,
                (None, None) => return Err("give --account or --folder".to_string()),
            };
            if store.requests()?.is_empty() {
                println!("no requests stored yet, so there is nothing a reply could belong to; the mailbox was not opened");
                return Ok(());
            }
            if report.restarted {
                println!("the mailbox was reorganised by the server (UIDVALIDITY changed); reading started over");
            }
            match report.headers_seen {
                Some(seen) => println!(
                    "looked at the headers of {seen} new messages: {} new replies stored, {} already known, {} fetched but fit no request",
                    report.stored.len(),
                    report.already_known,
                    report.unmatched.len()
                ),
                None => println!(
                    "read {} messages: {} new replies stored, {} already known, {} fit no request",
                    report.read,
                    report.stored.len(),
                    report.already_known,
                    report.unmatched.len()
                ),
            }
            for (reply_id, company, status, matched_by) in &report.stored {
                println!("  reply #{reply_id}  {company}: {status}  (matched by {matched_by})");
            }
            for line in &report.unmatched {
                println!("  not kept: {line}");
            }
            Ok(())
        }
        Cmd::Replies { request } => {
            let store = open_store(&data_dir)?;
            let requests = store.requests()?;
            for reply in store.replies(request)? {
                let company = requests.iter().find(|r| r.id == reply.request_id).map(|r| r.company.as_str()).unwrap_or("?");
                println!(
                    "reply #{}  request #{} {}  received {}  from {}",
                    reply.id, reply.request_id, company, reply.received_on, reply.sender
                );
                println!("  subject:  {}", reply.subject);
                let label = match reply.corrected_status {
                    Some(corrected) => format!("{corrected} (you changed it from {})", reply.status),
                    None => reply.status.to_string(),
                };
                println!(
                    "  label:    {label}  [decided by {}; {}]",
                    match reply.decided_by {
                        setaright_reply::DecidedBy::Rules => "rules",
                        setaright_reply::DecidedBy::Model => "model",
                        setaright_reply::DecidedBy::None => "nobody",
                    },
                    if reply.confirmed { "confirmed" } else { "not confirmed" }
                );
                if !reply.evidence.is_empty() {
                    println!("  quote:    {}", reply.evidence);
                }
                if let Some(suggestion) = reply.open_suggestion() {
                    println!(
                        "  suggested: {} (the model's proposal; it counts for nothing until you accept it with `confirm {} --accept`)",
                        suggestion.status, reply.id
                    );
                    println!("  its quote: {}", suggestion.evidence);
                }
                if !reply.flags.is_empty() {
                    println!("  flags:    {}", reply.flags.join(", "));
                }
                println!("  matched:  {}", reply.matched_by);
                println!("  read it:  setaright reply {}", reply.id);
            }
            Ok(())
        }
        Cmd::Settings { action } => {
            let store = open_store(&data_dir)?;
            if let Some(SettingsCmd::Set { key, value }) = action {
                let stored = settings::Settings::set(&store, &key, &value)?;
                println!("{key} = {stored}");
                return Ok(());
            }
            let s = settings::Settings::load(&store)?;
            println!("language    {}", s.language);
            println!("countries   {}  (the first is where you live)", s.countries.join(", "));
            println!(
                "local-ai    {}",
                match s.local_ai {
                    None => "not chosen yet (the command line uses a model only when you pass --model)",
                    Some(true) => "on",
                    Some(false) => "off: replies are labelled by the fixed rules only",
                }
            );
            println!("model       {}", s.model_file.as_deref().unwrap_or("none set"));
            println!("mail-check  {}", s.mail_check.as_str());
            println!("update-check {}", s.update_check.as_str());
            println!("\nChange one with: setaright settings set KEY VALUE");
            for (key, what) in settings::KEYS {
                println!("  {key:<12} {what}");
            }
            Ok(())
        }
        Cmd::Serve { port, today } => {
            let store = open_store(&data_dir)?;
            let (server, port) = web::bind(port)?;
            let app = web::App {
                store,
                token: web::new_token()?,
                port,
                local_test_ca: local_test_ca.clone(),
                today: Box::new(move || today.unwrap_or_else(|| now_utc().date_naive())),
                holidays: HolidayCalendar::DeNationwide,
                secrets_for: Box::new(|account| Box::new(keychain_for(account.is_local()))),
            };
            println!("Setaright is open at this address (this computer only):\n");
            println!("  http://127.0.0.1:{port}/{}/\n", app.token);
            println!("The address contains a secret part; anyone who has it can use the page while this runs.");
            println!("Stop with Ctrl-C.");
            web::run(server, &app);
            Ok(())
        }
        Cmd::Reply { reply } => {
            let store = open_store(&data_dir)?;
            print!("{}", hub::reply_view(&store, reply, reply_mark())?);
            Ok(())
        }
        Cmd::Confirm { reply, corrected, accept } => {
            let store = open_store(&data_dir)?;
            let suggested = store.replies(None)?.into_iter().find(|r| r.id == reply).and_then(|r| r.open_suggestion().map(|s| s.status));
            if accept && suggested.is_none() {
                return Err(format!("reply #{reply} has no open suggestion to accept"));
            }
            let corrected =
                match corrected {
                    None if accept => suggested,
                    Some(text) => Some(Status::parse(&text).ok_or_else(|| {
                        format!("`{text}` is not one of the fixed labels: {}", Status::ALL.map(|s| s.as_str()).join(", "))
                    })?),
                    None => None,
                };
            // The reply is put on screen at the moment its label is settled.
            print!("{}", hub::reply_view(&store, reply, reply_mark())?);
            println!();
            store.confirm(reply, corrected)?;
            match corrected {
                Some(status) => println!("reply #{reply}: label set to {status} and confirmed"),
                None => println!("reply #{reply}: label confirmed"),
            }
            Ok(())
        }
        Cmd::Status { today, holidays, json } => {
            let store = open_store(&data_dir)?;
            let holidays = match holidays.as_str() {
                "de" => HolidayCalendar::DeNationwide,
                "none" => HolidayCalendar::None,
                other => return Err(format!("unknown holiday calendar `{other}`; use `de` or `none`")),
            };
            let today = today.unwrap_or_else(|| now_utc().date_naive());
            let rows = hub::status_rows(&store, today, holidays)?;
            if json {
                println!("{}", serde_json::to_string_pretty(&rows).map_err(|e| e.to_string())?);
            } else {
                print!("{}", hub::status_table(&rows, today));
            }
            Ok(())
        }
        Cmd::Account { action } => {
            let store = open_store(&data_dir)?;
            match action {
                AccountCmd::Add {
                    label,
                    name,
                    postal_address,
                    email,
                    user,
                    preset,
                    imap_host,
                    imap_port,
                    smtp_host,
                    smtp_port,
                    smtp_security,
                    allow_remote_host,
                    oauth,
                    client_id,
                    oauth_authorize_url,
                    oauth_token_url,
                    oauth_scopes,
                    no_browser,
                    hand_only,
                } => {
                    if hand_only {
                        let account = NewAccount {
                            label,
                            from_name: name,
                            postal_address: postal_address.replace("\\n", "\n").replace(", ", "\n"),
                            username: user.unwrap_or_else(|| email.clone()),
                            from_address: email,
                            imap_host: String::new(),
                            imap_port: 0,
                            smtp_host: String::new(),
                            smtp_port: 0,
                            smtp_security: providers::SmtpSecurity::Tls,
                            remote_allowed: false,
                            oauth: None,
                        };
                        let id = store.add_account(&account)?;
                        println!("account #{id} `{}` stored without a mail connection. No password was asked for.", account.label);
                        println!(
                            "Letters from it are handed to your own mail program: setaright draft export N, and after sending: setaright draft sent N --on DATE."
                        );
                        return Ok(());
                    }
                    // Pick the provider from the address when nothing else says.
                    let preset = preset.or_else(|| {
                        (imap_host.is_none() && smtp_host.is_none() && oauth.is_none())
                            .then(|| providers::for_address(&email).map(|p| p.key.to_string()))
                            .flatten()
                    });
                    // Else Thunderbird's database, for providers that take a password.
                    let found = (oauth.is_none() && preset.is_none() && imap_host.is_none() && smtp_host.is_none())
                        .then(|| providers::password_allowed(&email).then(|| setaright_core::ispdb::for_address(&email)).flatten())
                        .flatten();
                    if let Some(s) = &found {
                        println!(
                            "server settings from Thunderbird's database (ISPDB, {}): IMAP {}:{}, SMTP {}:{} ({}), login name `{}`. Not checked by Setaright; the login check decides.",
                            s.name,
                            s.imap_host,
                            s.imap_port,
                            s.smtp_host,
                            s.smtp_port,
                            s.smtp_security.as_str(),
                            s.username
                        );
                    }
                    if oauth.is_none()
                        && preset.is_none()
                        && imap_host.is_none()
                        && found.is_none()
                        && let Some((provider, text, way)) = providers::hint_for(&email)
                    {
                        match way {
                            providers::Way::BrowserOnly => {
                                return Err(format!("{provider}: {text}"));
                            }
                            providers::Way::HandOnly => {
                                return Err(format!("{provider}: {text}"));
                            }
                            providers::Way::Password => {
                                return Err(format!(
                                    "{provider}: Setaright does not know this provider's server names yet; give --imap-host and --smtp-host from the provider's help page. {text}"
                                ));
                            }
                        }
                    }
                    if let Some(kind) = oauth {
                        return add_oauth_account(
                            &store,
                            OAuthAccountArgs {
                                kind,
                                label,
                                name,
                                postal_address,
                                email,
                                user,
                                imap_host,
                                imap_port,
                                smtp_host,
                                smtp_port,
                                smtp_security,
                                allow_remote_host,
                                client_id,
                                authorize_url: oauth_authorize_url,
                                token_url: oauth_token_url,
                                scopes: oauth_scopes,
                                no_browser,
                            },
                            local_test_ca.as_deref(),
                        );
                    }
                    let preset = match preset {
                        Some(key) => Some(providers::preset(&key).ok_or_else(|| format!("no preset `{key}`; see `setaright providers`"))?),
                        None => None,
                    };
                    let need = |what: &str| format!("give --{what} or a --preset");
                    let imap_host = imap_host
                        .or(preset.map(|p| p.imap_host.to_string()))
                        .or(found.as_ref().map(|s| s.imap_host.clone()))
                        .ok_or_else(|| need("imap-host"))?;
                    let smtp_host = smtp_host
                        .or(preset.map(|p| p.smtp_host.to_string()))
                        .or(found.as_ref().map(|s| s.smtp_host.clone()))
                        .ok_or_else(|| need("smtp-host"))?;
                    let smtp_security = match smtp_security {
                        Some(text) => {
                            providers::SmtpSecurity::parse(&text).ok_or_else(|| "--smtp-security is `tls` or `starttls`".to_string())?
                        }
                        None => preset
                            .map(|p| p.smtp_security)
                            .or(found.as_ref().map(|s| s.smtp_security))
                            .unwrap_or(providers::SmtpSecurity::Tls),
                    };
                    let account = NewAccount {
                        label,
                        from_name: name,
                        postal_address: postal_address.replace("\\n", "\n").replace(", ", "\n"),
                        username: user.or(found.as_ref().map(|s| s.username.clone())).unwrap_or_else(|| email.clone()),
                        from_address: email,
                        imap_port: imap_port.or(preset.map(|p| p.imap_port)).or(found.as_ref().map(|s| s.imap_port)).unwrap_or(993),
                        smtp_port: smtp_port.or(preset.map(|p| p.smtp_port)).or(found.as_ref().map(|s| s.smtp_port)).unwrap_or(465),
                        imap_host,
                        smtp_host,
                        smtp_security,
                        remote_allowed: allow_remote_host,
                        oauth: None,
                    };
                    // The guard comes before the password is even asked for.
                    tls::check_host_allowed(&account.imap_host, account.remote_allowed)?;
                    tls::check_host_allowed(&account.smtp_host, account.remote_allowed)?;
                    if let Some(p) = preset.filter(|p| !p.confirmed) {
                        eprintln!("note: the {} preset is unconfirmed: {}", p.name, p.unconfirmed);
                    }
                    // Without a terminal the hidden prompt would wait for
                    // typing that can never arrive. Found in the first real
                    // test, where the command was started from a command box.
                    if !std::io::stdin().is_terminal() {
                        return Err("adding an account needs a terminal: the password has to be typed by you at a hidden prompt. Run this command in a terminal window.".to_string());
                    }
                    let local = tls::is_loopback_host(&account.imap_host) && tls::is_loopback_host(&account.smtp_host);
                    if let Some((provider, text, _)) = providers::hint_for(&account.from_address) {
                        println!("{provider}: {text}");
                    }
                    let key = secret::account_key(&account.username, &account.imap_host, account.imap_port);
                    let password =
                        secret::prompt(&format!("App password for {} at {} (typing is hidden): ", account.username, account.imap_host))?;
                    let id = store.add_account(&account)?;
                    if let Err(error) = keychain_for(local).set(&key, &password) {
                        store.remove_account(&account.label).ok();
                        return Err(error);
                    }
                    let stored = store.account_by_id(id)?;
                    println!("Checking: logging in to {} and {} (nothing is read or sent) …", stored.imap_host, stored.smtp_host);
                    if let Err(error) = hub::check_account(&stored, &keychain_for(local), local_test_ca.as_deref()) {
                        let _ = keychain_for(local).delete(&key);
                        store.remove_account(&stored.label).ok();
                        let hint = providers::hint_for(&stored.from_address)
                            .map(|(provider, text, _)| format!("\n{provider}: {text}"))
                            .unwrap_or_default();
                        return Err(format!("{error}. The account was not kept; nothing was stored.{hint}"));
                    }
                    println!(
                        "account #{id} `{}` stored and checked: reading and sending work. Its password is in the macOS keychain under \"{}\"",
                        account.label,
                        if local { Keychain::TEST_SERVICE } else { Keychain::SERVICE }
                    );
                }
                AccountCmd::Check { label } => {
                    let account = store.account(&label)?;
                    hub::check_account(&account, &keychain_for(account.is_local()), local_test_ca.as_deref())?;
                    println!("`{label}`: reading and sending work. Nothing was read or sent.");
                }
                AccountCmd::List => {
                    for a in store.accounts()? {
                        if !a.can_connect() {
                            println!("#{}  {}  {} <{}>", a.id, a.label, a.from_name, a.from_address);
                            println!("    no mail connection: letters are handed to your own mail program");
                            continue;
                        }
                        println!(
                            "#{}  {}  {} <{}>  user {}  IMAP {}:{}  SMTP {}:{} ({}){}",
                            a.id,
                            a.label,
                            a.from_name,
                            a.from_address,
                            a.username,
                            a.imap_host,
                            a.imap_port,
                            a.smtp_host,
                            a.smtp_port,
                            a.smtp_security.as_str(),
                            if a.remote_allowed { "  remote host allowed" } else { "  this machine only" }
                        );
                        if let Some(link) = &a.oauth {
                            println!(
                                "    signs in through the browser ({}); the keychain holds a sign-in token, not a password",
                                link.provider
                            );
                        }
                    }
                }
                AccountCmd::Remove { label } => {
                    let account = store.account(&label)?;
                    // The password goes first and in every case. A missing
                    // keychain entry is not an error.
                    keychain_for(account.is_local()).delete(&account.secret_key()).ok();
                    if store.remove_account(&label)? {
                        println!("account `{label}` and its keychain entry removed");
                    } else {
                        println!(
                            "keychain entry for `{label}` removed. The account's name stays in the store because letters were drafted or sent from it; without the password it can no longer connect."
                        );
                    }
                }
            }
            Ok(())
        }
        Cmd::Providers => {
            print!("{}", providers::table());
            println!("\nBrowser sign-in (no password; add with --oauth KEY --client-id ID):");
            for p in oauth::PRESETS {
                println!(
                    "  {:<10} {}  IMAP {}:{}  SMTP {}:{} ({})\n             {}\n             source: {}",
                    p.key,
                    p.name,
                    p.imap_host,
                    p.imap_port,
                    p.smtp_host,
                    p.smtp_port,
                    p.smtp_security.as_str(),
                    p.note,
                    p.source
                );
            }
            Ok(())
        }
        Cmd::Draft { kind } => {
            let store = open_store(&data_dir)?;
            let templates = templates_in(&data_dir);
            let now = now_utc().date_naive();
            let edits = data_dir.join("drafts");
            let letter = match &kind {
                DraftCmd::Erasure(_) => LetterKind::Erasure,
                _ => LetterKind::Access,
            };
            let mut record_notes: Vec<String> = Vec::new();
            let id = match kind {
                DraftCmd::Show { draft } => {
                    print!("{}", letters::preview(&store, draft)?);
                    return Ok(());
                }
                DraftCmd::Edit { draft } => {
                    let path = letters::start_editing_draft(&store, draft, &edits)?;
                    println!("Draft #{draft} is in this file for you to edit:");
                    println!("  {}", path.display());
                    println!("Open it in any text editor, change the wording, save it. On a Mac: open -t \"{}\"", path.display());
                    println!("Then read it back with: setaright draft save {draft}");
                    println!("Only this one letter changes. The recipient stays the same. Nothing has been sent.");
                    return Ok(());
                }
                DraftCmd::Save { draft } => {
                    if letters::save_edited_draft(&store, draft, &edits)? {
                        println!("Draft #{draft} now has your wording. Nothing has been sent.");
                    } else {
                        println!("Draft #{draft}: the text is the same as before. Nothing has been sent.");
                    }
                    println!("See it with: setaright draft show {draft}    Send it with: setaright send {draft}");
                    return Ok(());
                }
                DraftCmd::Export { draft, open } => {
                    let exported = letters::export_draft(&store, draft, &data_dir.join("outbox-by-hand"))?;
                    println!("Draft #{draft} is ready for your own mail program. Nothing has been sent.\n");
                    println!("  E-mail file: {}", exported.path.display());
                    println!("  It opens as a new message in Thunderbird and in classic Outlook. Read it there and send it.\n");
                    println!("  Or this link, which every mail program understands (no thread headers):\n  {}\n", exported.mailto);
                    println!("After sending, record it here so the period is counted: setaright draft sent {draft} --on YYYY-MM-DD");
                    if open && oauth::open_in_browser(&exported.path.to_string_lossy()).is_err() {
                        println!("Could not open it; open the file above yourself.");
                    }
                    return Ok(());
                }
                DraftCmd::Pdf { draft, out } => {
                    let pdf = letters::letter_pdf(&store, draft, now)?;
                    let path = out.unwrap_or_else(|| data_dir.join("outbox-by-hand").join(format!("letter-{draft}.pdf")));
                    if let Some(parent) = path.parent() {
                        std::fs::create_dir_all(parent).map_err(|e| format!("{}: {e}", parent.display()))?;
                    }
                    std::fs::write(&path, pdf).map_err(|e| format!("{}: {e}", path.display()))?;
                    println!("Draft #{draft} as a letter on paper: {}", path.display());
                    println!("Print it, sign it and post it. Nothing has been sent.");
                    println!("After posting, record it here so the period is counted: setaright draft sent {draft} --on YYYY-MM-DD");
                    return Ok(());
                }
                DraftCmd::Sent { draft, on } => {
                    let request = letters::mark_sent_by_hand(&store, draft, on)?;
                    println!("Draft #{draft} recorded as sent by you on {on}, with request #{request}. The period counts from that day.");
                    println!("Replies are tied to it by sender and subject if your mail program changed the message's ID.");
                    return Ok(());
                }
                DraftCmd::Access(args) | DraftCmd::Erasure(args) => {
                    let to = recipient(&data_dir, &store, &args)?;
                    let draft_fn = if to.by_post { letters::draft_postal_request } else { letters::draft_request_special };
                    let id = draft_fn(
                        &store,
                        &templates,
                        &store.account(&args.account)?,
                        letter,
                        to.language,
                        &to.company,
                        &to.address,
                        &to.address_source,
                        to.special_for(letter),
                        args.today.unwrap_or(now),
                    )?;
                    record_notes = to.notes;
                    id
                }
                DraftCmd::Reminder(args) => letters::draft_reminder(
                    &store,
                    &templates,
                    args.request,
                    language(&args.lang)?,
                    args.today.unwrap_or(now),
                    HolidayCalendar::DeNationwide,
                )?,
                DraftCmd::IdReply(args) => {
                    letters::draft_id_reply(&store, &templates, args.request, language(&args.lang)?, args.today.unwrap_or(now))?
                }
                DraftCmd::ClarificationReply(args) => {
                    letters::draft_clarification_reply(&store, &templates, args.request, language(&args.lang)?, args.today.unwrap_or(now))?
                }
            };
            let draft = store.draft(id)?;
            println!(
                "draft #{id} stored ({}, text: {}), to {} at {}. Nothing has been sent.",
                draft.kind.as_str(),
                draft.template,
                draft.company,
                draft.to_address
            );
            println!("Address from: {}", draft.address_source);
            if draft.by_post {
                println!("The directory has no e-mail address for it: this letter goes by post. Make its PDF: setaright draft pdf {id}");
            }
            for note in &record_notes {
                println!("Note: {note}");
            }
            println!("Read it with: setaright draft show {id}    Change this one letter: setaright draft edit {id}");
            println!("Send it with: setaright send {id}");
            Ok(())
        }
        Cmd::UpdateCheck => {
            use setaright_core::update_check;
            let latest = update_check::fetch(update_check::url_for(update_check::CURRENT), update_check::CURRENT, true)?;
            if update_check::is_newer(&latest.version, update_check::CURRENT) {
                println!(
                    "Version {} is out{} (you have {}). Download it from {}",
                    latest.version,
                    latest.published.map(|d| format!(", published {d}")).unwrap_or_default(),
                    update_check::CURRENT,
                    latest.page.as_deref().unwrap_or(update_check::RELEASES_PAGE)
                );
            } else {
                println!("You have the newest version ({}).", update_check::CURRENT);
            }
            Ok(())
        }
        Cmd::RecoveryWords => {
            let _store = open_store(&data_dir)?;
            let path = data_dir.join("setaright.sqlite");
            let key = setaright_core::dbkey::load(&Keychain::new(Keychain::SERVICE), &path)?
                .ok_or_else(|| "no key for this database in the password store".to_string())?;
            println!("The 24 recovery words of the database in {}:\n", data_dir.display());
            println!("{}\n", key.words().as_str());
            println!(
                "Anyone with these words can open the database. Write them on paper and keep them safe; do not save them on this computer."
            );
            Ok(())
        }
        Cmd::Recover => {
            let path = data_dir.join("setaright.sqlite");
            if setaright_core::dbkey::file_state(&path) != setaright_core::dbkey::FileState::Encrypted {
                return Err(format!("there is no encrypted database in {}", data_dir.display()));
            }
            let words = secret::prompt("The 24 recovery words (not shown as you type): ")?;
            setaright_core::dbkey::recover(&path, &Keychain::new(Keychain::SERVICE), words.expose())?;
            println!("The database opens again; its key is back in this computer's password store.");
            Ok(())
        }
        Cmd::Notices => {
            // A reader that stops early (`| head`) is not an error.
            use std::io::Write;
            let _ = std::io::stdout().write_all(setaright_core::NOTICES.as_bytes());
            Ok(())
        }
        Cmd::Company { action } => {
            let folder = companies_in(&data_dir);
            match action {
                CompanyCmd::Import { folder: from, source } => {
                    let report = companies::import(&from, &folder, &source)?;
                    println!("{} company records imported into {}", report.imported, folder.display());
                    println!("Find one with: setaright company find TEXT");
                    if !report.skipped.is_empty() {
                        println!("{} files were left out:", report.skipped.len());
                        for (file, reason) in report.skipped.iter().take(20) {
                            println!("  {file}: {reason}");
                        }
                        if report.skipped.len() > 20 {
                            println!("  … and {} more", report.skipped.len() - 20);
                        }
                    }
                }
                CompanyCmd::Find { text } => {
                    let directory = companies::Directory::load(&folder)?;
                    if directory.is_empty() {
                        return Err("the company directory is empty; fill it with `setaright company import FOLDER`".to_string());
                    }
                    let hits = directory.find(&text, 15);
                    if hits.is_empty() {
                        println!("No company found for \"{text}\" among {} records.", directory.len());
                    }
                    for company in hits {
                        print!("{}", company.summary());
                        println!();
                    }
                }
                CompanyCmd::Update { apply, url, allow_remote_host } => {
                    if apply {
                        let (dump, state) = companies::staged(&folder)?
                            .ok_or_else(|| "there is no fetched version to apply; run `setaright company update` first".to_string())?;
                        let source = format!("Datenanfragen.de company database ({}, published {}, CC0-1.0)", state.url, state.published);
                        let applied = companies::apply_update(&folder, &dump, &state, &source)?;
                        println!(
                            "Directory updated: {} companies, {} removed. Your own corrections were kept.",
                            applied.written, applied.removed
                        );
                        return Ok(());
                    }
                    match companies::fetch_update(&folder, &url, allow_remote_host, local_test_ca.as_deref())? {
                        companies::Fetched::UpToDate => {
                            println!("You have the current version. Nothing was downloaded.");
                        }
                        companies::Fetched::New { dump, state } => {
                            let current = companies::Directory::load_base(&folder)?;
                            let change = companies::diff(&current, &dump);
                            println!(
                                "New version published {}: {} companies ({} now).",
                                state.published,
                                dump.records.len(),
                                current.len()
                            );
                            println!(
                                "  {} new, {} changed, {} removed, {} entries left out as unreadable.",
                                change.added.len(),
                                change.changed.len(),
                                change.removed.len(),
                                dump.skipped.len()
                            );
                            for (slug, name, what) in change.changed.iter().take(15) {
                                println!("  changed  {name} ({slug}): {}", what.join("; "));
                            }
                            if change.changed.len() > 15 {
                                println!("  … and {} more changed", change.changed.len() - 15);
                            }
                            for (slug, note) in change.removed.iter().take(15) {
                                println!("  removed  {slug}: {note}");
                            }
                            // Requests whose address came from a record that changes.
                            let store = open_store(&data_dir)?;
                            let touched: Vec<&str> = change
                                .changed
                                .iter()
                                .map(|(slug, _, _)| slug.as_str())
                                .chain(change.removed.iter().map(|(slug, _)| slug.as_str()))
                                .collect();
                            for request in store.requests()? {
                                if let Some(slug) = touched.iter().find(|slug| request.address_source.contains(&format!("record `{slug}`")))
                                {
                                    println!(
                                        "  your request #{} to {} used the record `{slug}`. It keeps the address you wrote to.",
                                        request.id, request.company
                                    );
                                }
                            }
                            println!("\nNothing has been changed yet. Apply with: setaright company update --apply");
                        }
                    }
                }
                CompanyCmd::Edit { slug, name, email, address, web } => {
                    let company = companies::save_own(
                        &folder,
                        &slug,
                        &companies::OwnChange { name, email, address: address.map(|a| a.replace(", ", "\n")), web },
                    )?;
                    print!("{}", company.summary());
                    println!("Saved as your own correction; it stays when the directory is updated.");
                    println!("To help others, suggest it to Datenanfragen.de yourself: {}", companies::suggest_link(&slug, true));
                }
                CompanyCmd::Add { slug, name, email, address, web } => {
                    if companies::Directory::load(&folder)?.get(&slug).is_some() {
                        return Err(format!("`{slug}` exists already; change it with `setaright company edit {slug}`"));
                    }
                    let company = companies::save_own(
                        &folder,
                        &slug,
                        &companies::OwnChange {
                            name: Some(name),
                            email: Some(email),
                            address: address.map(|a| a.replace(", ", "\n")),
                            web,
                        },
                    )?;
                    print!("{}", company.summary());
                    println!("Added as your own company. Draft to it with --company-slug {slug}.");
                }
                CompanyCmd::Reset { slug } => {
                    if companies::remove_own(&folder, &slug)? {
                        println!("Your own version of `{slug}` is gone; the directory's record counts again.");
                    } else {
                        println!("There was no own version of `{slug}`.");
                    }
                }
                CompanyCmd::Suggest { slug } => {
                    println!("Suggest a correction for `{slug}` on this page (in your browser; nothing is sent from here):");
                    println!("  {}", companies::suggest_link(&slug, true));
                    println!("  in English: {}", companies::suggest_link(&slug, false));
                }
                CompanyCmd::AddList { list, file, date } => {
                    let which = extra::List::parse(&list).ok_or_else(|| format!("`{list}` is not a known list; use `cnil` or `mddr`"))?;
                    let report = extra::add(&folder, which, &file, &date)?;
                    println!("{} organisations kept from {}", report.kept, which.source_line(date.trim()));
                    if report.personal_addresses_dropped > 0 {
                        println!("{} addresses left out because they may name a person", report.personal_addresses_dropped);
                    }
                    if report.without_contact > 0 {
                        println!("{} organisations left out: no usable address or contact page", report.without_contact);
                    }
                    if report.duplicates > 0 {
                        println!("{} entries were the same organisation again", report.duplicates);
                    }
                    println!(
                        "Companies already in the Datenanfragen.de directory keep that record. Setaright has not checked these entries."
                    );
                }
                CompanyCmd::DownloadList { list, allow_remote_host } => {
                    let which = extra::List::parse(&list).ok_or_else(|| format!("`{list}` is not a known list; use `cnil` or `mddr`"))?;
                    let report = extra::download(&folder, which, &extra::Endpoints::default(), allow_remote_host, None)?;
                    println!("{} organisations kept", report.kept);
                    if report.personal_addresses_dropped > 0 {
                        println!("{} addresses left out because they may name a person", report.personal_addresses_dropped);
                    }
                    if report.without_contact > 0 {
                        println!("{} organisations left out: no usable address or contact page", report.without_contact);
                    }
                    for stored in extra::stored(&folder).into_iter().filter(|s| s.id == which.id()) {
                        println!("Source: {}", stored.source);
                    }
                }
                CompanyCmd::Lists => {
                    let lists = extra::stored(&folder);
                    if lists.is_empty() {
                        println!("No extra lists. Add one with: setaright company add-list cnil FILE --date YYYY-MM-DD");
                    }
                    for list in lists {
                        println!("{}  {} organisations  ({})", list.id, list.records, list.source);
                    }
                }
                CompanyCmd::RemoveList { list } => {
                    let which = extra::List::parse(&list).ok_or_else(|| format!("`{list}` is not a known list; use `cnil` or `mddr`"))?;
                    if extra::remove(&folder, which)? {
                        println!("Removed the list {}.", which.id());
                    } else {
                        println!("The list {} was not on this machine.", which.id());
                    }
                }
                CompanyCmd::Show { slug } => {
                    let directory = companies::Directory::load(&folder)?;
                    let company = directory.get(&slug).ok_or_else(|| format!("no company `{slug}` in the directory"))?;
                    print!("{}", company.summary());
                    if company.source.is_none() && !directory.source.is_empty() {
                        println!("  source: {}", directory.source);
                    }
                    if company.email.is_some() {
                        println!("\nDraft a letter to it: setaright draft access --account LABEL --company-slug {slug}");
                    } else {
                        println!(
                            "\nNo e-mail address in the record, so this tool cannot write to it. Sending by web form or post is not built."
                        );
                    }
                }
            }
            Ok(())
        }
        Cmd::Template { action } => {
            let templates = templates_in(&data_dir);
            let languages = [Language::German, Language::English];
            match action {
                TemplateCmd::List => {
                    for kind in LetterKind::ALL {
                        for language in languages {
                            let which = if templates.is_own(kind, language) {
                                format!("your own text  ({})", templates.path(kind, language).unwrap_or_default().display())
                            } else {
                                "built-in text".to_string()
                            };
                            println!("{:<9} {}  {:<42} {which}", kind.as_str().replace('_', "-"), language.as_str(), kind.describe());
                        }
                    }
                    println!("\nChange one with: setaright template edit LETTER LANGUAGE   (for example: template edit access de)");
                }
                TemplateCmd::Show { kind, lang } => {
                    let (kind, lang) = (letter_kind(&kind)?, language(&lang)?);
                    println!(
                        "{} ({}): {}\n",
                        kind.describe(),
                        lang.as_str(),
                        if templates.is_own(kind, lang) { "your own text" } else { "built-in text" }
                    );
                    print!("{}", templates.text(kind, lang)?);
                }
                TemplateCmd::Edit { kind, lang } => {
                    let (kind, lang) = (letter_kind(&kind)?, language(&lang)?);
                    let had_own = templates.is_own(kind, lang);
                    let path = templates.start_own(kind, lang)?;
                    if had_own {
                        println!("Your own text for the {} ({}) is in:", kind.describe(), lang.as_str());
                    } else {
                        println!("Made your own copy of the {} ({}), starting from the built-in text:", kind.describe(), lang.as_str());
                    }
                    println!("  {}", path.display());
                    println!("Open that file in any text editor, change the wording, save it. On a Mac: open -t \"{}\"", path.display());
                    println!("Then check it with: setaright template check");
                    println!("Letters drafted from now on use your text. Drafts that already exist keep theirs.");
                }
                TemplateCmd::Check => {
                    let mut own = 0;
                    let mut broken = 0;
                    for kind in LetterKind::ALL {
                        for language in languages {
                            if !templates.is_own(kind, language) {
                                continue;
                            }
                            own += 1;
                            let name = format!("{} {}", kind.as_str().replace('_', "-"), language.as_str());
                            match templates::check(kind, &templates.text(kind, language)?) {
                                Ok(notes) => {
                                    println!("{name}: can be used");
                                    for note in notes {
                                        println!("  note: {note}");
                                    }
                                }
                                Err(error) => {
                                    broken += 1;
                                    println!("{name}: CANNOT be used: {error}");
                                }
                            }
                        }
                    }
                    if own == 0 {
                        println!("You have no texts of your own; all letters use the built-in text.");
                    }
                    if broken > 0 {
                        return Err(format!("{broken} of your texts cannot be used until fixed"));
                    }
                }
                TemplateCmd::Reset { kind, lang } => {
                    let (kind, lang) = (letter_kind(&kind)?, language(&lang)?);
                    if templates.reset(kind, lang)? {
                        println!(
                            "Your own text for the {} ({}) is removed; the built-in text is used again.",
                            kind.describe(),
                            lang.as_str()
                        );
                    } else {
                        println!("The {} ({}) already uses the built-in text.", kind.describe(), lang.as_str());
                    }
                }
            }
            Ok(())
        }
        Cmd::Drafts => {
            let store = open_store(&data_dir)?;
            for d in store.drafts()? {
                let state = match (&d.sent_on, &d.message_id) {
                    (Some(on), Some(id)) => format!("sent {on} <{id}>"),
                    _ => "not sent".to_string(),
                };
                println!("draft #{}  {}  {}  to {}  \"{}\"  [{}]", d.id, d.kind.as_str(), d.company, d.to_address, d.subject, state);
            }
            Ok(())
        }
        Cmd::Send { draft, today } => {
            let store = open_store(&data_dir)?;
            // The confirmation has to be typed by a person at a terminal.
            if !std::io::stdin().is_terminal() {
                return Err("sending needs a terminal: the confirmation has to be typed by you".to_string());
            }
            let stored = store.draft(draft)?;
            let account = store.account_by_id(stored.account_id)?;
            let keychain = keychain_for(account.is_local());
            let notes = letters::record_notes(&companies_in(&data_dir), &stored.address_source);
            let outcome = letters::send_draft(
                &store,
                &keychain,
                draft,
                today.unwrap_or_else(|| now_utc().date_naive()),
                local_test_ca.as_deref(),
                |message, phrase| {
                    println!("This is the complete message. Nothing has been sent yet.\n");
                    println!("{message}");
                    for note in &notes {
                        println!("note from the company directory: {}", note.english());
                    }
                    println!("To send exactly this one message, type: {phrase}");
                    println!("Anything else cancels.");
                    let mut typed = String::new();
                    std::io::stdin().read_line(&mut typed).ok();
                    typed
                },
            )?;
            match outcome {
                letters::SendOutcome::Sent { message_id, request_id } => {
                    println!("sent. Message-ID <{message_id}>, recorded with request #{request_id}.");
                    println!("See it with: setaright status");
                }
                letters::SendOutcome::NotConfirmed => {
                    println!("not sent: the confirmation was not typed. The draft is kept.");
                }
            }
            Ok(())
        }
        Cmd::TestServers { mailbox, outbox, ca_file, dummy_password_file, imap_port, smtp_port, user, uid_validity } => {
            // A dummy password for the throwaway servers, made here. It
            // protects nothing; it exists so the login path can be tested.
            let dummy: String = (0..2)
                .map(|_| {
                    use std::hash::{BuildHasher, Hasher};
                    format!("{:016x}", std::collections::hash_map::RandomState::new().build_hasher().finish())
                })
                .collect();
            let dummy = format!("dummy-{dummy}");
            let servers = test_servers::TestServers::start(test_servers::TestServerConfig {
                mailbox,
                outbox,
                username: user.clone(),
                password: dummy.clone(),
                uid_validity,
                imap_port,
                smtp_port,
                verbose: true,
                bearer_token: Some(format!("{dummy}-token")),
            })?;
            // A stand-in for a provider's browser sign-in, for trying
            // `account add --oauth custom` on this machine.
            let fake_oauth = test_servers::FakeOAuth::start("local-test-client", &format!("{dummy}-token"))?;
            std::fs::write(&ca_file, &servers.ca_pem).map_err(|e| format!("{}: {e}", ca_file.display()))?;
            std::fs::write(&dummy_password_file, &dummy).map_err(|e| format!("{}: {e}", dummy_password_file.display()))?;
            println!(
                "test servers on 127.0.0.1: IMAP {} (TLS), SMTP {} (TLS) and SMTP {} (STARTTLS), user `{user}`. They store mail and pass nothing on. Stop with Ctrl-C.",
                servers.imap_port, servers.smtp_port, servers.smtp_starttls_port
            );
            println!("certificate authority: {}", ca_file.display());
            println!("dummy password (not a real one): {}", dummy_password_file.display());
            println!(
                "browser sign-in stand-in: client ID `local-test-client`, sign-in {}, token {}",
                fake_oauth.authorize_url(),
                fake_oauth.token_url()
            );
            loop {
                std::thread::park();
            }
        }
    }
}

fn main() -> ExitCode {
    match run() {
        Ok(()) => ExitCode::SUCCESS,
        Err(message) => {
            eprintln!("error: {message}");
            ExitCode::FAILURE
        }
    }
}
