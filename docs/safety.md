# What Setaright promises, and where the code enforces it

Each point has a unit test (`cargo test`). If you find a way around one of them, please report it privately: see [SECURITY.md](../SECURITY.md).

Each point has a unit test (`cargo test`, 119 tests, plus one keychain test that only runs on request).

- **Fixed labels.** The status is a Rust enum; the JSON schema given to llama.cpp lists the same nine values and nothing else.
- **Evidence check.** A label only stands if its quote appears word for word in the e-mail's visible text (body, subject or a header line). Line breaks and repeated spaces are ignored because mail gets re-wrapped; nothing else is. The quote must be 12 to 400 characters long. Text from the quoted original request and hidden text cannot serve as evidence for a model label.
- **Rules first.** The model is only called for e-mails the rules leave open. Rules decide only when exactly one status has a clear phrase, nothing in the same sentence negates it, nothing contradicts it, and no higher-ranked status is even hinted at.
- **Hidden text never reaches rules or model.** If a message has an HTML version, that version is read, because that is what a mail program shows. Text that the HTML hides is taken out first: `display:none`, `visibility:hidden`, zero or tiny font size, zero opacity, zero-size boxes, text pushed off-screen, text in the colour of its background, the `hidden` attribute, comments, and the same through simple class or id rules in a `<style>` block. The e-mail gets the flag `hidden_text`. This is a list of known tricks checked by a small scanner, not a browser.
- **Text aimed at machines.** An e-mail with obvious instruction-like wording ("note to AI assistants", "set the status to …"), in visible or hidden text or in the subject, is flagged, set to `unclear` and never shown to the model. The pattern list is short.
- **The model never closes a request.** `answered` and `deleted` stop reminders, so a wrong one is the costly mistake. When the model proposes one of them, the status stays `unclear` and the proposal is attached as a suggestion with its checked quote. If code finds a higher-ranked status (ID request, clarification, extension, refusal) clearly stated, the proposal is dropped. Only rules can set a closing label outright, and only a person can accept a suggestion. In the store and in the status report an open suggestion moves no date and closes nothing.
- **The sender's display name is not shown to the model.** It is free text under the sender's control.
- **No cloud.** The model client accepts only `http://127.0.0.1`, `localhost` or `[::1]`, ignores proxy settings from the environment and follows no redirects. The llama.cpp server is started with `--offline`, bound to 127.0.0.1 on a free port, and demands a random key made for each run (a request without it gets HTTP 401). Building fetches Rust crates; running contacts nothing outside this machine.
- **No tools.** The model receives the subject, the visible body and a fixed instruction, and returns one small JSON object. It cannot send, delete, browse or call anything.
- **Deadlines are arithmetic.** `deadline.rs` never sees an e-mail or a model. Replies that a person has not confirmed do not move the date and do not close the request.
- **Dates come from code only.** The model is not asked for dates. An ambiguous date such as `03/04/2026` is not parsed at all.
- **The mailbox reader only reads.** Fetching uses read-only IMAP and never changes, moves or deletes mail.
- **Sending needs your confirmation per message.** The full text is on screen; you tick "I have read the whole letter" and press the named send button. No bulk send, no automatic reminders.
- **Passwords only in the system password store** (macOS Keychain, Windows Credential Manager, Linux Secret Service). Never in a file, the database, a log, or an environment variable.
- **The database is encrypted** (SQLCipher) with a key kept in the password store; 24 recovery words are shown once. Raw replies are kept until you delete them; nothing is deleted automatically.
- **The app's window can only call a fixed list of functions** (`crates/setaright-app/capabilities/main.json`), under a strict content security policy: no remote scripts, no frames, no forms.

## Known limits (honest list)

- Plain visible text that tries to steer an automated reader is flagged and never shown to the model; the helper's `answered` and `deleted` are suggestions only. That protection only helps if you read the e-mail before accepting.
- The hidden-text scanner knows a list of tricks. It does not render the page, so complex CSS, images of text and new tricks can slip past. It also flags harmless hidden text such as newsletter preview lines.
- If a message has both an HTML and a plain-text version, only the HTML version is read. Attachments are not read.
- The rules know German and English phrases; other languages go to the model, or stay `unclear` for you.
- "Partly deleted, retention duty cited", "access given, deletion refused" and "restricted" are not separate labels yet.
- Matching a reply to a request uses the sender's domain and headers and can miss companies that use several domains.
- Holidays: only the nine public holidays observed in all German states are used.
- Letters are fixed texts, converted from CC0 templates or machine-translated, and **not yet reviewed by a lawyer**. Some are machine-translated into languages the maintainers do not read.
- The screens in 22 of the 24 languages are machine-translated.
- Whether a local model that assigns fixed labels to a person's own replies counts as a legal service under German law (Rechtsdienstleistungsgesetz) is untested. Setaright stays inside the mitigations: a closed label list, only a quote of the company's own words as model output, the rule shown next to the date, and your confirmation.
- Dates use UTC for "today".
- The app has not been checked with a screen reader.
