# Contributing to Setaright

Thank you for helping. This is a small project with a clear job: help people use their GDPR rights from their own computer, without sending their mail anywhere. Please read [docs/safety.md](docs/safety.md) first; contributions must keep those promises.

## Ways to help that need no coding

- **Translations.** Screens exist in all 24 EU languages, but 22 are machine-translated and marked so. Native speakers: read the texts of your language in `crates/setaright-core/locales/<lang>.ftl` and send fixes. Letters (access, erasure, reminder, proof-of-identity reply) exist in 12 languages in `crates/setaright-core/templates/`; legal wording needs extra care, say so in the pull request.
- **Real tests.** Try the app with your own mailbox and tell us what broke: which provider, which step, what you saw. Remove personal data first.
- **Company data.** Wrong or missing company addresses belong to the Datenanfragen.de directory (CC0); the app can keep your own corrections.
- **Replies for the accuracy set.** If you will donate a company's reply with all personal data removed and have it labelled by two people, see [docs/models.md](docs/models.md).

## Building and checking

You need Rust (stable), Node.js (only for a syntax check), Python 3. On Linux also the Tauri packages (`libwebkit2gtk-4.1-dev`, `libgtk-3-dev`, `libsoup-3.0-dev`, `libayatana-appindicator3-dev`, `libsecret-1-dev`). See [docs/building.md](docs/building.md).

```sh
sh tools/ci.sh --strict
```

runs the formatter check, clippy, all tests, the translation check, the notices check and the UI syntax check. Please run it before you open a pull request; CI runs the same script.

## Pull requests

1. Open an issue first for anything larger than a fix, so we can agree on the direction.
2. Keep a pull request to one change. Add or update tests.
3. Do not add dependencies lightly. Every new crate must have a licence compatible with GPL-3.0-or-later; run `python3 tools/notices/make_notices.py` to refresh the notices file.
4. User-facing text goes into the Fluent files, in `en` and `de` at least; other languages may stay machine-translated if marked.
5. **Sign off your commits** (`git commit -s`). That adds `Signed-off-by: Your Name <you@example.org>` and means you agree to the [Developer Certificate of Origin](https://developercertificate.org/): you wrote the change or have the right to submit it under the project's licence.

## Rules that are not negotiable

- No e-mail content leaves the computer, and no cloud AI. The model client talks to `127.0.0.1` only.
- Nothing is sent without the full text on screen and a person's confirmation. No bulk send. No automatic reminders.
- Deadlines are computed in code, never by a model. The software does not judge a case or tell people what legal step to take.
- Passwords live only in the system password store.
- Never put real people's data, real passwords or real client secrets into the repository, tests or issues.

## Licence

By contributing you agree that your contribution is licensed under GPL-3.0-or-later, like the rest of the code.
