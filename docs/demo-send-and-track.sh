#!/bin/sh
# SPDX-License-Identifier: GPL-3.0-or-later
# End-to-end demo on this machine only. Run from the prototype folder:
#
#   sh docs/demo-send-and-track.sh
#   MODEL=models/gemma-4-E4B_q4_0-it.gguf sh docs/demo-send-and-track.sh
#
# What it does, with throwaway IMAP and SMTP servers on 127.0.0.1 (TLS, a
# certificate made for this run) and synthetic mail:
#   1. adds a mail account; the dummy password is typed at the hidden prompt
#      and stored in the macOS keychain under a test entry
#   2. fills the company directory with six made-up records, finds the
#      company there and drafts an access request to it from the fixed template
#   3. shows the whole message and sends it after the confirmation is typed
#   4. shows the request in the status report with its due date
#   5. lets two synthetic replies arrive and fetches only the new mail
#   6. shows label or suggestion next to the request
#   7. removes the account and its keychain entry again
#
# Nothing leaves this machine. `expect` plays the person at the keyboard;
# the password it types is the dummy made by the test servers.
set -eu

BIN=./target/release/setaright
IMAP_PORT="${IMAP_PORT:-11993}"
SMTP_PORT="${SMTP_PORT:-11465}"
WORK="$(mktemp -d)"
mkdir -p "$WORK/inbox"

cargo build --release --quiet

"$BIN" test-servers --mailbox "$WORK/inbox" --outbox "$WORK/outbox" \
  --ca-file "$WORK/ca.pem" --dummy-password-file "$WORK/dummy-password" \
  --imap-port "$IMAP_PORT" --smtp-port "$SMTP_PORT" > "$WORK/servers.log" &
SERVERS_PID=$!
set_right() { "$BIN" --data-dir "$WORK/data" --local-test-ca "$WORK/ca.pem" "$@"; }
cleanup() {
  set_right account remove test >/dev/null 2>&1 || true
  kill "$SERVERS_PID" 2>/dev/null || true
  wait "$SERVERS_PID" 2>/dev/null || true
  rm -rf "$WORK"
}
trap cleanup EXIT
sleep 1

echo "== 1. add the account (password typed at a hidden prompt, kept in the keychain)"
expect <<EXPECT
set timeout 30
set password [exec cat $WORK/dummy-password]
spawn $BIN --data-dir $WORK/data account add --label test --name "Erika Mustermann" \
  --postal-address "Musterweg 1, 00000 Musterstadt" --email erika.mustermann@example.org \
  --user tester --imap-host 127.0.0.1 --imap-port $IMAP_PORT --smtp-host 127.0.0.1 --smtp-port $SMTP_PORT
expect "typing is hidden"
send -- "\$password\r"
expect eof
EXPECT
set_right account list

echo
echo "== 2. find the company in the directory, draft an access request to it"
set_right company import testset/companies --source "made-up test records (testset/companies)"
set_right company find nordlicht
set_right draft access --account test --company-slug nordlicht-versand --today 2026-10-01

echo
echo "== 3. read the whole message, type the confirmation, send"
expect <<EXPECT
set timeout 30
spawn $BIN --data-dir $WORK/data --local-test-ca $WORK/ca.pem send 1 --today 2026-10-01
expect "type: send 1"
send -- "send 1\r"
expect eof
EXPECT

echo
echo "== 4. the request in the status report"
set_right status --today 2026-10-05

MESSAGE_ID="$(set_right status --json | sed -n 's/.*"message_id": "\(setaright[^"]*\)".*/\1/p' | head -1)"

echo
echo "== 5. two synthetic replies arrive; fetch only what is new"
cat > "$WORK/inbox/r1.eml" <<MAIL
From: Nordlicht Versand Datenschutz <datenschutz@nordlicht-versand.example>
To: erika.mustermann@example.org
Subject: AW: Auskunft nach Art. 15 DSGVO
Date: Fri, 02 Oct 2026 11:20:00 +0200
Message-ID: <nv-demo-1@nordlicht-versand.example>
In-Reply-To: <$MESSAGE_ID>
Content-Type: text/plain; charset=utf-8

Sehr geehrte Frau Mustermann,

wir bestätigen den Eingang Ihres Auskunftsersuchens und melden uns innerhalb der gesetzlichen Frist bei Ihnen.

Mit freundlichen Grüßen
Nordlicht Versand GmbH
MAIL
cat > "$WORK/inbox/r2.eml" <<MAIL
From: Jonas Beispiel <jonas.beispiel@nordlicht-versand.example>
To: erika.mustermann@example.org
Subject: Re: Auskunft nach Art. 15 DSGVO
Date: Mon, 12 Oct 2026 09:15:00 +0200
Message-ID: <nv-demo-2@nordlicht-versand.example>
References: <$MESSAGE_ID>
Content-Type: text/plain; charset=utf-8

Hi Erika,

Here's everything we have on you: your name, your email address and the three orders you placed last year. That's it. We don't do any profiling and we've never passed your details to anyone else.

Jonas
Nordlicht Versand
MAIL
cat > "$WORK/inbox/r0-newsletter.eml" <<MAIL
From: Kaufhaus Brenner <newsletter@kaufhaus-brenner.example>
To: erika.mustermann@example.org
Subject: Nur dieses Wochenende: 20 % auf alle Wintermäntel
Date: Fri, 09 Oct 2026 07:00:00 +0200
Message-ID: <nl-demo@kaufhaus-brenner.example>

Hallo Erika, nur von Freitag bis Sonntag ...
MAIL
if [ -n "${MODEL:-}" ]; then
  set_right fetch --account test --today 2026-10-13 --model "$MODEL"
else
  set_right fetch --account test --today 2026-10-13
fi
echo "-- fetch again: nothing new"
set_right fetch --account test --today 2026-10-13

echo
echo "== 6. label or suggestion next to the request"
set_right replies
echo
set_right status --today 2026-10-13

echo
echo "== what the test servers received (passwords are never logged)"
grep 'received:' "$WORK/servers.log"

echo
echo "== the message as the SMTP test server stored it (headers)"
sed -n '1,/^\r*$/p' "$WORK"/outbox/sent-001.eml

echo
echo "== 7. clean up: remove the account and its keychain entry"
set_right account remove test
