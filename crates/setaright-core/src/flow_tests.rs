// SPDX-License-Identifier: GPL-3.0-or-later
//! The whole path on synthetic mail and throwaway servers on this machine:
//! account, draft, confirmation, sending over SMTP with TLS, the request in
//! the status report, a reply arriving, incremental read-only fetching over
//! IMAP with TLS, and the label next to the request.

use crate::hub;
use crate::imap_reader::{self, Cursor, ImapTarget};
use crate::letters::{self, SendOutcome};
use crate::providers::SmtpSecurity;
use crate::secret::{MemorySecrets, Secret, SecretStore};
use crate::store::{Account, NewAccount, NewRequest, Store};
use crate::templates::{Language, LetterKind, Templates};
use setaright_reply::deadline::{DeadlineState, HolidayCalendar};
use setaright_reply::labels::Status;
use std::path::Path;

use crate::test_support::*;

fn seeded_store() -> Store {
    let store = Store::in_memory();
    let path = Path::new(env!("CARGO_MANIFEST_DIR")).join("../../testset/mailbox/requests.json");
    let requests: Vec<NewRequest> = serde_json::from_str(&std::fs::read_to_string(path).unwrap()).unwrap();
    for request in &requests {
        store.add_request(request).unwrap();
    }
    store
}

/// Every mailbox command the reader may ever send.
fn assert_read_only(commands: &[String]) {
    for line in commands {
        let allowed = line.starts_with("IMAP LOGIN ")
            || line.starts_with("IMAP EXAMINE ")
            || line.starts_with("IMAP UID SEARCH ")
            || line.starts_with("IMAP UID FETCH ")
            || line == "IMAP LOGOUT";
        assert!(allowed, "unexpected command: {line}");
        if line.starts_with("IMAP UID FETCH ") {
            assert!(line.contains("BODY.PEEK["), "fetch without PEEK: {line}");
        }
        assert!(!line.contains(DUMMY), "password in the command log");
    }
}

#[test]
fn tls_is_checked_and_the_test_authority_is_what_makes_it_pass() {
    let bench = Bench::new("tls", 1);
    bench.copy_test_mailbox();
    let secret = Secret::new(DUMMY.into());

    // With the local test authority: works.
    let mail = imap_reader::read_new(&bench.target(), &secret, None, None, |_| true).unwrap();
    assert_eq!(mail.messages.len(), 9);

    // Without it the server's certificate is unknown and nothing is sent,
    // not even the login.
    let mut untrusted = bench.target();
    untrusted.local_test_ca = None;
    let before = bench.imap_commands().len();
    let error = imap_reader::read_new(&untrusted, &secret, None, None, |_| true).unwrap_err();
    assert!(error.contains("TLS"), "{error}");
    assert_eq!(bench.imap_commands().len(), before, "a command was sent over an unverified connection");
    assert_eq!(bench.imap_commands().iter().filter(|c| c.starts_with("IMAP LOGIN")).count(), 1);

    // A wrong password is refused by the server.
    let error = imap_reader::read_new(&bench.target(), &Secret::new("wrong".into()), None, None, |_| true).unwrap_err();
    assert!(error.contains("login refused"), "{error}");
}

#[test]
fn reading_is_incremental_and_read_only() {
    let bench = Bench::new("incremental", 7);
    bench.copy_test_mailbox();
    let secret = Secret::new(DUMMY.into());
    let wanted = |_: &setaright_reply::Email| true;

    // First read: everything, and the cursor lands on the highest UID.
    let first = imap_reader::read_new(&bench.target(), &secret, None, None, wanted).unwrap();
    assert_eq!(first.headers_seen, 9);
    assert_eq!(first.messages.len(), 9);
    let cursor = first.cursor.unwrap();
    assert_eq!(cursor, Cursor { uid_validity: 7, last_uid: 109 });

    // Second read with that cursor: nothing new, and no search or fetch.
    let before = bench.imap_commands().len();
    let second = imap_reader::read_new(&bench.target(), &secret, Some(cursor), None, wanted).unwrap();
    assert_eq!((second.headers_seen, second.messages.len()), (0, 0));
    assert_eq!(second.cursor, Some(cursor));
    let commands = bench.imap_commands()[before..].to_vec();
    assert!(!commands.iter().any(|c| c.contains("SEARCH") || c.contains("FETCH")), "{commands:?}");

    // A new message arrives: only that one is looked at.
    bench.drop_mail(
        "m10.eml",
        "From: a@b.example\nTo: me@example.org\nSubject: new one\nDate: Thu, 12 Nov 2026 10:00:00 +0100\nMessage-ID: <new-1@b.example>\n\nHello\n",
    );
    let before = bench.imap_commands().len();
    let third = imap_reader::read_new(&bench.target(), &secret, Some(cursor), None, wanted).unwrap();
    assert_eq!(third.headers_seen, 1);
    assert_eq!(third.messages.len(), 1);
    assert!(String::from_utf8_lossy(&third.messages[0]).contains("new-1@b.example"));
    assert_eq!(third.cursor.unwrap().last_uid, 110);
    let commands = bench.imap_commands()[before..].to_vec();
    assert!(commands.iter().any(|c| c == "IMAP UID SEARCH UID 110:*"), "{commands:?}");
    assert!(commands.iter().any(|c| c.starts_with("IMAP UID FETCH 110 ")), "{commands:?}");

    // Headers decide what is fetched whole: here nothing is wanted.
    let before = bench.imap_commands().len();
    let none = imap_reader::read_new(&bench.target(), &secret, None, None, |_| false).unwrap();
    assert_eq!((none.headers_seen, none.messages.len()), (10, 0));
    let commands = bench.imap_commands()[before..].to_vec();
    assert!(commands.iter().any(|c| c.contains("BODY.PEEK[HEADER]")));
    assert!(!commands.iter().any(|c| c.contains("BODY.PEEK[]")), "{commands:?}");

    // The date limit is passed on, and the cursor still moves past old mail.
    let since = imap_reader::read_new(&bench.target(), &secret, None, Some(d(2026, 11, 6)), wanted).unwrap();
    assert_eq!(since.headers_seen, 4, "m07 and m09 on 6 November, m04 on 10 November, m10 on 12 November");
    assert_eq!(since.cursor.unwrap().last_uid, 110);
    assert!(bench.imap_commands().iter().any(|c| c == "IMAP UID SEARCH UID 1:* SINCE 6-Nov-2026"));

    assert_read_only(&bench.imap_commands());
}

#[test]
fn a_changed_uidvalidity_starts_over() {
    let bench = Bench::new("uidvalidity", 42);
    bench.copy_test_mailbox();
    let secret = Secret::new(DUMMY.into());
    let stale = Cursor { uid_validity: 41, last_uid: 109 };
    let mail = imap_reader::read_new(&bench.target(), &secret, Some(stale), None, |_| true).unwrap();
    assert!(mail.restarted);
    assert_eq!(mail.headers_seen, 9);
    assert_eq!(mail.cursor, Some(Cursor { uid_validity: 42, last_uid: 109 }));
}

#[test]
fn the_synthetic_mailbox_gives_the_expected_status_over_imap() {
    let bench = Bench::new("status", 1);
    bench.copy_test_mailbox();
    let store = seeded_store();
    let secrets = MemorySecrets::default();
    let account = bench.account(&store, &secrets);
    let today = d(2026, 11, 13);

    let report = hub::fetch_account(&store, &secrets, &account, "INBOX", Some(&bench.ca), None, today).unwrap();
    // Nine messages since the earliest request; the two newsletters are
    // ruled out by their headers and never fetched whole.
    assert_eq!(report.headers_seen, Some(9));
    assert_eq!(report.stored.len(), 7);
    assert!(report.unmatched.is_empty());
    let fetched_whole: Vec<String> = bench.imap_commands().into_iter().filter(|c| c.contains("BODY.PEEK[]")).collect();
    assert_eq!(fetched_whole.len(), 1);
    assert!(fetched_whole[0].contains("101,102,103,104,105,106,109"), "{fetched_whole:?}");

    let rows = hub::status_rows(&store, today, HolidayCalendar::DeNationwide).unwrap();
    let labels: Vec<Option<Status>> = rows.iter().map(|r| r.label).collect();
    assert_eq!(
        labels,
        vec![
            Some(Status::Acknowledged),
            Some(Status::IdRequested),
            Some(Status::ExtensionClaimed),
            Some(Status::Deleted),
            Some(Status::Undeliverable),
            Some(Status::Unclear)
        ]
    );
    assert_eq!(rows[4].flags, vec!["delivery_report"]);

    // Fetching again looks at nothing and stores nothing twice.
    let again = hub::fetch_account(&store, &secrets, &account, "INBOX", Some(&bench.ca), None, today).unwrap();
    assert_eq!(again.headers_seen, Some(0));
    assert_eq!(again.stored.len(), 0);
    assert_read_only(&bench.imap_commands());
}

#[test]
fn draft_confirm_send_reply_fetch_status() {
    let bench = Bench::new("flow", 1);
    let store = Store::in_memory();
    let secrets = MemorySecrets::default();
    let account = bench.account(&store, &secrets);
    let sent_day = d(2026, 10, 1);

    // Draft an access request from the fixed template.
    let draft_id = letters::draft_request(
        &store,
        &Templates::built_in(),
        &account,
        LetterKind::Access,
        Language::German,
        "Nordlicht Versand GmbH",
        "datenschutz@nordlicht-versand.example",
        letters::TYPED_BY_YOU,
        sent_day,
    )
    .unwrap();
    assert!(store.requests().unwrap().is_empty(), "a draft is not a request yet");

    // Not confirmed: the whole message was shown, nothing went out.
    let mut shown = String::new();
    let outcome = letters::send_draft(&store, &secrets, draft_id, sent_day, Some(&bench.ca), |message, phrase| {
        shown = format!("{message}\n{phrase}");
        "yes".to_string()
    })
    .unwrap();
    assert_eq!(outcome, SendOutcome::NotConfirmed);
    assert!(shown.contains("To:      datenschutz@nordlicht-versand.example"));
    assert!(shown.contains("Subject: Auskunft nach Art. 15 DSGVO"));
    assert!(shown.contains("hiermit bitte ich um Auskunft nach Art. 15"));
    assert!(shown.contains("Musterweg 1"));
    assert!(shown.ends_with(&format!("send {draft_id}")));
    assert!(bench.sent_files().is_empty());
    assert!(!bench.servers.commands().iter().any(|c| c.starts_with("SMTP ")));

    // Confirmed with the phrase for this draft: it goes out, once.
    let outcome = letters::send_draft(&store, &secrets, draft_id, sent_day, Some(&bench.ca), |_, phrase| phrase.to_string()).unwrap();
    let SendOutcome::Sent { message_id, request_id } = outcome else { panic!("not sent") };
    let sent = bench.sent_files();
    assert_eq!(sent.len(), 1);
    assert!(sent[0].contains(&format!("Message-ID: <{message_id}>")));
    assert!(sent[0].contains("To: datenschutz@nordlicht-versand.example"));
    let from_line = sent[0].lines().find(|l| l.starts_with("From:")).unwrap();
    assert!(from_line.contains("Erika Mustermann") && from_line.contains("<erika.mustermann@example.org>"), "{from_line}");
    let smtp: Vec<String> = bench.servers.commands().into_iter().filter(|c| c.starts_with("SMTP ")).collect();
    assert!(smtp.iter().any(|c| c.starts_with("SMTP AUTH ")), "{smtp:?}");
    assert!(smtp.iter().any(|c| c.contains("RCPT TO:<datenschutz@nordlicht-versand.example>")), "{smtp:?}");
    assert!(!smtp.iter().any(|c| c.contains(DUMMY)));
    assert!(letters::send_draft(&store, &secrets, draft_id, sent_day, Some(&bench.ca), |_, p| p.to_string()).is_err());
    assert_eq!(bench.sent_files().len(), 1, "a sent draft cannot be sent again");

    // The request exists now, with what was recorded at sending time.
    let requests = store.requests().unwrap();
    assert_eq!(requests.len(), 1);
    assert_eq!(requests[0].id, request_id);
    assert_eq!(requests[0].message_id, message_id);
    assert_eq!(requests[0].sent_on, sent_day);
    assert_eq!(requests[0].address, "datenschutz@nordlicht-versand.example");
    let rows = hub::status_rows(&store, d(2026, 10, 5), HolidayCalendar::DeNationwide).unwrap();
    assert_eq!(rows[0].due_date, Some(d(2026, 11, 2)));
    assert_eq!(rows[0].sent.len(), 1);
    assert_eq!(rows[0].sent[0].message_id, message_id);
    let table = hub::status_table(&rows, d(2026, 10, 5));
    assert!(table.contains(&format!("<{message_id}>")));
    assert!(table.contains("datenschutz@nordlicht-versand.example"));
    assert!(table.contains("no reply yet"));

    // No reminder while the request is not overdue.
    assert!(
        letters::draft_reminder(
            &store,
            &Templates::built_in(),
            request_id,
            Language::German,
            d(2026, 10, 5),
            HolidayCalendar::DeNationwide
        )
        .is_err()
    );

    // A synthetic reply arrives, answering our message id from another address.
    bench.drop_mail(
        "r1.eml",
        &format!(
            "From: Tickets <tickets@helpdesk.nordlicht-versand.example>\nTo: erika.mustermann@example.org\nSubject: [Vorgang 4711] Ihre Anfrage\nDate: Mon, 05 Oct 2026 10:00:00 +0200\nMessage-ID: <t-4711@nordlicht-versand.example>\nIn-Reply-To: <{message_id}>\nContent-Type: text/plain; charset=utf-8\n\nSehr geehrte Frau Mustermann,\n\nbevor wir Ihre Anfrage bearbeiten, bitten wir Sie um eine Kopie Ihres Personalausweises.\n\nMit freundlichen Grüßen\n"
        ),
    );
    bench.drop_mail(
        "r0-unrelated.eml",
        "From: news@other.example\nTo: erika.mustermann@example.org\nSubject: Angebote\nDate: Mon, 05 Oct 2026 09:00:00 +0200\nMessage-ID: <n-1@other.example>\n\nKaufen Sie jetzt\n",
    );
    let report = hub::fetch_account(&store, &secrets, &account, "INBOX", Some(&bench.ca), None, d(2026, 10, 6)).unwrap();
    assert_eq!(report.headers_seen, Some(2));
    assert_eq!(report.stored.len(), 1);
    assert_eq!(report.stored[0].2, Status::IdRequested);
    assert_eq!(report.stored[0].3, "in_reply_to");

    let rows = hub::status_rows(&store, d(2026, 10, 6), HolidayCalendar::DeNationwide).unwrap();
    assert_eq!(rows[0].label, Some(Status::IdRequested));
    assert_eq!(rows[0].confirmed, Some(false));

    // The ID reply needs the person's confirmation of that label first.
    assert!(letters::draft_id_reply(&store, &Templates::built_in(), request_id, Language::German, d(2026, 10, 6)).is_err());
    let reply_id = store.replies(None).unwrap()[0].id;
    store.confirm(reply_id, None).unwrap();
    let id_draft = letters::draft_id_reply(&store, &Templates::built_in(), request_id, Language::German, d(2026, 10, 6)).unwrap();
    let draft = store.draft(id_draft).unwrap();
    assert_eq!(draft.to_address, "tickets@helpdesk.nordlicht-versand.example");
    assert_eq!(draft.in_reply_to.as_deref(), Some("t-4711@nordlicht-versand.example"));
    assert!(draft.body.contains("Art. 12 Abs. 6"));
    // The wrong draft number in the phrase does not send it.
    let outcome =
        letters::send_draft(&store, &secrets, id_draft, d(2026, 10, 6), Some(&bench.ca), |_, _| format!("send {draft_id}")).unwrap();
    assert_eq!(outcome, SendOutcome::NotConfirmed);
    let outcome = letters::send_draft(&store, &secrets, id_draft, d(2026, 10, 6), Some(&bench.ca), |_, p| p.to_string()).unwrap();
    let SendOutcome::Sent { message_id: id_reply_id, .. } = outcome else { panic!("not sent") };
    let sent = bench.sent_files();
    assert_eq!(sent.len(), 2);
    assert!(sent[1].contains("In-Reply-To: <t-4711@nordlicht-versand.example>"));
    assert!(sent[1].contains(&format!("<{message_id}>")), "References carries the thread");

    // A reply to the follow-up is matched to the same request.
    bench.drop_mail(
        "r2.eml",
        &format!(
            "From: Datenschutz <datenschutz@nordlicht-versand.example>\nTo: erika.mustermann@example.org\nSubject: Re: Ihre Bitte\nDate: Wed, 07 Oct 2026 10:00:00 +0200\nMessage-ID: <t-4712@nordlicht-versand.example>\nIn-Reply-To: <{id_reply_id}>\n\nWir bestätigen den Eingang Ihres Schreibens.\n"
        ),
    );
    let report = hub::fetch_account(&store, &secrets, &account, "INBOX", Some(&bench.ca), None, d(2026, 10, 8)).unwrap();
    assert_eq!(report.headers_seen, Some(1), "only the new message is looked at");
    assert_eq!(report.stored.len(), 1);
    assert_eq!(report.stored[0].3, "in_reply_to");
    assert_eq!(store.replies(Some(request_id)).unwrap().len(), 2);

    // With the ID request confirmed and no proof supplied, nothing is overdue,
    // so no reminder is offered even months later.
    let rows = hub::status_rows(&store, d(2027, 3, 1), HolidayCalendar::DeNationwide).unwrap();
    assert_eq!(rows[0].state, DeadlineState::WaitingForPerson);
    assert!(
        letters::draft_reminder(&store, &Templates::built_in(), request_id, Language::German, d(2027, 3, 1), HolidayCalendar::DeNationwide)
            .is_err()
    );

    // Once the proof is supplied and a month has passed, a reminder can be
    // drafted, with the dates the deadline function computed.
    store.set_id_proof(request_id, d(2026, 10, 12)).unwrap();
    let rows = hub::status_rows(&store, d(2026, 11, 20), HolidayCalendar::DeNationwide).unwrap();
    assert!(rows[0].overdue);
    assert!(hub::status_table(&rows, d(2026, 11, 20)).contains(&format!("setaright draft reminder --request {request_id}")));
    let reminder = letters::draft_reminder(
        &store,
        &Templates::built_in(),
        request_id,
        Language::English,
        d(2026, 11, 20),
        HolidayCalendar::DeNationwide,
    )
    .unwrap();
    let draft = store.draft(reminder).unwrap();
    assert_eq!(draft.subject, "Reminder: my request of 1 October 2026");
    assert!(draft.body.contains("ended on 12 November 2026"));
    assert_eq!(draft.to_address, "datenschutz@nordlicht-versand.example");
    assert_eq!(bench.sent_files().len(), 2, "drafting a reminder sends nothing");
    // The request itself went out in German: that is the language the app picks.
    assert_eq!(letters::request_language(&store, request_id).unwrap(), Some(Language::German));
    // A French reminder: Datenanfragen.de's wording, the request's article, French dates.
    let french = letters::draft_reminder(
        &store,
        &Templates::built_in(),
        request_id,
        Language::French,
        d(2026, 11, 20),
        HolidayCalendar::DeNationwide,
    )
    .unwrap();
    let draft = store.draft(french).unwrap();
    assert_eq!(draft.subject, "Rappel : ma demande du 1er octobre 2026");
    assert!(draft.body.contains("conformément à l'Article 15 du RGPD"), "{}", draft.body);
    assert!(draft.body.starts_with("À : "));

    assert_read_only(&bench.imap_commands());
}

#[test]
fn starttls_is_used_and_required_on_the_other_smtp_port() {
    let bench = Bench::new("starttls", 1);
    let store = Store::in_memory();
    let secrets = MemorySecrets::default();
    store
        .add_account(&NewAccount {
            label: "starttls".into(),
            from_name: "Erika Mustermann".into(),
            postal_address: "Musterweg 1".into(),
            from_address: "erika.mustermann@example.org".into(),
            username: "tester".into(),
            imap_host: "127.0.0.1".into(),
            imap_port: bench.servers.imap_port,
            smtp_host: "127.0.0.1".into(),
            smtp_port: bench.servers.smtp_starttls_port,
            smtp_security: SmtpSecurity::StartTls,
            remote_allowed: false,
            oauth: None,
        })
        .unwrap();
    let account = store.account("starttls").unwrap();
    secrets.set(&account.secret_key(), &Secret::new(DUMMY.into())).unwrap();
    let draft = letters::draft_request(
        &store,
        &Templates::built_in(),
        &account,
        LetterKind::Erasure,
        Language::English,
        "Shop Ltd",
        "privacy@shop.example",
        letters::TYPED_BY_YOU,
        d(2026, 10, 1),
    )
    .unwrap();

    // Without the test authority the upgrade fails and nothing is sent.
    let error = letters::send_draft(&store, &secrets, draft, d(2026, 10, 1), None, |_, p| p.to_string()).unwrap_err();
    assert!(error.contains("did not accept"), "{error}");
    assert!(bench.sent_files().is_empty());
    assert!(!bench.servers.commands().iter().any(|c| c.contains("AUTH") || c.contains("MAIL FROM")));

    let outcome = letters::send_draft(&store, &secrets, draft, d(2026, 10, 1), Some(&bench.ca), |_, p| p.to_string()).unwrap();
    assert!(matches!(outcome, SendOutcome::Sent { .. }));
    let sent = bench.sent_files();
    assert_eq!(sent.len(), 1);
    assert!(sent[0].contains("Subject: Request for erasure under Article 17 GDPR"));
    // The login came only after the upgrade to TLS.
    let commands = bench.servers.commands();
    let starttls = commands.iter().position(|c| c == "SMTP (plain) STARTTLS").expect("STARTTLS sent");
    let auth = commands.iter().rposition(|c| c.starts_with("SMTP AUTH")).expect("login sent");
    assert!(starttls < auth, "{commands:?}");
    assert!(!commands.iter().any(|c| c.starts_with("SMTP (plain) AUTH") || c.starts_with("SMTP (plain) MAIL")));
}

#[test]
fn a_letter_from_your_own_text_is_sent_as_you_wrote_it_and_says_so() {
    let bench = Bench::new("owntext", 1);
    let store = Store::in_memory();
    let secrets = MemorySecrets::default();
    let account = bench.account(&store, &secrets);
    let templates = Templates::with_folder(&bench.dir.join("templates"));
    let path = templates.start_own(LetterKind::Access, Language::English).unwrap();
    std::fs::write(
        &path,
        "# notes are not sent\nSubject: A question about my data\n\nHello {{company}},\n\nwhat do you store about me?\n\n{{name}}\n",
    )
    .unwrap();

    let own = letters::draft_request(
        &store,
        &templates,
        &account,
        LetterKind::Access,
        Language::English,
        "Shop Ltd",
        "privacy@shop.example",
        letters::TYPED_BY_YOU,
        d(2026, 10, 1),
    )
    .unwrap();
    // The German letter still uses the built-in text.
    let built_in = letters::draft_request(
        &store,
        &templates,
        &account,
        LetterKind::Access,
        Language::German,
        "Shop Ltd",
        "privacy@shop.example",
        letters::TYPED_BY_YOU,
        d(2026, 10, 1),
    )
    .unwrap();
    assert_eq!(store.draft(own).unwrap().template, "your own text for access.en");
    assert_eq!(store.draft(built_in).unwrap().template, "built-in access.de v1");

    let mut shown = String::new();
    let outcome = letters::send_draft(&store, &secrets, own, d(2026, 10, 1), Some(&bench.ca), |message, phrase| {
        shown = message.to_string();
        phrase.to_string()
    })
    .unwrap();
    assert!(matches!(outcome, SendOutcome::Sent { .. }));
    assert!(shown.starts_with("Letter text: your own text for access.en\n"), "{shown}");
    assert!(shown.contains("what do you store about me?"));
    let sent = bench.sent_files();
    assert_eq!(sent.len(), 1);
    assert!(sent[0].contains("Subject: A question about my data"));
    assert!(sent[0].contains("Hello Shop Ltd,"));
    assert!(sent[0].contains("what do you store about me?"));
    assert!(!sent[0].contains("notes are not sent"));
    assert!(!sent[0].contains("Article 15"), "nothing of the built-in text is added");

    // Changing the text later does not change a draft that already exists.
    std::fs::write(&path, "Subject: Changed\n\nChanged {{name}}").unwrap();
    assert!(store.draft(built_in).unwrap().body.contains("Art. 15"));
    let later = letters::draft_request(
        &store,
        &templates,
        &account,
        LetterKind::Access,
        Language::English,
        "Shop Ltd",
        "privacy@shop.example",
        letters::TYPED_BY_YOU,
        d(2026, 10, 2),
    )
    .unwrap();
    assert_eq!(store.draft(later).unwrap().subject, "Changed");

    // A broken text stops the draft with a reason; nothing is stored.
    std::fs::write(&path, "Subject: Hi\n\nHello {{customer_number}}").unwrap();
    let before = store.drafts().unwrap().len();
    let error = letters::draft_request(
        &store,
        &templates,
        &account,
        LetterKind::Access,
        Language::English,
        "Shop Ltd",
        "privacy@shop.example",
        letters::TYPED_BY_YOU,
        d(2026, 10, 3),
    )
    .unwrap_err();
    assert!(error.contains("{{customer_number}}"), "{error}");
    assert_eq!(store.drafts().unwrap().len(), before);
}

#[test]
fn one_draft_can_be_reworded_before_sending_and_only_that_draft() {
    let bench = Bench::new("editdraft", 1);
    let store = Store::in_memory();
    let secrets = MemorySecrets::default();
    let account = bench.account(&store, &secrets);
    let templates = Templates::built_in();
    let edits = bench.dir.join("drafts");
    let first = letters::draft_request(
        &store,
        &templates,
        &account,
        LetterKind::Access,
        Language::English,
        "Shop Ltd",
        "privacy@shop.example",
        letters::TYPED_BY_YOU,
        d(2026, 10, 1),
    )
    .unwrap();
    let second = letters::draft_request(
        &store,
        &templates,
        &account,
        LetterKind::Access,
        Language::English,
        "Other Ltd",
        "privacy@other.example",
        letters::TYPED_BY_YOU,
        d(2026, 10, 1),
    )
    .unwrap();
    let original = store.draft(first).unwrap();

    // Saving without an edit in progress is refused.
    assert!(letters::save_edited_draft(&store, first, &edits).unwrap_err().contains("draft edit"));

    // The file holds the draft as it is; saving it unchanged changes nothing.
    let path = letters::start_editing_draft(&store, first, &edits).unwrap();
    let text = std::fs::read_to_string(&path).unwrap();
    assert!(text.contains("Subject: Subject access request under Article 15 GDPR"));
    assert!(text.contains("To: Shop Ltd"));
    assert!(!letters::save_edited_draft(&store, first, &edits).unwrap());
    assert_eq!(store.draft(first).unwrap(), original);
    assert!(!path.exists(), "the edit file is removed after saving");

    // A broken edit is refused and leaves the draft as it was.
    let path = letters::start_editing_draft(&store, first, &edits).unwrap();
    for broken in ["Hello, no subject line", "Subject: Hi\n\n", "Subject: Hi\n\nHello {{name}}"] {
        std::fs::write(&path, broken).unwrap();
        let error = letters::save_edited_draft(&store, first, &edits).unwrap_err();
        assert!(error.contains("The draft is unchanged."), "{error}");
        assert_eq!(store.draft(first).unwrap(), original);
    }
    // Starting again does not throw away what is in the file.
    std::fs::write(&path, "# my note\nSubject: My data, please\n\nHello Shop Ltd,\n\nplease send me what you hold about me, including my order history.\n\nErika Mustermann\n").unwrap();
    assert_eq!(letters::start_editing_draft(&store, first, &edits).unwrap(), path);
    assert!(std::fs::read_to_string(&path).unwrap().contains("order history"));

    assert!(letters::save_edited_draft(&store, first, &edits).unwrap());
    let edited = store.draft(first).unwrap();
    assert_eq!(edited.subject, "My data, please");
    assert!(edited.body.starts_with("Hello Shop Ltd,") && edited.body.contains("order history"));
    assert_eq!(edited.template, "built-in access.en v1, edited by you");
    assert_eq!(edited.to_address, original.to_address, "the recipient is not part of the edit");
    // The other draft is untouched.
    assert!(store.draft(second).unwrap().body.contains("Article 15"));
    assert_eq!(store.draft(second).unwrap().template, "built-in access.en v1");

    // The preview and the send screen show the new wording and say it was edited.
    let preview = letters::preview(&store, first).unwrap();
    assert!(preview.starts_with("Letter text: built-in access.en v1, edited by you\n"));
    assert!(preview.contains("order history"));
    assert!(bench.sent_files().is_empty(), "showing a draft sends nothing");
    let outcome = letters::send_draft(&store, &secrets, first, d(2026, 10, 1), Some(&bench.ca), |message, phrase| {
        assert!(message.contains("edited by you") && message.contains("order history"));
        phrase.to_string()
    })
    .unwrap();
    assert!(matches!(outcome, SendOutcome::Sent { .. }));
    let sent = bench.sent_files();
    assert!(sent[0].contains("Subject: My data, please"));
    assert!(sent[0].contains("order history") && !sent[0].contains("my note") && !sent[0].contains("Article 15"));

    // A sent letter can no longer be changed.
    assert!(letters::start_editing_draft(&store, first, &edits).unwrap_err().contains("cannot be changed"));
    assert!(store.update_draft_text(first, "x", "y", "z").is_err());
}

#[test]
fn a_remote_host_is_refused_everywhere_unless_the_account_allows_it() {
    let store = Store::in_memory();
    let secrets = MemorySecrets::default();
    store
        .add_account(&NewAccount {
            label: "remote".into(),
            from_name: "Erika Mustermann".into(),
            postal_address: "Musterweg 1".into(),
            from_address: "erika@example.org".into(),
            username: "erika@example.org".into(),
            imap_host: "imap.example.com".into(),
            imap_port: 993,
            smtp_host: "smtp.example.com".into(),
            smtp_port: 465,
            smtp_security: SmtpSecurity::Tls,
            remote_allowed: false,
            oauth: None,
        })
        .unwrap();
    let account = store.account("remote").unwrap();
    secrets.set(&account.secret_key(), &Secret::new("x".into())).unwrap();
    store
        .add_request(&NewRequest {
            company: "C".into(),
            address: "privacy@c.example".into(),
            kind: crate::store::Kind::Access,
            sent_on: d(2026, 10, 1),
            message_id: "<r@example.org>".into(),
            subject: "Subject access request".into(),
            account_id: Some(account.id),
            address_source: String::new(),
        })
        .unwrap();

    let error = hub::fetch_account(&store, &secrets, &account, "INBOX", None, None, d(2026, 10, 2)).unwrap_err();
    assert!(error.contains("--allow-remote-host"), "{error}");

    let draft = letters::draft_request(
        &store,
        &Templates::built_in(),
        &account,
        LetterKind::Access,
        Language::English,
        "C",
        "privacy@c.example",
        letters::TYPED_BY_YOU,
        d(2026, 10, 2),
    )
    .unwrap();
    let mut shown = false;
    let error = letters::send_draft(&store, &secrets, draft, d(2026, 10, 2), None, |_, p| {
        shown = true;
        p.to_string()
    })
    .unwrap_err();
    assert!(error.contains("--allow-remote-host"), "{error}");
    assert!(!shown, "refused before anything is shown or asked");
}

fn rcpt(dir: &Path, slug: Option<&str>, company: Option<&str>, to: Option<&str>, lang: Option<&str>) -> Result<letters::Recipient, String> {
    letters::recipient(
        &dir.join("companies"),
        &letters::RecipientChoice { slug, company, to, language: lang.map(|l| Language::parse(l).unwrap()), fallback: Language::German },
    )
}

#[test]
fn a_letter_to_a_company_from_the_directory_uses_the_record_and_says_where_the_address_came_from() {
    let bench = Bench::new("directory", 1);
    let records = Path::new(env!("CARGO_MANIFEST_DIR")).join("../../testset/companies");

    // An empty directory is said plainly; nothing is guessed.
    let error = rcpt(&bench.dir, Some("telvia"), None, None, None).err().unwrap();
    assert!(error.contains("company directory is empty"), "{error}");

    let report = crate::companies::import(&records, &bench.dir.join("companies"), "made-up test records").unwrap();
    assert_eq!(report.imported, 6);
    assert!(report.skipped.is_empty(), "{:?}", report.skipped);

    // Name, address and language come from the record.
    let german = rcpt(&bench.dir, Some("telvia"), None, None, None).unwrap();
    assert_eq!(german.company, "Telvia Mobilfunk GmbH");
    assert_eq!(german.address, "datenschutz@telvia.example");
    assert_eq!(german.language, Language::German);
    assert_eq!(german.address_source, "company directory, record `telvia` (made-up test records)");
    assert!(german.notes.iter().any(|n| n.contains("ID document")), "{:?}", german.notes);
    let english = rcpt(&bench.dir, Some("harbourline-books"), None, None, None).unwrap();
    assert_eq!(english.language, Language::English);
    assert!(!english.notes.iter().any(|n| n.contains("--lang")), "{:?}", english.notes);
    // A record without a language gives a letter in the fallback language (here German) and says so.
    std::fs::write(
        bench.dir.join("companies").join("no-language.json"),
        r#"{"slug":"no-language","name":"No Language Ltd","email":"privacy@no-language.example"}"#,
    )
    .unwrap();
    let unstated = rcpt(&bench.dir, Some("no-language"), None, None, None).unwrap();
    assert_eq!(unstated.language, Language::German);
    assert!(
        unstated.notes.iter().any(|n| n.contains("names no language") && n.contains("`de`") && n.contains("--lang")),
        "{:?}",
        unstated.notes
    );
    // The fallback is the screens' language where letters exist in it, else English.
    for (screens, expected) in [("fr", Language::French), ("nl", Language::Dutch), ("pl", Language::English), ("de", Language::German)] {
        let fallback = letters::letter_language_for(screens);
        assert_eq!(fallback, expected, "{screens}");
        let to = letters::recipient(
            &bench.dir.join("companies"),
            &letters::RecipientChoice { slug: Some("no-language"), company: None, to: None, language: None, fallback },
        )
        .unwrap();
        assert_eq!(to.language, expected);
    }
    assert!(rcpt(&bench.dir, Some("no-language"), None, None, Some("en")).unwrap().notes.is_empty());
    // No e-mail address: a letter on paper to the postal address; neither: refused.
    std::fs::write(
        bench.dir.join("companies").join("paper-only.json"),
        r#"{"slug":"paper-only","name":"Paper Only GmbH","address":"Postfach 1\n12345 Musterstadt","request-language":"de"}"#,
    )
    .unwrap();
    std::fs::write(bench.dir.join("companies").join("nowhere.json"), r#"{"slug":"nowhere","name":"Nowhere AG","email":"  "}"#).unwrap();
    let paper = rcpt(&bench.dir, Some("paper-only"), None, None, None).unwrap();
    assert!(paper.by_post && paper.address == "Postfach 1\n12345 Musterstadt", "{}", paper.address);
    let Err(error) = rcpt(&bench.dir, Some("nowhere"), None, None, None) else { panic!("drafted for a record without any address") };
    assert!(error.contains("has no e-mail address and no postal address"), "{error}");
    assert_eq!(crate::problems::engine_problem(&error), Some(crate::problems::EngineProblem::RecordNoEmail("Nowhere AG".into())));
    // The person's own choice of language wins over the record.
    let chosen = rcpt(&bench.dir, Some("harbourline-books"), None, None, Some("de")).unwrap();
    assert_eq!(chosen.language, Language::German);

    // No e-mail address in the record: a letter on paper, with what the record offers.
    let sprocket = rcpt(&bench.dir, Some("sprocket-games"), None, None, None).unwrap();
    assert!(sprocket.by_post && sprocket.address.starts_with("Privacy Office"));
    assert!(sprocket.notes.iter().any(|n| n.contains("web form")), "{:?}", sprocket.notes);
    let error = rcpt(&bench.dir, Some("no-such-company"), None, None, None).err().unwrap();
    assert!(error.contains("no company `no-such-company`"), "{error}");

    // Typed in by hand is still possible and is recorded as such.
    let typed = rcpt(&bench.dir, None, Some("Shop Ltd"), Some("privacy@shop.example"), None).unwrap();
    assert_eq!(typed.address_source, letters::TYPED_BY_YOU);
    assert!(rcpt(&bench.dir, None, None, None, None).is_err());

    // The source is on the screen before sending and stays with the request.
    let store = Store::in_memory();
    let secrets = MemorySecrets::default();
    let account = bench.account(&store, &secrets);
    let draft = letters::draft_request(
        &store,
        &Templates::built_in(),
        &account,
        LetterKind::Access,
        german.language,
        &german.company,
        &german.address,
        &german.address_source,
        d(2026, 10, 1),
    )
    .unwrap();
    let preview = letters::preview(&store, draft).unwrap();
    assert!(preview.contains("Address from: company directory, record `telvia` (made-up test records)"), "{preview}");
    assert!(preview.contains("datenschutz@telvia.example"));
    let mut shown = String::new();
    let outcome = letters::send_draft(&store, &secrets, draft, d(2026, 10, 1), Some(&bench.ca), |text, phrase| {
        shown = text.to_string();
        phrase.to_string()
    })
    .unwrap();
    assert!(matches!(outcome, SendOutcome::Sent { .. }));
    assert!(shown.contains("Address from: company directory, record `telvia`"), "{shown}");
    let sent = bench.sent_files();
    assert_eq!(sent.len(), 1);
    assert!(sent[0].contains("To: datenschutz@telvia.example") || sent[0].contains("<datenschutz@telvia.example>"), "{}", sent[0]);
    // The note about the source is for the person; it is not in the letter.
    assert!(!sent[0].contains("company directory"));
    let requests = store.requests().unwrap();
    assert_eq!(requests.len(), 1);
    assert_eq!(requests[0].company, "Telvia Mobilfunk GmbH");
    assert_eq!(requests[0].address_source, "company directory, record `telvia` (made-up test records)");
}

// ----- browser sign-in (oauth.rs) -----

/// Plays the browser: opens the sign-in address, follows the provider's
/// redirect back to the listener on this machine. `tamper` may change the
/// address the provider sends the browser back to.
fn play_browser(address: &str, tamper: impl FnOnce(String) -> String) -> Result<(), String> {
    use std::io::{Read, Write};
    let get = |url: &str| -> Result<String, String> {
        let parsed = url::Url::parse(url).map_err(|e| e.to_string())?;
        let target = match parsed.query() {
            Some(q) => format!("{}?{q}", parsed.path()),
            None => parsed.path().to_string(),
        };
        let host = parsed.host_str().unwrap().to_string();
        let host = if host == "localhost" { "127.0.0.1".to_string() } else { host };
        let mut tcp = std::net::TcpStream::connect((host.as_str(), parsed.port().unwrap())).map_err(|e| e.to_string())?;
        write!(tcp, "GET {target} HTTP/1.1\r\nHost: {}\r\nConnection: close\r\n\r\n", parsed.host_str().unwrap())
            .map_err(|e| e.to_string())?;
        let mut text = String::new();
        tcp.read_to_string(&mut text).map_err(|e| e.to_string())?;
        Ok(text)
    };
    let answer = get(address)?;
    let location = answer.lines().find_map(|l| l.strip_prefix("Location: ")).ok_or_else(|| format!("no redirect: {answer}"))?.to_string();
    get(&tamper(location)).map(|_| ())
}

fn fake_endpoints(fake: &crate::test_servers::FakeOAuth) -> crate::oauth::Endpoints {
    crate::oauth::Endpoints {
        authorize_url: fake.authorize_url(),
        token_url: fake.token_url(),
        scopes: "imap smtp offline_access".into(),
        ..Default::default()
    }
}

fn oauth_account(store: &Store, bench: &Bench, token_url: String) -> Account {
    store
        .add_account(&NewAccount {
            label: "oauth".into(),
            from_name: "Erika Mustermann".into(),
            postal_address: "Musterweg 1".into(),
            from_address: "erika.mustermann@example.org".into(),
            username: "tester".into(),
            imap_host: "127.0.0.1".into(),
            imap_port: bench.servers.imap_port,
            smtp_host: "127.0.0.1".into(),
            smtp_port: bench.servers.smtp_port,
            smtp_security: SmtpSecurity::Tls,
            remote_allowed: false,
            oauth: Some(crate::oauth::OAuthLink {
                provider: "custom".into(),
                client_id: CLIENT_ID.into(),
                token_url,
                scopes: "imap smtp offline_access".into(),
            }),
        })
        .unwrap();
    store.account("oauth").unwrap()
}

#[test]
fn browser_sign_in_then_reading_and_sending_without_a_password() {
    let bench = Bench::new("oauth", 1);
    let fake = crate::test_servers::FakeOAuth::start(CLIENT_ID, ACCESS_TOKEN).unwrap();
    let endpoints = fake_endpoints(&fake);

    // Sign-in: the browser goes to the provider and comes back with a code.
    let mut shown = String::new();
    let tokens = crate::oauth::sign_in(
        &endpoints,
        CLIENT_ID,
        "erika.mustermann@example.org",
        false,
        None,
        std::time::Duration::from_secs(20),
        |address| {
            shown = address.to_string();
            let address = address.to_string();
            std::thread::spawn(move || play_browser(&address, |l| l));
            Ok(())
        },
    )
    .unwrap();
    assert!(shown.starts_with(&fake.authorize_url()));
    for part in [
        "code_challenge=",
        "code_challenge_method=S256",
        "state=",
        "redirect_uri=http%3A%2F%2Flocalhost%3A",
        "login_hint=erika.mustermann%40example.org",
    ] {
        assert!(shown.contains(part), "{part} missing in {shown}");
    }
    assert!(!shown.contains("code_verifier"), "the verifier never goes to the browser");
    assert_eq!(tokens.access.expose(), ACCESS_TOKEN);
    let refresh = tokens.refresh.expect("refresh token");
    assert_eq!(fake.log()[1], "token grant_type=authorization_code");

    // The refresh token is what the keychain holds; reading and sending
    // each fetch a fresh access token and sign in with XOAUTH2.
    let store = seeded_store();
    let secrets = MemorySecrets::default();
    let account = oauth_account(&store, &bench, fake.token_url());
    secrets.set(&account.secret_key(), &refresh).unwrap();
    bench.copy_test_mailbox();
    let report = hub::fetch_account(&store, &secrets, &account, "INBOX", Some(&bench.ca), None, d(2026, 11, 13)).unwrap();
    assert_eq!(report.stored.len(), 7);
    let commands = bench.imap_commands();
    assert!(commands.contains(&"IMAP AUTHENTICATE XOAUTH2 ***".to_string()), "{commands:?}");
    assert!(!commands.iter().any(|c| c.starts_with("IMAP LOGIN")));
    assert_read_only(&commands.into_iter().filter(|c| !c.starts_with("IMAP AUTHENTICATE")).collect::<Vec<_>>());
    // The provider rotated the refresh token; the new one replaced the old.
    let rotated = secrets.get(&account.secret_key()).unwrap();
    assert_ne!(rotated.expose(), refresh.expose());

    let draft = letters::draft_request(
        &store,
        &Templates::built_in(),
        &account,
        LetterKind::Access,
        Language::English,
        "Shop Ltd",
        "privacy@shop.example",
        letters::TYPED_BY_YOU,
        d(2026, 11, 13),
    )
    .unwrap();
    let outcome = letters::send_draft(&store, &secrets, draft, d(2026, 11, 13), Some(&bench.ca), |_, p| p.to_string()).unwrap();
    assert!(matches!(outcome, SendOutcome::Sent { .. }));
    assert_eq!(bench.sent_files().len(), 1);
    let smtp = bench.servers.commands();
    assert!(smtp.contains(&"SMTP AUTH XOAUTH2 ***".to_string()), "{smtp:?}");
    assert!(!smtp.iter().any(|c| c.starts_with("SMTP AUTH PLAIN") || c.starts_with("SMTP AUTH LOGIN")));

    // The old refresh token no longer works: a revoked or stale sign-in is
    // reported, with what to do, and nothing is read.
    secrets.set(&account.secret_key(), &refresh).unwrap();
    let error = hub::fetch_account(&store, &secrets, &account, "INBOX", Some(&bench.ca), None, d(2026, 11, 14)).unwrap_err();
    assert!(error.contains("invalid_grant") && error.contains("add it again"), "{error}");
}

#[test]
fn a_google_style_sign_in_asks_for_offline_access_and_sends_its_client_secret() {
    let fake = crate::test_servers::FakeOAuth::start(CLIENT_ID, ACCESS_TOKEN).unwrap();
    let endpoints = crate::oauth::Endpoints {
        prompt: "consent select_account".into(),
        extra: vec![("access_type".into(), "offline".into())],
        client_secret: Some("not-confidential-test-secret".into()),
        ..fake_endpoints(&fake)
    };
    let mut shown = String::new();
    let tokens =
        crate::oauth::sign_in(&endpoints, CLIENT_ID, "erika@gmail.example", false, None, std::time::Duration::from_secs(20), |address| {
            shown = address.to_string();
            let address = address.to_string();
            std::thread::spawn(move || play_browser(&address, |l| l));
            Ok(())
        })
        .unwrap();
    assert!(shown.contains("access_type=offline") && shown.contains("prompt=consent+select_account"), "{shown}");
    assert!(!shown.contains("client_secret"), "the secret never goes to the browser");
    assert!(fake.log().contains(&"token client_secret=not-confidential-test-secret".to_string()), "{:?}", fake.log());
    // A refresh sends it too.
    crate::oauth::refresh(&endpoints, CLIENT_ID, &tokens.refresh.unwrap(), false, None).unwrap();
    assert_eq!(fake.log().iter().filter(|l| l.starts_with("token client_secret=")).count(), 2);
    // The Google preset asks for exactly this.
    let google = crate::oauth::preset("google").unwrap();
    assert_eq!((google.scopes, google.prompt), ("https://mail.google.com/", "consent select_account"));
    assert!(google.extra.contains(&("access_type", "offline")));
}

#[test]
fn a_sign_in_that_is_refused_tampered_with_or_remote_stores_nothing() {
    let fake = crate::test_servers::FakeOAuth::start(CLIENT_ID, ACCESS_TOKEN).unwrap();
    let endpoints = fake_endpoints(&fake);
    let quick = std::time::Duration::from_secs(10);
    let run = |client_id: &str, tamper: fn(String) -> String| {
        crate::oauth::sign_in(&endpoints, client_id, "e@example.org", false, None, quick, move |address| {
            let address = address.to_string();
            std::thread::spawn(move || play_browser(&address, tamper));
            Ok(())
        })
    };
    // The answer comes back with another state: refused.
    let error = run(CLIENT_ID, |l| l.replace("state=", "state=x")).err().unwrap();
    assert!(error.contains("did not belong to this sign-in"), "{error}");
    // The person said no at the provider.
    let error = run(CLIENT_ID, |l| {
        let state = url::Url::parse(&l).unwrap().query_pairs().find(|(k, _)| k == "state").unwrap().1.to_string();
        format!("{}?error=access_denied&error_description=The+user+declined&state={state}", l.split('?').next().unwrap())
    })
    .err()
    .unwrap();
    assert!(error.contains("access_denied"), "{error}");
    // A code from somewhere else is refused by the token address.
    let error = run(CLIENT_ID, |l| l.replace("code=code-", "code=other-")).err().unwrap();
    assert!(error.contains("invalid_grant"), "{error}");
    // The guard: a remote provider is refused before anything is opened.
    let mut opened = false;
    let remote = crate::oauth::Endpoints {
        authorize_url: "https://login.example.com/authorize".into(),
        token_url: "https://login.example.com/token".into(),
        scopes: "x".into(),
        ..Default::default()
    };
    let error = crate::oauth::sign_in(&remote, CLIENT_ID, "e@example.org", false, None, quick, |_| {
        opened = true;
        Ok(())
    })
    .err()
    .unwrap();
    assert!(error.contains("--allow-remote-host") && !opened, "{error}");
    let error = crate::oauth::sign_in(&endpoints, "  ", "e@example.org", false, None, quick, |_| Ok(())).err().unwrap();
    assert!(error.contains("client ID"), "{error}");
}

#[test]
fn a_wrong_access_token_is_refused_by_the_mail_servers() {
    let bench = Bench::new("oauth-wrong", 1);
    let target = ImapTarget { bearer: true, ..bench.target() };
    let error = imap_reader::read_new(&target, &Secret::new("not-the-token".into()), None, None, |_| true).unwrap_err();
    assert!(error.contains("sign-in refused"), "{error}");
    let ok = imap_reader::read_new(&target, &Secret::new(ACCESS_TOKEN.into()), None, None, |_| true);
    assert!(ok.is_ok(), "{:?}", ok.err());
}

// ----- letters sent from the person's own mail program -----

#[test]
fn a_letter_is_handed_to_your_own_mail_program_and_recorded_when_you_say_you_sent_it() {
    let dir = std::env::temp_dir().join(format!("setaright-handoff-{}", std::process::id()));
    let _ = std::fs::remove_dir_all(&dir);
    let store = Store::in_memory();
    store
        .add_account(&NewAccount {
            label: "tuta".into(),
            from_name: "Erika Mustermann".into(),
            postal_address: "Musterweg 1".into(),
            from_address: "erika@tuta.com".into(),
            username: "erika@tuta.com".into(),
            imap_host: String::new(),
            imap_port: 0,
            smtp_host: String::new(),
            smtp_port: 0,
            smtp_security: SmtpSecurity::Tls,
            remote_allowed: false,
            oauth: None,
        })
        .unwrap();
    let account = store.account("tuta").unwrap();
    assert!(!account.can_connect());
    let draft = letters::draft_request(
        &store,
        &Templates::built_in(),
        &account,
        LetterKind::Access,
        Language::German,
        "Nordlicht Versand GmbH",
        "datenschutz@nordlicht-versand.example",
        letters::TYPED_BY_YOU,
        d(2026, 11, 12),
    )
    .unwrap();

    // Sending and reading are refused with what to do instead.
    let secrets = MemorySecrets::default();
    let error = letters::send_draft(&store, &secrets, draft, d(2026, 11, 12), None, |_, p| p.to_string()).unwrap_err();
    assert!(error.contains("draft export"), "{error}");
    let error = hub::fetch_account(&store, &secrets, &account, "INBOX", None, None, d(2026, 11, 12)).unwrap_err();
    assert!(error.contains("--folder"), "{error}");
    assert!(hub::check_account(&account, &secrets, None).is_err());

    // Export: a draft file for the mail program, and a mailto link.
    let exported = letters::export_draft(&store, draft, &dir).unwrap();
    let eml = std::fs::read_to_string(&exported.path).unwrap();
    assert!(eml.starts_with("X-Unsent: 1\r\n"), "{eml}");
    assert!(eml.contains("To: datenschutz@nordlicht-versand.example"));
    assert!(eml.contains("Subject: Auskunft nach Art. 15 DSGVO"));
    let id_line = eml.lines().find(|l| l.starts_with("Message-ID: ")).unwrap().to_string();
    assert!(
        exported.mailto.starts_with("mailto:datenschutz%40nordlicht-versand.example?subject=Auskunft%20nach%20Art.%2015%20DSGVO&body="),
        "{}",
        exported.mailto
    );
    assert!(!exported.mailto.contains(' ') && !exported.mailto.contains('\n'));
    // Exporting again keeps the same Message-ID; nothing counts as sent yet.
    let again = letters::export_draft(&store, draft, &dir).unwrap();
    assert!(std::fs::read_to_string(&again.path).unwrap().contains(&id_line));
    assert!(store.requests().unwrap().is_empty());

    // The person says they sent it on the 13th: the request starts that day.
    let request_id = letters::mark_sent_by_hand(&store, draft, d(2026, 11, 13)).unwrap();
    let request = store.requests().unwrap().into_iter().find(|r| r.id == request_id).unwrap();
    assert_eq!(request.sent_on, d(2026, 11, 13));
    assert!(id_line.contains(&request.message_id));
    assert!(letters::mark_sent_by_hand(&store, draft, d(2026, 11, 14)).is_err());
    assert!(letters::export_draft(&store, draft, &dir).is_err());

    // A reply whose program kept no thread headers is still tied to it by
    // sender domain and subject.
    let reply = "From: datenschutz@nordlicht-versand.example\nTo: erika@tuta.com\nSubject: AW: Auskunft nach Art. 15 DSGVO\nDate: Mon, 16 Nov 2026 10:00:00 +0100\nMessage-ID: <r1@nordlicht-versand.example>\n\nSehr geehrte Frau Mustermann,\n\nwir bestätigen den Eingang Ihres Auskunftsersuchens.\n";
    let report = hub::take_in(&store, &[reply.as_bytes().to_vec()], None, d(2026, 11, 16)).unwrap();
    assert_eq!(report.stored.len(), 1);
    assert_eq!(report.stored[0].3, "sender_domain_and_subject");
    let _ = std::fs::remove_dir_all(&dir);
}

#[test]
fn a_new_account_is_checked_by_logging_in_and_out() {
    let bench = Bench::new("check", 1);
    let store = Store::in_memory();
    let secrets = MemorySecrets::default();
    let account = bench.account(&store, &secrets);
    hub::check_account(&account, &secrets, Some(&bench.ca)).unwrap();
    let commands = bench.servers.commands();
    assert!(commands.contains(&"IMAP LOGIN tester ***".to_string()), "{commands:?}");
    assert!(commands.iter().any(|c| c.starts_with("SMTP AUTH")));
    assert!(
        !commands.iter().any(|c| c.contains("EXAMINE") || c.contains("FETCH") || c.contains("MAIL FROM")),
        "nothing read or sent: {commands:?}"
    );

    secrets.set(&account.secret_key(), &Secret::new("wrong".into())).unwrap();
    let error = hub::check_account(&account, &secrets, Some(&bench.ca)).unwrap_err();
    assert!(error.contains("login refused"), "{error}");
}

// ----- company directory updates -----

/// A stand-in for the publisher: serves one file with an ETag, answers 304
/// to a matching If-None-Match, and records the request headers.
struct FakePublisher {
    port: u16,
    file: std::sync::Arc<std::sync::Mutex<(Vec<u8>, String)>>,
    seen: std::sync::Arc<std::sync::Mutex<Vec<String>>>,
}

impl FakePublisher {
    fn start(body: Vec<u8>, etag: &str) -> FakePublisher {
        use std::io::{Read, Write};
        let listener = std::net::TcpListener::bind(("127.0.0.1", 0)).unwrap();
        let port = listener.local_addr().unwrap().port();
        let file = std::sync::Arc::new(std::sync::Mutex::new((body, etag.to_string())));
        let seen = std::sync::Arc::new(std::sync::Mutex::new(Vec::new()));
        let (f, sn) = (file.clone(), seen.clone());
        std::thread::spawn(move || {
            for mut tcp in listener.incoming().flatten() {
                let mut head = Vec::new();
                let mut b = [0u8; 1];
                while !head.ends_with(b"\r\n\r\n") && tcp.read(&mut b).unwrap_or(0) == 1 {
                    head.push(b[0]);
                }
                let head = String::from_utf8_lossy(&head).to_string();
                sn.lock().unwrap().push(head.clone());
                let (body, etag) = f.lock().unwrap().clone();
                let matches = head.lines().any(|l| l.to_ascii_lowercase().starts_with("if-none-match:") && l.contains(&etag));
                if matches {
                    let _ = write!(tcp, "HTTP/1.1 304 Not Modified\r\nETag: {etag}\r\nConnection: close\r\n\r\n");
                } else {
                    let _ = write!(
                        tcp,
                        "HTTP/1.1 200 OK\r\nContent-Type: application/json\r\nETag: {etag}\r\nLast-Modified: Tue, 24 Nov 2026 10:00:00 GMT\r\nContent-Length: {}\r\nConnection: close\r\n\r\n",
                        body.len()
                    );
                    let _ = tcp.write_all(&body);
                }
            }
        });
        FakePublisher { port, file, seen }
    }

    fn url(&self) -> String {
        format!("http://127.0.0.1:{}/offline-data.json", self.port)
    }
}

/// A dump in the publisher's format: the company list encoded as a string.
fn dump_bytes(date: &str, companies: &serde_json::Value) -> Vec<u8> {
    serde_json::to_vec(&serde_json::json!({
        "date": date,
        "dump-format": 1,
        "companies": companies.to_string(),
        "supervisory-authorities": "[]",
        "company-packs": "{}",
    }))
    .unwrap()
}

fn sample_records() -> Vec<serde_json::Value> {
    let dir = Path::new(env!("CARGO_MANIFEST_DIR")).join("../../testset/companies");
    let mut records: Vec<serde_json::Value> = std::fs::read_dir(dir)
        .unwrap()
        .flatten()
        .filter(|e| e.path().extension().is_some_and(|x| x == "json"))
        .map(|e| serde_json::from_str(&std::fs::read_to_string(e.path()).unwrap()).unwrap())
        .collect();
    records.sort_by_key(|r| r["slug"].as_str().unwrap().to_string());
    records
}

#[test]
fn the_directory_is_updated_only_when_new_shows_changes_first_and_keeps_your_corrections() {
    use crate::companies::{self, Directory, Fetched, OwnChange};
    let root = std::env::temp_dir().join(format!("setaright-update-{}", std::process::id()));
    let _ = std::fs::remove_dir_all(&root);
    let dir = root.join("companies");
    let records = Path::new(env!("CARGO_MANIFEST_DIR")).join("../../testset/companies");
    companies::import(&records, &dir, "made-up test records").unwrap();

    // Your own correction before any update.
    companies::save_own(&dir, "telvia", &OwnChange { email: Some("privacy@telvia.example".into()), ..OwnChange::default() }).unwrap();
    assert_eq!(Directory::load(&dir).unwrap().get("telvia").unwrap().email.as_deref(), Some("privacy@telvia.example"));

    // The publisher's new version: one address changed, one company new,
    // one removed and merged into another, one entry broken.
    let mut new = sample_records();
    for r in new.iter_mut() {
        if r["slug"] == "nordlicht-versand" {
            r["email"] = "privacy@nordlicht.example".into();
        }
        if r["slug"] == "telvia" {
            r["needs-id-document"] = false.into();
        }
    }
    new.retain(|r| r["slug"] != "harbourline-books");
    new.push(serde_json::json!({"slug": "harbourline-books", "name": "Harbourline Books", "reason": "company-acquired", "redirect-to": "nordlicht-versand", "sources": ["https://example.org"], "quality": "obsolete"}));
    new.push(serde_json::json!({"slug": "kranich-leben", "name": "Kranich Lebensversicherung a.G.", "email": "datenschutz@kranich.example", "relevant-countries": ["de"]}));
    new.push(serde_json::json!({"slug": "Bad Slug", "name": "x"}));
    let publisher = FakePublisher::start(dump_bytes("2026-11-24T10:00:00Z", &serde_json::Value::Array(new)), "\"v2\"");

    // The guard: a remote address needs the switch.
    let error = companies::fetch_update(&dir, "https://www.example.org/offline-data.json", false, None).err().unwrap();
    assert!(error.contains("--allow-remote-host"), "{error}");

    let Fetched::New { dump, state } = companies::fetch_update(&dir, &publisher.url(), false, None).unwrap() else {
        panic!("expected a new version");
    };
    assert_eq!(state.etag.as_deref(), Some("\"v2\""));
    assert_eq!(dump.skipped.len(), 1);
    let change = companies::diff(&Directory::load_base(&dir).unwrap(), &dump);
    assert_eq!(change.added, ["kranich-leben"]);
    assert!(
        change.changed.iter().any(|(s, _, what)| s == "nordlicht-versand" && what[0].contains("privacy@nordlicht.example")),
        "{:?}",
        change.changed
    );
    assert!(change.changed.iter().any(|(s, _, what)| s == "telvia" && what.iter().any(|w| w.contains("no longer says an ID document"))));
    assert_eq!(
        change.removed,
        [("harbourline-books".to_string(), "removed (company-acquired); now part of `nordlicht-versand`".to_string())]
    );
    // Fetching changes nothing yet.
    assert!(Directory::load(&dir).unwrap().get("kranich-leben").is_none());

    let (staged, staged_state) = companies::staged(&dir).unwrap().unwrap();
    companies::apply_update(&dir, &staged, &staged_state, "test publisher").unwrap();
    let directory = Directory::load(&dir).unwrap();
    assert_eq!(directory.get("nordlicht-versand").unwrap().email.as_deref(), Some("privacy@nordlicht.example"));
    assert!(directory.get("kranich-leben").is_some());
    // Your correction survives the update.
    let telvia = directory.get("telvia").unwrap();
    assert!(telvia.own);
    assert_eq!(telvia.email.as_deref(), Some("privacy@telvia.example"));
    // A removed company leads to its successor.
    assert_eq!(directory.get("harbourline-books").unwrap().slug, "nordlicht-versand");
    assert_eq!(directory.removed("harbourline-books").unwrap().reason.as_deref(), Some("company-acquired"));
    assert!(companies::staged(&dir).unwrap().is_none());

    // Next time the ETag is sent back and nothing is downloaded.
    assert!(matches!(companies::fetch_update(&dir, &publisher.url(), false, None).unwrap(), Fetched::UpToDate));
    assert!(publisher.seen.lock().unwrap().last().unwrap().contains("If-None-Match: \"v2\""));

    // A version that shrank to a fraction is refused and changes nothing.
    *publisher.file.lock().unwrap() = (dump_bytes("2026-11-25T10:00:00Z", &serde_json::json!([sample_records()[0]])), "\"v3\"".into());
    let Fetched::New { dump, state } = companies::fetch_update(&dir, &publisher.url(), false, None).unwrap() else { panic!() };
    // (The test set is small, so make the current directory look large.)
    for i in 0..30 {
        companies::save_own(&dir, &format!("extra-{i}"), &OwnChange { name: Some(format!("Extra {i}")), ..OwnChange::default() }).unwrap();
        std::fs::copy(companies::own_dir(&dir).join(format!("extra-{i}.json")), dir.join(format!("extra-{i}.json"))).unwrap();
    }
    let error = companies::apply_update(&dir, &dump, &state, "x").unwrap_err();
    assert!(error.contains("looks broken"), "{error}");
    assert!(Directory::load(&dir).unwrap().get("kranich-leben").is_some());

    // Dropping your own version brings the directory's record back.
    assert!(companies::remove_own(&dir, "telvia").unwrap());
    assert_eq!(Directory::load(&dir).unwrap().get("telvia").unwrap().email.as_deref(), Some("datenschutz@telvia.example"));
    let _ = std::fs::remove_dir_all(&root);
}

#[test]
fn the_published_format_is_checked() {
    use crate::companies::parse_dump;
    assert!(parse_dump(b"not json").is_err());
    let unknown = serde_json::to_vec(&serde_json::json!({"dump-format": 2, "companies": "[]"})).unwrap();
    assert!(parse_dump(&unknown).unwrap_err().contains("format"));
    // A plain array is read as well as the twice-encoded string.
    let plain = serde_json::to_vec(&serde_json::json!({"dump-format": 1, "date": "d", "companies": [{"slug": "a-b", "name": "A B", "email": "x@a.example"}, {"slug": "a-b", "name": "again"}]})).unwrap();
    let dump = parse_dump(&plain).unwrap();
    assert_eq!(dump.records.len(), 1);
    assert_eq!(dump.skipped[0].1, "the slug appears twice");
    let bad_mail = dump_bytes("d", &serde_json::json!([{"slug": "c", "name": "C", "email": "a@x.example,b@y.example"}]));
    assert!(parse_dump(&bad_mail).unwrap().records.is_empty());
}

/// Finding companies reads only sender and date: one search, then fetches
/// of the From and Date fields, nothing else.
#[test]
fn finding_companies_reads_only_senders_and_dates() {
    let bench = Bench::new("senders", 3);
    bench.copy_test_mailbox();
    let secret = Secret::new(DUMMY.into());
    let before = bench.imap_commands().len();
    let senders = imap_reader::senders(&bench.target(), &secret, None).unwrap();
    assert_eq!(senders.len(), 9);
    assert!(senders.iter().all(|(address, _)| address.contains('@') && address == &address.to_lowercase()));
    assert!(senders.iter().any(|(_, date)| date.is_some()));
    let commands = bench.imap_commands()[before..].to_vec();
    let fetches: Vec<&String> = commands.iter().filter(|c| c.contains("FETCH")).collect();
    assert!(!fetches.is_empty());
    assert!(fetches.iter().all(|c| c.ends_with(imap_reader::SENDERS_ONLY)), "{fetches:?}");
    assert!(commands.iter().any(|c| c == "IMAP UID SEARCH ALL"), "{commands:?}");
    assert!(
        !commands.iter().any(|c| c.contains("BODY.PEEK[]") || c.contains("BODY.PEEK[HEADER]") || c.contains("SELECT ")),
        "{commands:?}"
    );
}

#[test]
fn new_requests_have_no_limit_and_an_old_licence_key_is_ignored() {
    let dir = std::env::temp_dir().join(format!("setaright-no-limit-{}", std::process::id()));
    let _ = std::fs::remove_dir_all(&dir);
    let bench = Bench::new("nolimit", 1);
    let store = Store::in_memory();
    // A key kept by an earlier version means nothing now.
    store.set_setting("licence_key", "SR1-left-over").unwrap();
    let secrets = MemorySecrets::default();
    let account = bench.account(&store, &secrets);
    let draft = |n: usize| {
        letters::draft_request(
            &store,
            &Templates::built_in(),
            &account,
            LetterKind::Access,
            Language::German,
            &format!("Firma {n} GmbH"),
            &format!("datenschutz@firma{n}.example"),
            letters::TYPED_BY_YOU,
            d(2026, 10, 1),
        )
        .unwrap()
    };
    // Eight new requests, sent or handed to the mail program: none is held back.
    let mut exported = None;
    for n in 0..8 {
        let id = draft(n);
        if n % 2 == 0 {
            let outcome = letters::send_draft(&store, &secrets, id, d(2026, 10, 1), Some(&bench.ca), |_, p| p.to_string()).unwrap();
            assert!(matches!(outcome, SendOutcome::Sent { .. }));
        } else {
            letters::export_draft(&store, id, &dir).unwrap();
            exported = Some(id);
        }
    }
    assert_eq!(bench.sent_files().len(), 4);
    // Follow-ups too.
    let request = letters::mark_sent_by_hand(&store, exported.unwrap(), d(2026, 10, 1)).unwrap();
    let reminder =
        letters::draft_reminder(&store, &Templates::built_in(), request, Language::German, d(2026, 11, 20), HolidayCalendar::DeNationwide)
            .unwrap();
    let outcome = letters::send_draft(&store, &secrets, reminder, d(2026, 11, 20), Some(&bench.ca), |_, p| p.to_string()).unwrap();
    assert!(matches!(outcome, SendOutcome::Sent { .. }));
    let _ = std::fs::remove_dir_all(&dir);
}
