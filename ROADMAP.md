# Roadmap

Where Setaright stands and what is next. Updated as work lands; issues carry the details. "Help wanted" marks places where outside help is most useful.

## Now (0.2, testing)

- **Every platform runs.** macOS (Apple Silicon) is the reference. Linux and Windows pass all tests, including the password-store tests, and the apps start and work in virtual machines. Remaining: Windows installer, Intel Mac and x86-64 Linux runs on real hardware.
- **Real mailboxes.** Sending and reading were proven with a GMX test account and with local test servers. Next: Outlook.com and Gmail browser sign-in, and Posteo, web.de, GMX with app passwords, each with a real account. *Help wanted: tell us how it went with your provider.*
- **Release hygiene.** Formatting and lint clean, CI on pull requests, update notice (checks this repository's releases, switchable off), signed installers once certificates exist.

## Next

- **Better reply sorting.** Close the two remaining rule gaps; ship a trained model if it keeps the bar (never more wrong labels than the stock model) on real replies. *Help wanted: donated, de-identified replies labelled by two people.*
- **Show which AI engine is in use** in Settings.
- **Letters by post:** layout polish and address handling for companies without e-mail.
- **Gmail without a test-user list:** needs Google's app verification (privacy page, domain, possibly a paid security assessment).
- **Native-speaker review** of the 22 machine-translated screen languages and the letters. *Help wanted.*
- **Lawyer review** of the letter texts, the church-body special texts, and the wording of "overdue".

## Later

- Spain: the data protection officer register (needs the authority's permission to reuse).
- Yahoo and Seznam browser sign-in.
- Labels for "partly deleted", "access given, deletion refused" and "restricted".
- Web forms and portals (a company that only accepts requests through a form).
- A screen-reader check and an accessibility pass.

## Will not do

- Any server, account, telemetry or cloud AI.
- Sending without a person confirming the full text; bulk send; automatic reminders.
- Legal judgement: Setaright shows what a reply says and counts dates, you decide.
