# Security policy

Setaright keeps people's mail passwords and encrypted mail data on their own computer, so security reports matter. Thank you for taking the time.

## Reporting a vulnerability

**Please do not open a public issue.** Use GitHub's private reporting: open the repository's **Security** tab and choose **Report a vulnerability**.

Include what you found, the steps to repeat it, the version (Settings, About) and your system. You will get an answer within 7 days, and we will tell you when a fix is out. Please give us 90 days before you publish details.

## What is in scope

- Anything that lets a company, an e-mail or a web page read stored passwords, tokens or the database, send mail the person did not confirm, or run code on the computer.
- Ways around the guards listed in [docs/safety.md](docs/safety.md): the confirmation before sending, the local-only AI model, the evidence check, the loopback-only model client, the encrypted database and the key handling.
- Prompt-injection in an incoming e-mail that makes the reply helper set a label that closes a request, or leak anything.
- The update check: anything that lets a forged answer make the app download or run something.

## Out of scope

- Findings that need a computer that is already fully compromised (malware running as the same user).
- Reports about test servers and test data under `testset/`.
- Spelling or wording of machine-translated screen texts and letters: open a normal issue.

## Supported versions

The latest release and the `main` branch.
