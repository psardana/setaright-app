# Setaright, English. Message IDs are shared by all languages.
# Every message here must also exist in every other language file;
# a test checks this.

app-name = Setaright

## The nine fixed labels for a company's reply, with one line each.
label-auto_reply = Automatic reply
label-auto_reply-desc = Out-of-office notice or automatic receipt.
label-acknowledged = Receipt confirmed
label-acknowledged-desc = The company has received the request, nothing more.
label-id_requested = ID requested
label-id_requested-desc = The company wants proof of who you are.
label-clarification_requested = Question back
label-clarification_requested-desc = The company needs a detail from you.
label-extension_claimed = More time claimed
label-extension_claimed-desc = The company extends the deadline.
label-answered = Answered
label-answered-desc = The company has given the information.
label-refused = Refused
label-refused-desc = The company refuses the request.
label-deleted = Deleted
label-deleted-desc = The company confirms the deletion.
label-unclear = Unclear
label-unclear-desc = Fits none of the above.

## Kinds of letter.
kind-access = Access request
kind-erasure = Erasure request
kind-reminder = Reminder
kind-id_reply = Reply to the ID request
kind-clarification_reply = Answer to the company's question

## Where a request stands.
due-on = Due { $date }
overdue-days = { $days ->
    [one] overdue by { $days } day
   *[other] overdue by { $days } days
}
days-left = { $days ->
    [one] { $days } day left
   *[other] { $days } days left
}
waiting-for-proof = Waiting for your proof of identity
closed = Closed
overdue-note = "Overdue" states what the calendar says, not that a company broke the law.

## Who decided a label.
decided-rules = Rules
decided-model = Local AI
decided-person = You
decided-nobody = Nobody
confirmed-by-you = confirmed by you
not-confirmed = not confirmed

## Settings.
setting-local-ai-on = Fixed rules and local AI
setting-local-ai-off = Fixed rules only, without AI
setting-mail-check-on-request = Only when I click "Check mail"
setting-mail-check-every-6-hours = When opening and every 6 hours

## Sending.
send-button = Send to { $company }
read-all-checkbox = I have read the whole request.
nothing-sent = Nothing has been sent.

## Dates. Months and weekdays by number (1 = January, 1 = Monday).
month-1 = January
month-2 = February
month-3 = March
month-4 = April
month-5 = May
month-6 = June
month-7 = July
month-8 = August
month-9 = September
month-10 = October
month-11 = November
month-12 = December
month-name-1 = January
month-name-2 = February
month-name-3 = March
month-name-4 = April
month-name-5 = May
month-name-6 = June
month-name-7 = July
month-name-8 = August
month-name-9 = September
month-name-10 = October
month-name-11 = November
month-name-12 = December
month-short-1 = Jan
month-short-2 = Feb
month-short-3 = Mar
month-short-4 = Apr
month-short-5 = May
month-short-6 = Jun
month-short-7 = Jul
month-short-8 = Aug
month-short-9 = Sep
month-short-10 = Oct
month-short-11 = Nov
month-short-12 = Dec
weekday-1 = Monday
weekday-2 = Tuesday
weekday-3 = Wednesday
weekday-4 = Thursday
weekday-5 = Friday
weekday-6 = Saturday
weekday-7 = Sunday
date-short = { $day } { $month }
date-medium = { $day } { $month } { $year }
date-long = { $weekday }, { $day } { $month } { $year }

## Navigation and the top bar.
nav-overview = Overview
nav-new = New request
nav-companies = Companies
nav-details = Your details
nav-settings = Settings
check-mail = Check mail
checked-at = Mail last checked at { $time }
checked-never = Mail not checked yet
check-mail-done = { $count ->
    [0] No new replies.
    [one] 1 new reply.
   *[other] { $count } new replies.
}

## Overview.
overview-title = { $count ->
    [0] Nothing needs you today
    [one] One thing needs you today
   *[other] { $count } things need you today
}
todo-reply = { $company } has replied.
todo-reply-suggest = { $company } has replied. The local AI suggests "{ $label }".
todo-reply-when = Reply of { $date }
todo-reply-action = Read the reply
todo-overdue = The deadline at { $company } passed on { $date }.
todo-overdue-when = Last reply: { $label }, { $date }
todo-overdue-when-none = No reply so far
todo-overdue-action = Draft a reminder
todo-answer-action = Draft your answer
todo-draft = Your request to { $company } has not been sent.
todo-draft-when = Draft of { $date }
todo-draft-action = Check and send
home-action-view = View
your-requests = Your requests
count-open-done = { $open } open · { $done } done
column-company = Company
column-status = Status
today-marker = today
sub-sent = { $kind }, sent { $date }
sub-draft = { $kind }, draft of { $date }
lane-not-sent = not sent yet
deadline-on = Deadline { $date }
status-reply-waits = Reply waits for you
status-not-sent = Not sent
status-answered-on = on { $date }, { $who }
legend-running = Deadline running
waiting-for-answer = Waiting for your answer
legend-overdue = Deadline passed
legend-reply-confirmed = Reply, confirmed by you
legend-reply-waiting = Reply, waits for you
no-requests = No requests yet. Draft one under "New request".

## Reply review.
reply-title = Reply from { $company }
reply-meta-from = From
reply-meta-on = On
reply-meta-subject = Subject
label-heading = Label
ai-suggests = The local AI suggests
suggestion-basis = Based on the marked sentence. Nothing changes until you confirm.
accept-suggestion = Yes, { $label }
classify-otherwise = Choose another label
confirm-label = Confirm: { $label }
set-label = Set this label
marked-note = The marked sentence is what the label rests on.
quote-outside = The quote is not in the text above; it is from the subject or a header: { $quote }
quote-removed-note = Your own request quoted below the reply is hidden.
hidden-text-note = This e-mail hides text that a mail program would not show. It was not read. It says:
no-suggestion-note = The fixed rules found no clear sentence. Please read the reply and choose.
labels-fixed-note = Only confirmed labels move a deadline or close a request. The labels are a fixed list; Setaright gives no advice on what to do next.
label-saved = Label saved.
back-to-overview = Overview

## Letter.
letter-not-sent = Not sent yet
letter-sent-on = Sent on { $date }
field-to = To
field-from = From
field-subject = Subject
field-address-from = Address from
field-text = Request text
letter-whole = The text above is the whole message. Only your name, your address, the company, dates and the details you ticked were filled in; Setaright does not write or change sentences.
letter-details-title = These details go into the request
letter-details-always = Your name and current address are always in it.
letter-details-minimal = Only as much as the company needs to find you. What you do not tick, it does not learn.
letter-details-none = No further details saved. Under “Your details” you can add old e-mail addresses and former addresses.
letter-details-sender = the address this request is sent from
letter-details-updated = The request has changed. Please read it again in full.
goes-via = It goes out from your mailbox { $account } ({ $host }).
goes-by-post = This company has no e-mail address in the directory, so the letter goes by post. Setaright saves it as a PDF: print it, sign it and post it.
pdf-button = Save as PDF to print
pdf-saved = Saved as { $file }. Print it, sign it and post it, then record the day you posted it.
posted-title = Posted?
posted-intro = The one-month period counts from the day you post the letter.
posted-label = Posted on
posted-button = Record as posted
posted-done = Recorded as posted on { $date }. The period counts from that day.
posted-date-bad = Please give the day you posted the letter: not in the future, and not before the letter was written.
by-post-short = by post (a letter to print)
by-post-note = No e-mail address in the directory: the letter goes by post. Setaright makes a PDF for you to print.
keep-draft = Keep as draft
must-tick = Tick the box first: nothing is sent unless you have read the whole request.
letter-changed = Not sent: the request changed after this screen was opened. Read it again.
letter-sent = Sent. The message is recorded with its request.

## Countries (ISO codes as the company directory uses them).
country-at = Austria
country-be = Belgium
country-bg = Bulgaria
country-cy = Cyprus
country-cz = Czechia
country-de = Germany
country-dk = Denmark
country-ee = Estonia
country-es = Spain
country-fi = Finland
country-fr = France
country-gr = Greece
country-hr = Croatia
country-hu = Hungary
country-ie = Ireland
country-it = Italy
country-lt = Lithuania
country-lu = Luxembourg
country-lv = Latvia
country-mt = Malta
country-nl = Netherlands
country-pl = Poland
country-pt = Portugal
country-ro = Romania
country-se = Sweden
country-si = Slovenia
country-sk = Slovakia
country-is = Iceland
country-li = Liechtenstein
country-no = Norway
country-ch = Switzerland
country-gb = United Kingdom

## Set-up.
setup-welcome = Welcome to Setaright
setup-intro = With it you ask companies which data they hold about you, and have it deleted. Everything stays on this computer.
setup-step-countries = Countries
setup-step-mailboxes = Mailboxes
setup-step-details = Your details
setup-step-ai = Local AI
setup-step-found = Find companies (optional)
language-menu = Language
language-machine-short = machine-translated
language-machine-note = This language was translated by machine and has not yet been checked by a native speaker.
countries-title = Where do you have accounts or contracts?
countries-intro = First the country you live in, then every country where you shop, have an account or used to live.
country-add = Add a country …
country-home = home
directory-title = Company directory
directory-none = Not downloaded yet. Datenanfragen.de publishes the addresses of about 3,000 companies for data protection requests, free to reuse (CC0), about 2 MB. Searching it later tells no server anything.
directory-have-undated = { $count } companies for your countries ({ $total } in all).
directory-download = Download the directory
directory-have = { $count } companies for your countries ({ $total } in all), as of { $date }.
directory-local-note = The directory stays on this computer. Searching it tells no server which companies you look at.
mailboxes-title = Your mailboxes
mailboxes-intro = Add every mailbox you have given to companies, old ones too. Replies arrive where you wrote from.
mailboxes-reads-only = Setaright reads only replies to your requests and changes nothing: nothing is deleted, moved or marked as read.
mailbox-add = Add a mailbox
mailbox-email = E-mail address
mailbox-password = Password or app password
mailbox-password-note = Stored in this computer's password store, never in a file.
mailbox-connect = Connect and check
mailbox-hand-only = No connection: I send requests from my own mail program
mailbox-checked = Connected. Reading and sending work; nothing was changed in the mailbox.
mailbox-remove = Remove
mailbox-none = No mailbox yet.
mailbox-not-email = “{ $email }” is not an e-mail address.
mailbox-email-first = First type the e-mail address of the mailbox above, then click again.
mailbox-exists = { $email } is there already.
mailbox-needs-name = First enter your name under “Your details”; it is the sender of every request.
how-password = password
how-browser = browser sign-in
how-hand-only = no connection: requests are handed to your mail program
details-title = What could companies know you by?
details-intro = Companies search their data with these details. An old e-mail address you have forgotten can be the key to a whole customer account. Stored only here; a letter carries only what you pick.
kind-name = Names
kind-email = E-mail addresses
kind-address = Postal addresses
kind-phone = Phone numbers
kind-birthdate = Date of birth
detail-add = Add
detail-note = Note (optional)
detail-remove = Remove
ai-title = How should replies be labelled?
ai-on-desc = The fixed rules recognise clear sentences. For the rest, a language model on this computer reads the reply and suggests a label, with the sentence it rests on. The model (3 to 5 GB) stays on this computer and runs only while it reads a reply; nothing leaves the computer.
ai-off-desc = Clear sentences are recognised; everything else comes to you to read and label. Nothing to download.
setup-back = Back
setup-next = Next
setup-finish = Finish set-up
setup-later = You can change everything later under Settings.

## New request.
new-title = New request
new-intro = Whom do you want to write to?
search-company = Search for a company or brand
search-none = No company found. Try another name, or also show companies from other countries.
search-hint = Searching only in the directory on this computer, for your countries.
want-title = What should they do?
want-access = Tell me what you have
want-access-desc = Which data do you hold about me, where from and what for? (Art. 15 GDPR)
want-erasure = Delete my data
want-erasure-desc = Right to erasure (Art. 17 GDPR)
draft-button = Write the request
no-email-in-record = This company has neither an e-mail nor a postal address in the directory; Setaright cannot write to it.
need-mailbox = Add a mailbox first (Settings), so the request has a sender.
send-from = Send from
send-from-note = The request goes out from this mailbox, and the answer comes back there. Best is the mailbox with the address the company knows you by.

## One request.
history-title = History
history-sent = { $kind } sent
history-reply = Reply: { $label }
history-due = Deadline
history-today = Today
how-computed = How it was worked out

## Companies.
companies-title = Companies
companies-count = { $count } companies in the directory on this computer.
update-check = Look for a new version
update-current = You have the current version. Nothing was downloaded.
update-new = New version of { $date }: { $added } new, { $changed } changed, { $removed } removed.
update-apply = Take the new version
update-applied = Directory updated. Your own corrections were kept.

## Finding companies in your mailboxes (optional).
found-title = Find companies in your mailboxes
found-intro = Setaright can look up which companies in the directory have written to you. Only the sender and date of each message in the inbox are read: no subject, no text, no attachments. Nothing is changed, and the result stays on this computer until you delete it.
found-scan = Read senders and dates
found-scan-again = Read again
found-scanning = Reading senders …
found-summary = On { $date }, the sender and date of { $messages ->
        [one] one message
       *[other] { $messages } messages
    } in { $mailboxes ->
        [one] one mailbox
       *[other] { $mailboxes } mailboxes
    } were read. { $companies ->
        [0] No company in the directory is among them.
        [one] Among them is one company in the directory.
       *[other] Among them are { $companies } companies in the directory.
    }
found-col-company = Company
found-col-wrote-to = Wrote to
found-col-last = Last mail
found-already = Request exists
found-no-email = No e-mail address on record
found-more = … show more
found-not-preticked = Nothing is ticked in advance: you decide which company gets a request.
found-nothing-sent-title = Nothing is sent here.
found-nothing-sent = Nothing is sent yet. You check each request before it goes out.
found-draft-button = Create drafts
found-none-ticked = Please tick at least one company.
found-not-in-result = “{ $slug }” is not in the result.
found-drafted = { $count ->
        [0] No draft created.
        [one] One draft created.
       *[other] { $count } drafts created.
    } Nothing was sent; the drafts are on the overview.
found-skipped-no-email = No e-mail or postal address in the directory, so no draft: { $names }
found-skipped-already = Already asked, so no draft: { $names }
found-clear = Delete result
found-cleared = Result deleted.
found-empty = No company from the directory found.
found-need-mailbox = This needs a mailbox with a connection. Setaright cannot read mailboxes without one.
found-need-directory = Load the company directory first (the “Countries” step, or under “Companies”).

## Settings.
settings-title = Settings
settings-language = Language
settings-countries = Countries
settings-ai = Labelling replies
settings-mail-check = New mail
settings-updates = Updates
update-this-version = This is Setaright { $version }.
update-check-now = Check now
setting-update-check-on-request = Only when I click "Check now"
setting-update-check-weekly = Once a week, when the app opens
update-privacy = Setaright asks GitHub only for the number of the newest version. Nothing about you or your requests is sent, and nothing is downloaded or installed by itself.
update-newest = You have the newest version ({ $version }).
update-available = Version { $version } is out (you have { $current }). Download it from GitHub and install it in place of this one; your requests and settings stay on this computer.
update-open-page = Open the download page
update-failed = GitHub could not be reached. Check the internet connection and try again.
settings-saved = Saved.

## How a deadline was worked out, by rule.
rule-one_month_from_receipt = One month from the day the request arrived (Art. 12(3) GDPR).
rule-moved_to_next_working_day = The last day fell on a weekend or holiday, so it moves to the next working day.
rule-unconfirmed_replies_ignored = Replies you have not confirmed are not counted.
rule-acknowledgement_does_not_move_the_date = A confirmation of receipt does not move the date.
rule-closed_by_reply = A reply you confirmed closes the request.
rule-overdue = The last day has passed without a reply that closes the request.
rule-extension_notice_within_first_month_three_months_total = The company claimed more time within the first month: three months in total.
rule-extension_notice_after_first_month_not_applied = The company claimed more time after the first month had ended; that is not applied.
rule-extension_reasons_not_checked = Whether the reasons for more time hold up is not checked.
rule-id_requested_period_not_running = The company asked for proof of identity; no date is counted until you supply it.
rule-id_requested_new_month_from_proof = A full new month counts from the day you supplied proof of identity.
rule-id_request_effect_on_period_is_unsettled = How a request for ID affects the period is not settled in law; Setaright takes the cautious reading.
rule-clarification_waiting_for_your_answer = The company is waiting for your answer. The deadline shown assumes the clock keeps running; whether a question back pauses it is not settled.
rule-clarification_date_shown_both_ways = Whether a question back paused the clock is not settled in law, so both dates are shown: the first if the clock kept running, the second if it paused until you answered. The request counts as overdue only after the later one.
history-due-paused = Deadline if the clock paused
rule-clarification_requested_effect_on_period_not_modelled = A question back may affect the period; Setaright does not count that.

## Texts the engine reports as fixed kinds (A0c)

note-webform = The record says the company takes requests through its web form.
note-webform-at = The record says the company takes requests through its web form: { $url }
note-other-medium = The record says the company wants requests by { $medium }, not by e-mail.
medium-letter = letter
medium-fax = fax
note-id-document = The record says this company asks for an ID document with every request.
note-wants = The record lists what the company needs to identify you: { $list }.
note-optional = { $item } (optional)
note-special-text = The record names a special request text of the Datenanfragen.de project ({ $names }). Setaright does not have that text; the letter is the general one that cites the GDPR.
note-comment = Comment in the record: { $comment }
note-scraped = Record quality: collected by a machine, not checked by a person.
note-imported = Record quality: taken from another data set.
note-from-list = From the list: { $source }. Not checked by Setaright.

address-from-directory = company directory, record “{ $slug }”
address-from-directory-source = company directory, record “{ $slug }” ({ $source })
address-from-typed = typed in by you
address-from-request = the address the request was sent to
address-from-reply = sender of reply no. { $number }

text-built-in = Built-in text, { $kind }, { $language }
text-own = Your own text, { $kind }, { $language }
text-edited = { $name }, changed by you
letter-language-de = German
letter-language-en = English
letter-language-cs = Czech
letter-language-el = Greek
letter-language-es = Spanish
letter-language-fr = French
letter-language-hr = Croatian
letter-language-it = Italian
letter-language-nl = Dutch
letter-language-pt = Portuguese
letter-language-ro = Romanian
letter-language-sv = Swedish

mail-problem-unreachable = The server could not be reached. Are the server name and port right, and is the computer online?
mail-problem-tls = The encrypted connection could not be set up.
mail-problem-login = The provider refused the login: wrong password, IMAP switched off, or an app password needed.
mail-problem-sending = Reading works, but the server for sending refused the login.
mail-problem-no-password = There is no password for this mailbox in the password store. Remove the mailbox and add it again.
mail-problem-no-store = No password store is available on this computer (on Linux, for example GNOME Keyring or KWallet). Without one Setaright can neither keep nor read a password or sign-in key.
mail-problem-other = Checking the mailbox failed.
mail-problem-detail = Technical detail: { $detail }
provider-unknown = Setaright does not know this provider's server names. Enter them under “IMAP / SMTP”.

provider-hint-gmx = First switch on POP3/IMAP access in the GMX settings. GMX switches it off again after long non-use.
provider-hint-webde = First switch on POP3/IMAP access in the WEB.DE settings. WEB.DE switches it off again after long non-use.
provider-hint-gmail = IMAP is always on. Signing in with a password needs 2-Step Verification and an app password; Google says app passwords are not recommended.
provider-hint-icloud = Create an app-specific password for your Apple Account and use it here.
provider-hint-t-online = Mail programs need the separate “Passwort für E-Mail-Programme”, set in the Telekom customer centre.
provider-hint-mailbox = User name is the main address. With two-factor login an application password is needed.
provider-hint-posteo = User name is the full Posteo address. Create an app password and use it for both servers.
provider-hint-microsoft = Microsoft no longer accepts passwords from mail programs (since 16 September 2024). Use “Sign in in the browser”: you sign in on Microsoft's own page. First, in Outlook.com, switch on Settings, Mail, Forwarding and IMAP, “Let devices and apps use IMAP”.
provider-hint-yahoo = Create an app password in your Yahoo or AOL account security settings and use it here.
provider-hint-orange = Reportedly: switch on POP/IMAP access in the account security settings (may need the home Livebox network) and create the password for third-party mail programs.
provider-hint-libero = With two-step login, Libero needs an app-specific password (“Password Sicura specifica per app”). Reportedly IMAP can be limited on free accounts.
provider-hint-wp = Reportedly: switch on IMAP under Opcje > IMAP/POP; with two-step login use the password for mail programs.
provider-hint-onet = Reportedly: switch on IMAP in Ustawienia > Konto; with two-step login use an app password.
provider-hint-interia = Reportedly: set “korzystam z programu pocztowego” to TAK. Two-step login reportedly blocks mail programs completely.
provider-hint-seznam = With two-step login Seznam needs a separate access password for mail programs. Browser sign-in exists at Seznam but is not in Setaright yet.
provider-hint-tuta = Tuta lets no mail program into the mailbox. Choose “No connection”: Setaright prepares each letter and you send it from Tuta.
provider-hint-proton = Proton lets mail programs in only through Proton Bridge on paid plans. Without it, choose “No connection”.

## What the engine refuses, in your words (A0c).
problem-other = That did not work.
problem-detail-not-yours = This detail is not one of yours, or it is in every request anyway.
problem-already-sent = This request was sent already and cannot be changed.
problem-saved-for-mail-program = This request was saved for your mail program and cannot be changed any more. Make a new draft.
problem-details-requests-only = Details can be picked for access and erasure requests only.
problem-draft-edited = This letter no longer matches its text: it was edited, or the text or your details changed since. Make a new draft to pick details.
problem-answer-gap = The letter still has its marked gap. Write your answer there first; then it can be sent.
problem-no-details-place = Your own letter text has no place for further details. Put { "{{details}}" } on a line of its own where they belong.
problem-letter-needs-name = The request needs your name. Add it under “Your details”.
problem-letter-needs-address = The request needs your postal address. Add it under “Your details”.
problem-letter-needs-company = The request needs the company's name.
problem-empty = Please type something in first.
problem-detail-kind = Setaright does not know this kind of detail.
problem-not-email = “{ $value }” is not an e-mail address.
problem-detail-exists = “{ $value }” is there already.
problem-directory-empty = The company directory is empty. Load it under “Companies”.
problem-record-no-email = The directory has neither an e-mail nor a postal address for { $company }; Setaright cannot write to it. Nothing was drafted.
problem-publisher-http = Datenanfragen.de answered with the error HTTP { $code }. Nothing was changed.
problem-directory-shrank = The new version has only { $new } companies against { $now } now. That looks broken, so nothing was changed.
problem-directory-unreadable = The published directory could not be read. Nothing was changed.
problem-not-overdue = This request is not overdue yet. A reminder is offered once the deadline has passed.
problem-no-connection = The mailbox { $account } has no connection; Setaright cannot send from it. Send the letter from your own mail program.
directory-problem = The directory could not be loaded. Is the computer online?

## Local AI in the app (A6).
ai-read = { $count ->
        [one] The local AI read one reply the fixed rules left open.
       *[other] The local AI read { $count } replies the fixed rules left open.
    } Its suggestions count only once you accept them.
ai-no-model = Local AI is on, but no model is set up (Settings). What the fixed rules left open waits for you without a suggestion.
ai-not-started = The local AI could not be started. What the fixed rules left open waits for you without a suggestion.
ai-model-ready = Model: { $file } ({ $size } GB), on this computer. It is started only when a reply needs it, and stopped afterwards.
ai-model-missing = No model set up yet. Download one with a click, or enter the path to a model file (.gguf).
ai-no-runner = The llama.cpp program (“llama-server”) was not found on this computer.
ai-engine-packed = AI engine: llama.cpp { $version }, built into the app.
ai-engine-other = AI engine: llama.cpp { $version }, from { $path }.
ai-model-no-file = There is no file at { $path }.
ai-model-path = Model file (.gguf)
ai-model-save = Save

## Record notes next to a letter (A9).
letter-record-notes = What the company directory says
letter-record-notes-hint = For your information only: Setaright changes nothing in the request because of it.

## Server settings from Thunderbird's database (M6).
mailbox-checked-ispdb = Connected. Reading and sending work; nothing in the mailbox was changed. The server settings come from Thunderbird's database ({ $provider }); signing in just now confirmed them.
mailbox-ispdb-unchecked = The server settings come from Thunderbird's database ({ $provider }) and were not checked by Setaright. You can enter others under “IMAP / SMTP”.

## Browser sign-in in the app (M1).
signin-button = Sign in in the browser
signin-microsoft = Sign in with Outlook.com / Hotmail
signin-google = Sign in with Gmail
signin-no-address = The provider did not say which address you signed in with. Nothing was stored. Type the address above and sign in again.
signin-other-address = You signed in as { $signed }, but typed { $typed } above. Nothing was stored. Empty the field or type the address you signed in with.
signin-waiting = Waiting for the sign-in in the browser …
signin-note = For Outlook.com, Hotmail, Live and Gmail: you sign in on the provider's own page. Setaright never sees your password; the password store holds only a sign-in key, which you can withdraw at the provider at any time.
signin-not-offered = Setaright has no browser sign-in for { $email }. Use a password or an app password.
signin-not-registered = Sign-in with { $provider } comes once Setaright is registered there as an app. Until then choose “No connection” and send letters from your own mail program.
signin-failed = The browser sign-in did not work. Nothing was stored.
signin-no-refresh = The provider gave no lasting sign-in key. Nothing was stored.
mailbox-signed-in = Signed in ({ $provider }). Reading and sending work; nothing in the mailbox was changed. Setaright never saw your password.
problem-signin-timeout = The browser sign-in was not finished within 5 minutes. Nothing was stored.
problem-signin-mismatch = The answer from the browser did not belong to this sign-in. Nothing was stored.
problem-signin-refused = The provider refused the sign-in ({ $code }). Nothing was stored.

## Downloading the model, only on a click (A6).
ai-download = Download model: { $name } ({ $size } GB)
ai-download-licence = Gemma 4 by Google DeepMind, Apache License 2.0. It is downloaded only when you click, straight from Hugging Face, and checked before use. Hugging Face sees only this computer's address.
ai-download-progress = { $done } of { $total } GB downloaded
ai-download-cancel = Stop
ai-download-cancelled = Stopped. The next click continues where it stopped.
ai-download-done = Model downloaded and checked. Local AI is ready.
ai-download-failed = The model could not be downloaded.
ai-download-running = A model is being downloaded already.
ai-model-delete = Delete the model file ({ $size } GB)
ai-model-deleted = Model file deleted.

## Changing a letter yourself.
letter-edit = Change the text
letter-edit-save = Save changes
letter-edit-cancel = Cancel
letter-edit-note = You change only this one request; the built-in text stays as it is. Afterwards you read the whole request again before it can be sent.
letter-edit-subject = Subject
letter-edited = Request changed. Please read it all again.
problem-subject-empty = The request needs a subject.
problem-body-empty = The request needs a text below the subject.
problem-placeholder = The request still contains placeholders with {"{{"}. Write the details out.
problem-too-long = The request is too long.

## Your own letter texts.
settings-letter-texts = Request texts
own-texts-intro = You can replace each built-in letter text with your own. It is used for all new letters of that kind; letters already drafted stay as they are. Setaright fills in the placeholders when it drafts a letter.
own-text-tag = own text
built-in-text-tag = built in
own-text-edit = Edit
own-text-placeholders = Placeholders this letter can fill:
own-text-save = Save as my own text
own-text-reset-button = Use the built-in text again
own-text-saved = Own text saved. New letters of this kind use it.
own-text-reset = The built-in text is used again.
own-text-note-name = Note: the text does not use {"{{name}}"}, so it does not say who you are.
own-text-note-details = Note: the text does not use {"{{details}}"}; details you pick for a letter (an old e-mail address, say) cannot go in.
own-text-note-request-date = Note: the reminder does not use {"{{request_date}}"}, so it does not say which request it means.
problem-unclosed = The text has a {"{{"} without a closing {"}}"}.
problem-unknown-placeholder = { $name } is not a placeholder this letter can fill.
check-mail-running = The mailboxes are being read right now. Try again in a moment.

## Encryption and recovery key.
recovery-title = Your recovery key
recovery-intro = Your data in Setaright is encrypted. The key is kept in this computer's password store, so you never type a password to open the app. Write these 24 words on paper and keep them safe: they open your data again if the password store is lost or you move to another computer.
recovery-warning = Without the password store and without these words your data cannot be read any more. Nobody can restore it then, not even us. The originals of your letters and replies stay in your mailbox.
recovery-confirm-check = I have written down the 24 words.
recovery-continue = Continue
restore-title = Unlock your data
restore-intro = Your data is encrypted, but its key is not in this computer's password store, for example after moving to another computer. Enter your 24 words, separated by spaces.
restore-button = Unlock
restore-done = Unlocked. The key is in this computer's password store again.
problem-recovery-invalid = These are not 24 valid recovery words. Please check each word.
problem-recovery-wrong = These words do not open this data. Do they belong to another set-up?

## Deleting stored replies.
reply-delete = Delete this reply
reply-delete-confirm = Delete it? Setaright forgets this reply and its label. The original stays in your mailbox.
reply-delete-yes = Yes, delete
reply-delete-no = Cancel
reply-deleted = Reply deleted. The original is still in your mailbox.
settings-stored-replies = Stored replies
replies-delete-all = Delete all stored replies
replies-delete-all-confirm = Delete them all? Setaright forgets every reply and its label; your requests, letters and deadlines stay. The originals stay in your mailboxes.
replies-deleted-all = { $count ->
        [0] No replies were stored.
        [one] One reply deleted.
       *[other] { $count } replies deleted.
    } The originals are still in your mailboxes.
replies-keep-note = Setaright deletes nothing by itself. Replies stay stored until you delete them.
search-all-countries = Also show companies from other countries

## Two more fixed labels (L3, 12 Nov 2026).
label-undeliverable = Not delivered
label-undeliverable-desc = A mail server reports that the request could not be delivered. The company may never have received it.
label-portal_requested = Points to a form or portal
label-portal_requested-desc = The company asks for the request to be made through a web form, a portal or another channel.
rule-undeliverable_period_not_running = The request was not delivered: no deadline runs until you send it again.
rule-portal_requested_does_not_move_the_date = Pointing to a form or portal does not change the deadline.
status-undeliverable = Not delivered
extra-title = More company lists
extra-intro = Lists of data protection contacts for other countries, from public sources. A list is downloaded only when you click, straight from where it is published, and kept on this computer. Setaright has not checked its entries; where the main directory has the company, its entry is used.
extra-cnil-name = France: organisations with a data protection officer (CNIL)
extra-cnil-about = About 34 MB. Only addresses of a function, such as dpo@, are kept; addresses that may name a person and phone numbers are left out.
extra-mddr-name = Netherlands: My Data Done Right
extra-mddr-about = About 2 MB, fetched in small parts. Partly out of date.
extra-load = Download
extra-reload = Download again
extra-remove = Remove
extra-loading = Downloading … this can take a minute.
extra-have = Organisations: { $count }. Source: { $source }
extra-loaded = Done. Organisations taken over: { $count }.
extra-removed = The list was removed from this computer.
notices-title = Open-source notices
notices-intro = Setaright is built with open-source software and uses open data. Here are their names and licences.
notices-show = Show
rule-three_months_dsg_ekd = Three months from the day the request arrived (§ 16 Abs. 3 DSG-EKD, the church's data protection law).
rule-extension_not_applied_dsg_ekd = More time under the church law is not calculated: the date stays as it is.
extra-maybe-newer = data.gouv.fr updates this list every month; a newer version may be out. Download it again to get it.
about-title = About Setaright
about-free = Setaright is free and open source. If it helps you, you can support its work.
about-support = Support the project

## Redesigned screens.
nav-home = Home
ask-company = + Ask a company
ask-by-name = Ask a company by name
ask-title = Ask a company
ask-intro = Search by name, or
back-home = ← Home
choose-address = Choose an address
connect-title = Which companies have your data?
connect-intro = Connect the mailbox you use for shopping and accounts. Setaright lists the companies that write to you. You choose who gets a request.
connect-privacy = Only the sender and date of each message are read, never the text. Everything stays on this computer. With Outlook.com and Gmail you sign in on their own page; Setaright never sees your password.
connect-skip = Skip: I'll pick companies by name
country-home-question = Where do you live?
country-others = Other countries where you shop or have accounts
find-in-mailbox = pick from the companies in your mailbox
found-heading = { $count ->
    [one] 1 company writes to you
   *[other] { $count } companies write to you
}
found-scanning-note = Senders and dates only. This takes about a minute.
found-show-all = Show { $count } more
found-tick = Tick the ones you want to ask. Nothing is sent yet.
found-wrote = { $count ->
    [one] last wrote { $date } · 1 message
   *[other] last wrote { $date } · { $count } messages
}
goes-to = Goes to { $address }
helper-title = Reply helper
helper-use = Use the reply helper
helper-settings-intro = The reply helper reads company answers on this computer and suggests what they mean. You always confirm. No e-mail leaves this computer.
helper-offer-title = Your first answer has arrived
helper-offer-text = A reply helper can read company answers and tell you what they mean. It runs on this computer, so no e-mail leaves it. One download of about 3 GB.
helper-by-hand = I'll sort by hand
helper-download = Download the reply helper
helper-downloading = Downloading the reply helper …
home-empty-title = No requests yet
home-empty-intro = Find the companies that write to you, or ask one by name.
home-tab-all = All
home-tab-needs = Needs you
home-tab-wait = Waiting
home-tab-done = Done
later = Later
letter-included = What's included
looks-like = This looks like
something-else = No, it's something else
what-does-it-say = What does this answer say?
mailbox-other = Another mailbox (GMX, web.de, Posteo …)
no-email-has-post = There is no e-mail address on record. Type one, or send a letter by post.
no-reply-warning = This looks like a no-reply address. Nobody may read what you send there.
prepare-requests = { $count ->
    [one] Prepare 1 request
   *[other] Prepare { $count } requests
}
privacy-policy-tip = Tip: the company's privacy policy usually names the right address.
request-kept = Kept as a draft. You find it on Home.
request-n-of = Request { $n } of { $total }
request-skip = Skip
search-label = Company name
sender-choice = { $count ->
    [one] { $address } · 1 message
   *[other] { $address } · { $count } messages
}
senders-found = Found in your mailbox. Pick one to use it:
settings-more = More
setup-step-of = Step { $step } of { $steps }
typed-example = e.g. privacy@company.example
typed-label = Send the request to this e-mail address
welcome-title = Take back your data
welcome-intro = Setaright asks companies what they know about you, or tells them to delete it, and keeps track of their answers. It runs only on this computer.
who-title = Who is asking?
who-intro = Companies need your name and address to find you in their records. You type this once; it stays on this computer.
who-name = Full name
who-street = Street and number
who-postcode = Postcode
who-town = Town
who-needed = Please fill in name, street and town.
who-continue = Show the requests
who-optional = Optional: help companies find you
who-optional-note = These go into each new request, so a company can find older records too. You can untick them for any request.
who-former = A former address
who-former-example = e.g. Altstraße 5, 54321 Altstadt
who-former-note = former address
who-other = Another e-mail address you used
who-other-example = e.g. erika1987@hotmail.de
write-by-post = Send a letter by post instead
write-to-address = Write a request to this address
who-now = Your name and current address
who-save = Save and check the requests
who-missing = Please fill this in.
who-email-bad = This is not an e-mail address.
who-remove = Remove
who-other-addresses = Addresses you lived at before
who-add-address = Add a former address
who-other-emails = Other e-mail addresses you used
who-add-email = Add an e-mail address
home-find-button = Find companies in my mailbox
draft-delete = Delete this request
draft-delete-confirm = Click again to delete
draft-delete-note = It was never sent, so the company learns nothing.
draft-deleted = Request deleted.
draft-delete-sent = A request that was sent stays on record and cannot be deleted.
address-from-directory-short = From the { $source } directory
request-next-running = The company has until { $date } to answer. When the reply arrives, Setaright shows it here.
request-next-reply = A reply has arrived. Read it and confirm what it says.
request-next-overdue = The deadline has passed without a full answer. A reminder is the usual next step.
request-next-waiting = The company needs something from you before it answers. Read its last reply.
request-next-question = The company asked you a question. Draft your answer, write it into the marked gap, check it and send it. Until you answer, Setaright cannot tell whether the company's clock is running.
request-next-closed = This request is closed. There is nothing more to do.
reply-to-request = See the request
provider-guide-title = Before you connect { $provider }
provider-guide-empty = Type your e-mail address above, and Setaright shows what to switch on at your provider first.
provider-steps-gmx =
    Sign in at gmx.net on a computer. Click the circle with your initials, then “E-Mail-Einstellungen”.
    Under “E-Mail empfangen”, open “POP3/IMAP” and switch on “POP3- und IMAP-Zugriff erlauben”.
    With two-factor login: under “Account verwalten”, “Login & Sicherheit”, “App-Passwörter”, create an app password and type it below instead of your GMX password.
    GMX switches this access off again after a long time without use. If Setaright later cannot connect, switch it on again.
provider-steps-webde =
    Sign in at web.de on a computer. Click the circle with your initials, then “E-Mail-Einstellungen”.
    Under “E-Mail empfangen”, open “POP3/IMAP” and switch on “POP3- und IMAP-Zugriff erlauben”.
    With two-factor login: under “Account verwalten”, “Login & Sicherheit”, “App-Passwörter”, create an app password and type it below instead of your WEB.DE password.
    WEB.DE switches this access off again after a long time without use. If Setaright later cannot connect, switch it on again.
provider-steps-gmail =
    Easiest: use the Gmail button above. Then you need no password here.
    For a password instead: switch on 2-Step Verification in your Google Account.
    Create an app password at myaccount.google.com/apppasswords and type it below.
provider-steps-icloud =
    Sign in at account.apple.com. Two-factor login must be on.
    Under “Sign-In and Security”, choose “App-Specific Passwords” and create one.
    Type that password below, not your Apple Account password.
provider-steps-mailbox =
    In mailbox.org, click the gear, then “Alle Einstellungen”, “Sicherheit”, “E-Mail-App-Passwörter”.
    Create a password for IMAP and SMTP and type it below. With two-factor login you need it; without, your normal password works too.
provider-steps-t-online =
    Sign in to the Telekom Kundencenter. Open “Profil verwalten”, “Login-Daten”, “Weitere Passwörter”.
    Set the “Passwort für E-Mail-Programme” there. It should not be the same as your Telekom login password. Type it below.
    From abroad, Telekom lets you send and receive mail only in its own Mail app or the E-Mail Center, so Setaright may not connect while you travel.
provider-steps-posteo =
    In Posteo's webmail, open the settings, then “My account”, “Password and security”.
    Under “App passwords”, create one and confirm with your Posteo password. Copy it right away: Posteo shows it only once.
    Type it below. If “additional email account protection” is on, you need it; otherwise your normal Posteo password works too.
provider-steps-yahoo =
    Open your Yahoo account security page: login.yahoo.com/account/security.
    Under “External connections”, choose “Create app password”, give it a name and generate it.
    Type that password below.

suggest-button = Suggest answers
suggest-intro = The helper on this computer can suggest answers to the company's question. You pick one and can still change it. Nothing is sent.
suggest-working = The helper is reading the question. This can take a minute.
suggest-pick = Use this answer
suggest-not-possible = Answers can only be suggested for an unsent answer to a company's question.
suggest-no-helper = The reply helper is not switched on. Switch it on in the settings to get suggested answers, or write the answer yourself.
suggest-failed = The helper could not suggest an answer this time. Please write it yourself.
