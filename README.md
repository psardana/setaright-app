<h1 align="center">Setaright</h1>

<p align="center">
  <strong>Ask companies what they know about you, and keep track of what they answer.</strong><br>
  A desktop app that writes your GDPR access and erasure requests, sends them from your own mailbox,
  reads the replies on your own computer and counts the legal deadline for you. Nothing is uploaded, nothing is sent without your confirmation.
</p>

<p align="center">
  <a href="https://github.com/psardana/setaright-app/actions/workflows/ci.yml"><img alt="CI" src="https://github.com/psardana/setaright-app/actions/workflows/ci.yml/badge.svg"></a>
  <a href="https://github.com/psardana/setaright-app/releases/latest"><img alt="Latest release" src="https://img.shields.io/github/v/release/psardana/setaright-app?include_prereleases"></a>
  <img alt="macOS, Windows, Linux" src="https://img.shields.io/badge/platforms-macOS%20%C2%B7%20Windows%20%C2%B7%20Linux-black">
  <img alt="Rust" src="https://img.shields.io/badge/built%20with-Rust%20%2B%20Tauri%202-orange">
  <img alt="24 EU languages" src="https://img.shields.io/badge/screens-24%20EU%20languages-blue">
  <a href="LICENSE"><img alt="GPL-3.0-or-later" src="https://img.shields.io/badge/licence-GPL--3.0--or--later-blue"></a>
  <img alt="Runs locally" src="https://img.shields.io/badge/runs-100%25%20local-2ea44f">
</p>

<p align="center">
  <img alt="The Setaright home screen: every request with its company, status and due date" src="docs/images/home.png" width="860">
</p>

<p align="center">
  <a href="#why-setaright">Why</a> ·
  <a href="#what-it-does">What it does</a> ·
  <a href="#how-it-works">How it works</a> ·
  <a href="#install">Install</a> ·
  <a href="#your-first-request">First request</a> ·
  <a href="#privacy-and-safety">Privacy and safety</a> ·
  <a href="#the-reply-helper">Reply helper</a> ·
  <a href="#status">Status</a> ·
  <a href="#faq">FAQ</a> ·
  <a href="#contributing">Contributing</a>
</p>

## See it in action

| Ask a company | Read the letter, then confirm |
| --- | --- |
| <img alt="Ask a company: search the directory" src="docs/images/new.png" width="420"> | <img alt="The letter in full before sending, with the confirmation box and the named send button" src="docs/images/letter.png" width="420"> |

| A reply, with the sentence it rests on | The request and its deadline |
| --- | --- |
| <img alt="A reply with the suggested label Answered and the marked sentence" src="docs/images/reply.png" width="420"> | <img alt="A request's history and deadline panel" src="docs/images/request.png" width="420"> |

| Find companies in your mailbox | Connect your mailbox |
| --- | --- |
| <img alt="Companies found in the mailbox, nothing pre-ticked" src="docs/images/companies.png" width="420"> | <img alt="Mailbox set-up with a step-by-step guide for the provider" src="docs/images/setup.png" width="420"> |

The screenshots show made-up demo data.

## Why Setaright

The GDPR gives you the right to ask any company for a copy of your data (Art. 15) and to ask it to delete your data (Art. 17). The company must answer within one month. In practice you have to find the right address, write a careful letter, remember what you sent, read replies that ask for your ID or say "we need two more months", and work out whether the company is late.

Setaright does the paperwork and leaves the decisions to you:

- **Find the company** in a directory of data protection contacts, then pick the right letter.
- **Send the letter from your own mailbox**, after you have read the whole text and ticked a box. Not from a server of ours: there is none.
- **Read the replies on your computer.** A fixed set of rules, and optionally a small AI model that runs on your computer, suggests what a reply means ("asks for ID", "refused", "answered"...). You confirm.
- **Count the deadline** the way the law and the data protection authorities count it, and show the rule next to the date.
- **Remind and answer**: reminder letters, replies to "send proof of identity", and letters by post as a PDF when a company has no e-mail address.

Everything stays in an encrypted database on your computer.

## What it does

- Access (Art. 15) and erasure (Art. 17) requests, reminders and proof-of-identity replies. Letters in **12 languages** (cs, de, el, en, es, fr, hr, it, nl, pt, ro, sv), built from the CC0 templates of [Datenanfragen.de](https://www.datenanfragen.de) plus special texts for church bodies, tracking companies and some authorities. Editable: change one letter, or your own wording for all.
- **Screens in all 24 EU languages.** German and English are written by hand, the other 22 are machine-translated and marked as such. See [Contributing](#contributing) if you can help.
- **Company directory** (Datenanfragen.de, CC0) shown for your countries by default; optional extra lists for France (CNIL) and the Netherlands (My Data Done Right) that you download with one click from their source. Your own corrections are kept.
- **Your mailbox, your way:** browser sign-in for Outlook.com and Gmail, app passwords for GMX, web.de, Posteo, Yahoo and others, server settings looked up from Thunderbird's database of providers, step-by-step instructions on screen. Passwords are kept in the system password store (macOS Keychain, Windows Credential Manager, Linux Secret Service).
- **Find companies in your mailbox:** reads only sender and date, nothing is pre-ticked, and the companies you tick get letter drafts. Nothing is sent.
- **Status hub:** one line per request with its due date, overdue flag and the labelled replies.
- **Deadline function** following Art. 12(3) GDPR and the EDPB guidelines, with extension notices, weekends and public holidays, and a conservative reading of what a proof-of-identity request does to the period. See [docs/deadlines.md](docs/deadlines.md).
- **Encrypted database** (SQLCipher) with a key in your password store and **24 recovery words** shown once. You delete one reply or all replies yourself; nothing is deleted automatically.
- **Update notice.** On a click (or weekly, if you switch it on) the app asks this repository's public releases page for a newer version. It sends nothing about you and can be switched off.
- **A command-line program** (`setaright`) that does the same from a terminal, for scripts and for people who prefer it.
- **Free, with no limits.** No licence key, no free tier, no account. See [Supporting the project](#supporting-the-project) if you want to say thanks.

## How it works

```mermaid
flowchart LR
    A[Pick a company<br/>directory or mailbox scan] --> B[Letter in your language<br/>fixed text, editable]
    B --> C{You read it<br/>and confirm}
    C -->|send| D[Your own mailbox<br/>SMTP]
    D --> E[Company]
    E -->|reply| F[Read-only IMAP<br/>fetch new mail]
    F --> G[Rules first<br/>then optional local AI]
    G --> H[Label + quote<br/>suggestion only]
    H --> I{You confirm}
    I --> J[Status and deadline<br/>computed in code]
    J --> B
```

Three things are deliberate:

1. **The software never decides for you.** The helper offers a label from a fixed list and the exact sentence from the company's own e-mail that backs it. A closing label (`answered`, `deleted`) is only ever set by you.
2. **Dates come from code.** A model is never asked for a date or a deadline.
3. **There is no server.** No account, no telemetry, no cloud. Only your mail provider, the company you write to and (when you click) the public lists and the model download are contacted.

## Install

> Setaright is at version 0.2 and in testing. Read [Status](#status) before you rely on it.

Download the installer for your system from the [releases page](https://github.com/psardana/setaright-app/releases/latest) and check its checksum (`SHA256SUMS`).

| System | File | Notes |
| --- | --- | --- |
| macOS 13+ (Apple Silicon, Intel) | `Setaright_<version>_aarch64.dmg` / `_x64.dmg` | Not signed yet: right-click, Open, until signing is set up. |
| Windows 11 (x64, ARM64) | `Setaright_<version>_x64-setup.exe` | Not signed yet: Windows SmartScreen asks once. |
| Debian, Ubuntu | `Setaright_<version>_amd64.deb` / `_arm64.deb` | `sudo apt install ./Setaright_*.deb` |

**Build from source** (Rust stable, Node.js 20+ only for a syntax check, Python 3):

```sh
git clone https://github.com/psardana/setaright-app.git
cd setaright-app
cargo install tauri-cli --version 2.12.4 --locked
cd crates/setaright-app && cargo tauri build
```

On Linux, install the Tauri packages first; on Windows you need Perl for the bundled SQLCipher/OpenSSL build. All details, including the environment variables for your own Google and Microsoft sign-in registration, are in [docs/building.md](docs/building.md).

## Your first request

1. **Start** and write down the 24 recovery words. They are the only way back into your data if the password store is lost.
2. **Add your mailbox.** Pick your provider; the app tells you what to switch on there (for example IMAP, or an app password) and checks the login.
3. **Your details.** Name and, if the company asks for proof, the address or customer number you used with them. Stored only on your computer.
4. **New request.** Search a company, choose access or erasure, read the letter.
5. **Confirm and send.** Tick "I have read the whole letter", press the named send button. The app saves the request and starts the clock.
6. **When a reply comes,** open the request. The app shows the reply, the suggested label, the quote that backs it, and what the deadline looks like now. You confirm or change the label.

## Privacy and safety

The promises, and where they are enforced in code, are in [docs/safety.md](docs/safety.md). In short:

- **No e-mail content leaves your computer.** The AI helper is a model that runs locally; its client only talks to `127.0.0.1`, ignores proxy settings and follows no redirects.
- **Nothing is sent without your confirmation of the full text.** No bulk send, no automatic reminders.
- **The helper cannot act.** It gets the subject and visible text, answers with one small JSON object from a fixed list, and has no tools. Hidden HTML text, text aimed at AI readers and the sender's display name never reach it.
- **A label needs evidence.** The quote must appear word for word in the visible text of the e-mail.
- **Passwords only in the system password store.** Never in a file, the database, a log or an environment variable.
- **Encrypted at rest**, with a key you can recover from 24 words.

Setaright is **not a law firm and gives no legal advice.** It fills in fixed letter texts, shows what a reply says in the company's own words and counts dates. What to do next is your decision. Some wording is still waiting for a lawyer's review; see the [roadmap](ROADMAP.md).

## The reply helper

Rules read the clear cases first. For the rest, an optional model decides which of eleven fixed labels fits, with a checked quote. The model is [Gemma 4](https://ai.google.dev/gemma) (E2B, about 3.3 GB, Apache-2.0), served by [llama.cpp](https://github.com/ggml-org/llama.cpp) (MIT) that ships inside the app. **The model is downloaded only when you click**, checked against a pinned checksum, and runs offline.

Numbers, with the test set they came from, and what they do not show, are in [docs/models.md](docs/models.md) and [RESULTS.md](RESULTS.md). The short version: on 90 made-up e-mails (de and en) the stock model gets 68 right and 2 wrong; a Setaright-trained adapter gets 71 right and 0 wrong (not yet shipped in the app); **no accuracy claim is made for real mail until real replies have been donated and labelled** (see [Contributing](#contributing)).

## Supporting the project

Setaright is free software, with no limits and nothing to buy. If it saved you an evening of letter writing and you would like to say thanks, you can [buy the maintainer a coffee](https://github.com/sponsors/psardana). Telling a friend, fixing a translation or testing with your own mailbox helps just as much.

## Status

Version 0.2, testing. What has been done and what has not:

| | Built | Tests run | Used with a real mailbox |
| --- | --- | --- | --- |
| macOS, Apple Silicon | yes | yes (254 tests pass) | GMX, one test account |
| macOS, Intel | yes | not yet on an Intel Mac | not yet |
| Linux, ARM64 and x86_64 | `.deb` built (ARM64) | yes, password store included | not yet |
| Windows 11 | `.exe` built; installer in progress | yes, Credential Manager included | not yet |

Sign-in with Outlook.com and Gmail is built and registered; Google's is in testing mode (100 test users, 7-day sign-ins) until Google's verification is through. App passwords work now. All plans and open items are in [ROADMAP.md](ROADMAP.md).

## FAQ

**Does Setaright send my data to you?** There is no "you". No server, no account, no analytics. The code is here so you can check.

**Why is the AI optional?** The rules cover clear cases. The model helps with the rest, and some people prefer none. Switch it off in Settings.

**Will a company really be forced to answer?** A request under Art. 15 or 17 obliges it to answer within a month, and the authority can be asked if it does not. Setaright shows the date and the rule, and does not say that anybody broke the law.

**Which mailboxes work?** Anything with IMAP and SMTP. Outlook.com and Gmail by browser sign-in; others by app password. Microsoft 365 work accounts and Exchange are not supported.

**Can I use it for a business?** The software is GPL-licensed; the letters are written for private persons.

**Why GPL?** So that it stays inspectable and nobody can close it and resell it. See [TRADEMARKS.md](TRADEMARKS.md) for the name and logo.

**Where are the data lists from?** Letters and company data: Datenanfragen.de (CC0). Mail provider settings: Thunderbird ISPDB (MPL-2.0). France: CNIL list under Licence Ouverte 2.0. Netherlands: My Data Done Right (CC0, database only). Everything else is in [NOTICE](NOTICE).

## Contributing

Code, translations, real-world test reports and donated replies all help. Start with [CONTRIBUTING.md](CONTRIBUTING.md). Security problems: [SECURITY.md](SECURITY.md). Be kind: [CODE_OF_CONDUCT.md](CODE_OF_CONDUCT.md).

## Acknowledgements

Datenanfragen.de for the letter templates and the company directory, the Thunderbird project for the provider database, Bits of Freedom for My Data Done Right, the French CNIL for open data, the llama.cpp project, the Gemma team, and the many Rust crates listed in [NOTICE](NOTICE).

## Licence

Code: [GNU General Public License v3.0 or later](LICENSE). Data and templates keep their own licences, listed in [NOTICE](NOTICE). The name and logo are covered by [TRADEMARKS.md](TRADEMARKS.md).
