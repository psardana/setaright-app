# Architecture

Setaright is a Rust workspace. The reply engine is a library; the command line and the desktop app (Tauri 2, plain HTML/CSS/JavaScript, no frontend libraries, no Node at build time) share one core.

## Layout

```
Cargo.toml                    workspace
crates/setaright-reply/       the engine (library)
  src/email.rs                parse .eml or text; visible text only
  src/html.rs                 find and remove hidden HTML text
  src/rules.rs                the rules layer
  src/model.rs                local model client (loopback only)
  src/evidence.rs             the quote check
  src/pipeline.rs             rules, then model, then checks
  src/deadline.rs             Art. 12(3) date arithmetic
  src/server.rs               start and stop llama.cpp's server
  schema/                     JSON schema the model's answer is forced into
crates/setaright-core/        the engine, shared by the command line and the app
  src/store.rs                local SQLite store
  src/settings.rs             language, countries, local AI on/off, mail checks
  src/secret.rs               hidden password prompt; the system password store
                              (macOS Keychain, Windows Credential Manager, Linux Secret Service)
  src/i18n.rs, locales/       texts on the screens (Fluent files; all 24 EU languages, 22 machine-translated)
  src/tls.rs                  TLS settings, this-machine-only guard
  src/http.rs                 minimal HTTPS client for token requests and directory updates
  src/oauth.rs                browser sign-in (OAuth 2.0 with PKCE), token refresh
  src/imap_reader.rs          read-only, incremental IMAP reader
  src/matching.rs             tie a reply to a request
  src/templates.rs            fill the fixed letter templates
  src/letters.rs              drafts, recipients; confirm, then send one message
  src/mailer.rs               SMTP sender, e-mail file and mailto hand-off
  src/providers.rs            provider presets and set-up hints (data only)
  src/ispdb.rs                server settings from Thunderbird's ISPDB (third_party/ispdb, MPL-2.0)
  src/companies.rs            company directory: import, lookup, updates, own corrections
  src/hub.rs                  intake, status report, account check
  src/test_servers.rs         throwaway IMAP, SMTP and sign-in servers for tests
  templates/                  the eight fixed letter texts
crates/setaright-app/         the desktop app (Tauri 2), first build on macOS
  src/commands.rs             the functions the screens may call, and nothing else
  capabilities/main.json      the permission list granting exactly those functions
  ui/                         the screens: plain HTML, CSS, JavaScript (no libraries, no Node)
crates/setaright/             the command-line program
  src/main.rs                 the commands
  src/web.rs                  the browser screen (`setaright serve`), until the app replaces it
  src/evaluation.rs           test-set runs and RESULTS.md
testset/emails, labels.jsonl  86 synthetic replies with expected labels
testset/mailbox               9 synthetic messages and 6 requests for the hub demo
testset/companies             6 made-up company records for the directory tests
results/                      one JSON file per evaluation run
docs/                         deadline example, end-to-end demo script
models/, data/, target/       git-ignored
```

The project was named Setaright on 11 November 2026. Earlier runs in `RESULTS.md` were made when the tool was called `dsr-reply`.
