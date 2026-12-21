# Setaright, Deutsch. Gleiche Nachrichten-IDs wie in en.ftl.

app-name = Setaright

## Die neun festen Einordnungen einer Antwort, je mit einer Zeile.
label-auto_reply = Automatische Antwort
label-auto_reply-desc = Abwesenheitsnotiz oder automatische Eingangsmeldung.
label-acknowledged = Eingang bestätigt
label-acknowledged-desc = Die Firma hat die Anfrage erhalten, mehr nicht.
label-id_requested = Ausweis verlangt
label-id_requested-desc = Die Firma will einen Nachweis, wer Sie sind.
label-clarification_requested = Rückfrage
label-clarification_requested-desc = Die Firma braucht eine Angabe von Ihnen.
label-extension_claimed = Mehr Zeit verlangt
label-extension_claimed-desc = Die Firma verlängert die Frist.
label-answered = Beantwortet
label-answered-desc = Die Firma hat die Auskunft gegeben.
label-refused = Abgelehnt
label-refused-desc = Die Firma lehnt die Anfrage ab.
label-deleted = Gelöscht
label-deleted-desc = Die Firma bestätigt die Löschung.
label-unclear = Unklar
label-unclear-desc = Passt zu keinem der Punkte.

## Arten von Briefen.
kind-access = Auskunftsanfrage
kind-erasure = Löschanfrage
kind-reminder = Erinnerung
kind-id_reply = Antwort auf die Ausweis-Anforderung
kind-clarification_reply = Antwort auf die Rückfrage des Unternehmens

## Stand einer Anfrage.
due-on = Frist { $date }
overdue-days = { $days ->
    [one] seit { $days } Tag abgelaufen
   *[other] seit { $days } Tagen abgelaufen
}
days-left = { $days ->
    [one] noch { $days } Tag
   *[other] noch { $days } Tage
}
waiting-for-proof = Wartet auf Ihren Nachweis
closed = Erledigt
overdue-note = „Abgelaufen“ sagt, was der Kalender sagt, nicht ob eine Firma gegen Recht verstößt.

## Wer eingeordnet hat.
decided-rules = Regeln
decided-model = Lokale KI
decided-person = Sie
decided-nobody = Niemand
confirmed-by-you = von Ihnen bestätigt
not-confirmed = nicht bestätigt

## Einstellungen.
setting-local-ai-on = Feste Regeln und lokale KI
setting-local-ai-off = Nur feste Regeln, ohne KI
setting-mail-check-on-request = Nur wenn ich auf „Post abrufen“ klicke
setting-mail-check-every-6-hours = Beim Öffnen und alle 6 Stunden

## Senden.
send-button = An { $company } senden
read-all-checkbox = Ich habe die ganze Anfrage gelesen.
nothing-sent = Es wurde nichts gesendet.

## Daten. Monate und Wochentage nach Nummer (1 = Januar, 1 = Montag).
month-1 = Januar
month-2 = Februar
month-3 = März
month-4 = April
month-5 = Mai
month-6 = Juni
month-7 = Juli
month-8 = August
month-9 = September
month-10 = Oktober
month-11 = November
month-12 = Dezember
month-name-1 = Januar
month-name-2 = Februar
month-name-3 = März
month-name-4 = April
month-name-5 = Mai
month-name-6 = Juni
month-name-7 = Juli
month-name-8 = August
month-name-9 = September
month-name-10 = Oktober
month-name-11 = November
month-name-12 = Dezember
month-short-1 = Jan.
month-short-2 = Feb.
month-short-3 = März
month-short-4 = Apr.
month-short-5 = Mai
month-short-6 = Juni
month-short-7 = Juli
month-short-8 = Aug.
month-short-9 = Sept.
month-short-10 = Okt.
month-short-11 = Nov.
month-short-12 = Dez.
weekday-1 = Montag
weekday-2 = Dienstag
weekday-3 = Mittwoch
weekday-4 = Donnerstag
weekday-5 = Freitag
weekday-6 = Samstag
weekday-7 = Sonntag
date-short = { $day }. { $month }
date-medium = { $day }. { $month } { $year }
date-long = { $weekday }, { $day }. { $month } { $year }

## Navigation und obere Leiste.
nav-overview = Übersicht
nav-new = Neue Anfrage
nav-companies = Firmen
nav-details = Ihre Angaben
nav-settings = Einstellungen
check-mail = Post abrufen
checked-at = Post zuletzt abgerufen um { $time }
checked-never = Post noch nicht abgerufen
check-mail-done = { $count ->
    [0] Keine neuen Antworten.
    [one] 1 neue Antwort.
   *[other] { $count } neue Antworten.
}

## Übersicht.
overview-title = { $count ->
    [0] Heute steht nichts an
    [one] Heute steht eine Sache an
   *[other] Heute stehen { $count } Dinge an
}
todo-reply = { $company } hat geantwortet.
todo-reply-suggest = { $company } hat geantwortet. Die lokale KI schlägt „{ $label }“ vor.
todo-reply-when = Antwort vom { $date }
todo-reply-action = Antwort lesen
todo-overdue = Bei { $company } ist die Frist am { $date } abgelaufen.
todo-overdue-when = Letzte Antwort: { $label }, { $date }
todo-overdue-when-none = Bisher keine Antwort
todo-overdue-action = Erinnerung entwerfen
todo-answer-action = Antwort entwerfen
todo-draft = Ihre Anfrage an { $company } ist noch nicht gesendet.
todo-draft-when = Entwurf vom { $date }
todo-draft-action = Prüfen und senden
home-action-view = Ansehen
your-requests = Ihre Anfragen
count-open-done = Offen { $open }   Erledigt { $done }
column-company = Firma
column-status = Stand
today-marker = heute
sub-sent = { $kind }, gesendet { $date }
sub-draft = { $kind }, Entwurf vom { $date }
lane-not-sent = noch nicht gesendet
deadline-on = Frist { $date }
status-reply-waits = Antwort wartet auf Sie
status-not-sent = Nicht gesendet
status-answered-on = am { $date }, { $who }
legend-running = Frist läuft
waiting-for-answer = Wartet auf Ihre Antwort
legend-overdue = Frist abgelaufen
legend-reply-confirmed = Antwort, von Ihnen bestätigt
legend-reply-waiting = Antwort, wartet auf Sie
no-requests = Noch keine Anfragen. Entwerfen Sie eine unter „Neue Anfrage“.

## Antwort prüfen.
reply-title = Antwort von { $company }
reply-meta-from = Von
reply-meta-on = Am
reply-meta-subject = Betreff
label-heading = Einordnung
ai-suggests = Die lokale KI schlägt vor
suggestion-basis = Gestützt auf den markierten Satz. Es zählt erst, wenn Sie zustimmen.
accept-suggestion = Ja, { $label }
classify-otherwise = Anders einordnen
confirm-label = Bestätigen: { $label }
set-label = Diese Einordnung setzen
marked-note = Der markierte Satz ist, worauf sich die Einordnung stützt.
quote-outside = Das Zitat steht nicht im Text oben, sondern im Betreff oder einer Kopfzeile: { $quote }
quote-removed-note = Ihre eigene, zitierte Anfrage unter der Antwort ist ausgeblendet.
hidden-text-note = Diese E-Mail versteckt Text, den ein Mailprogramm nicht zeigt. Er wurde nicht gelesen. Er lautet:
no-suggestion-note = Die festen Regeln haben keinen eindeutigen Satz gefunden. Bitte lesen Sie die Antwort und wählen Sie selbst.
labels-fixed-note = Nur bestätigte Einordnungen verschieben eine Frist oder schließen eine Anfrage ab. Die Einordnungen sind eine feste Liste; Setaright rät nicht, was als Nächstes zu tun ist.
label-saved = Einordnung gespeichert.
back-to-overview = Übersicht

## Brief.
letter-not-sent = Noch nicht gesendet
letter-sent-on = Gesendet am { $date }
field-to = An
field-from = Von
field-subject = Betreff
field-address-from = Adresse aus
field-text = Text der Anfrage
letter-whole = Der Text oben ist die ganze Nachricht. Eingesetzt wurden nur Ihr Name, Ihre Anschrift, die Firma, Daten und die angekreuzten Angaben; Setaright schreibt oder ändert keine Sätze.
letter-details-title = Diese Angaben kommen in die Anfrage
letter-details-always = Name und heutige Anschrift stehen immer drin.
letter-details-minimal = Nur so viel, wie die Firma zum Finden braucht. Nicht Angekreuztes erfährt sie nicht.
letter-details-none = Keine weiteren Angaben gespeichert. Unter „Ihre Angaben“ können Sie alte E-Mail-Adressen und frühere Anschriften eintragen.
letter-details-sender = Absenderadresse dieser Anfrage
letter-details-updated = Die Anfrage hat sich geändert. Bitte noch einmal ganz lesen.
goes-via = Er geht aus Ihrem Postfach { $account } ({ $host }).
goes-by-post = Für diese Firma steht keine E-Mail-Adresse im Verzeichnis, daher geht der Brief per Post. Setaright speichert ihn als PDF: ausdrucken, unterschreiben, abschicken.
pdf-button = Als PDF zum Ausdrucken speichern
pdf-saved = Gespeichert als { $file }. Drucken Sie ihn aus, unterschreiben Sie ihn und schicken Sie ihn ab; tragen Sie dann den Tag ein, an dem Sie ihn abgeschickt haben.
posted-title = Abgeschickt?
posted-intro = Die Monatsfrist zählt ab dem Tag, an dem Sie den Brief abschicken.
posted-label = Abgeschickt am
posted-button = Als abgeschickt eintragen
posted-done = Eingetragen: abgeschickt am { $date }. Die Frist zählt ab diesem Tag.
posted-date-bad = Bitte geben Sie den Tag an, an dem Sie den Brief abgeschickt haben: nicht in der Zukunft und nicht vor dem Tag, an dem er geschrieben wurde.
by-post-short = per Post (Brief zum Ausdrucken)
by-post-note = Keine E-Mail-Adresse im Verzeichnis: Der Brief geht per Post. Setaright macht daraus ein PDF zum Ausdrucken.
keep-draft = Als Entwurf behalten
must-tick = Bitte zuerst das Häkchen setzen: Gesendet wird nur, was Sie ganz gelesen haben.
letter-changed = Nicht gesendet: Die Anfrage hat sich geändert, seit diese Ansicht geöffnet wurde. Bitte noch einmal lesen.
letter-sent = Gesendet. Die Nachricht ist bei ihrer Anfrage vermerkt.

## Länder (ISO-Kürzel wie im Firmenverzeichnis).
country-at = Österreich
country-be = Belgien
country-bg = Bulgarien
country-cy = Zypern
country-cz = Tschechien
country-de = Deutschland
country-dk = Dänemark
country-ee = Estland
country-es = Spanien
country-fi = Finnland
country-fr = Frankreich
country-gr = Griechenland
country-hr = Kroatien
country-hu = Ungarn
country-ie = Irland
country-it = Italien
country-lt = Litauen
country-lu = Luxemburg
country-lv = Lettland
country-mt = Malta
country-nl = Niederlande
country-pl = Polen
country-pt = Portugal
country-ro = Rumänien
country-se = Schweden
country-si = Slowenien
country-sk = Slowakei
country-is = Island
country-li = Liechtenstein
country-no = Norwegen
country-ch = Schweiz
country-gb = Vereinigtes Königreich

## Einrichtung.
setup-welcome = Willkommen bei Setaright
setup-intro = Damit fragen Sie Firmen, welche Daten sie über Sie haben, und lassen sie löschen. Alles bleibt auf diesem Computer.
setup-step-countries = Länder
setup-step-mailboxes = Postfächer
setup-step-details = Ihre Angaben
setup-step-ai = Lokale KI
setup-step-found = Firmen finden (freiwillig)
language-menu = Sprache
language-machine-short = maschinell übersetzt
language-machine-note = Diese Sprache wurde maschinell übersetzt und noch nicht von Muttersprachlern geprüft.
countries-title = Wo haben Sie Konten oder Verträge?
countries-intro = Zuerst das Land, in dem Sie wohnen. Dazu jedes Land, in dem Sie einkaufen, ein Konto haben oder früher gewohnt haben.
country-add = Land hinzufügen …
country-home = Wohnsitz
directory-title = Firmenverzeichnis
directory-none = Noch nicht geladen. Datenanfragen.de veröffentlicht die Adressen von rund 3.000 Firmen für Datenschutzanfragen, frei nutzbar (CC0), etwa 2 MB. Wenn Sie später darin suchen, erfährt kein Server davon.
directory-have-undated = { $count } Firmen für Ihre Länder ({ $total } insgesamt).
directory-download = Verzeichnis laden
directory-have = { $count } Firmen für Ihre Länder ({ $total } insgesamt), Stand { $date }.
directory-local-note = Das Verzeichnis liegt nur auf diesem Computer. Wenn Sie eine Firma suchen, erfährt kein Server davon.
mailboxes-title = Ihre Postfächer
mailboxes-intro = Fügen Sie jedes Postfach hinzu, das Sie bei Firmen angegeben haben, auch alte. Antworten kommen dort an, wo Sie geschrieben haben.
mailboxes-reads-only = Setaright liest nur Antworten auf Ihre Anfragen und verändert nichts: nichts wird gelöscht, verschoben oder als gelesen markiert.
mailbox-add = Postfach hinzufügen
mailbox-email = E-Mail-Adresse
mailbox-password = Passwort oder App-Passwort
mailbox-password-note = Wird im Passwortspeicher dieses Computers gespeichert, nie in einer Datei.
mailbox-connect = Verbinden und prüfen
mailbox-hand-only = Keine Verbindung: Ich sende Anfragen aus meinem eigenen Mailprogramm
mailbox-checked = Verbunden. Lesen und Senden funktionieren; im Postfach wurde nichts verändert.
mailbox-remove = Entfernen
mailbox-none = Noch kein Postfach.
mailbox-not-email = „{ $email }“ ist keine E-Mail-Adresse.
mailbox-email-first = Geben Sie zuerst oben die E-Mail-Adresse des Postfachs ein und klicken Sie dann noch einmal.
mailbox-exists = { $email } ist schon eingetragen.
mailbox-needs-name = Tragen Sie zuerst unter „Ihre Angaben“ Ihren Namen ein; er steht als Absender in jeder Anfrage.
how-password = Passwort
how-browser = Anmeldung im Browser
how-hand-only = keine Verbindung: Anfragen gehen über Ihr Mailprogramm
details-title = Womit könnten Firmen Sie kennen?
details-intro = Firmen suchen mit diesen Angaben in ihren Daten. Eine alte E-Mail-Adresse, die Sie vergessen haben, kann der Schlüssel zu einem ganzen Kundenkonto sein. Gespeichert nur hier; in einen Brief kommt nur, was Sie auswählen.
kind-name = Namen
kind-email = E-Mail-Adressen
kind-address = Anschriften
kind-phone = Telefonnummern
kind-birthdate = Geburtsdatum
detail-add = Hinzufügen
detail-note = Notiz (freiwillig)
detail-remove = Entfernen
ai-title = Wie sollen Antworten eingeordnet werden?
ai-on-desc = Die festen Regeln erkennen eindeutige Sätze. Für den Rest liest ein Sprachmodell auf diesem Computer die Antwort und schlägt eine Einordnung vor, mit dem Satz, auf den es sich stützt. Das Modell (3 bis 5 GB) liegt auf diesem Computer und läuft nur, solange es eine Antwort liest; nichts verlässt den Computer.
ai-off-desc = Eindeutige Sätze werden erkannt, alles andere landet bei Ihnen zum Lesen und Einordnen. Kein Download.
setup-back = Zurück
setup-next = Weiter
setup-finish = Einrichtung abschließen
setup-later = Alles lässt sich später unter Einstellungen ändern.

## Neue Anfrage.
new-title = Neue Anfrage
new-intro = An wen möchten Sie schreiben?
search-company = Firma oder Marke suchen
search-none = Keine Firma gefunden. Versuchen Sie einen anderen Namen oder zeigen Sie auch Firmen aus anderen Ländern.
search-hint = Gesucht wird nur im Verzeichnis auf diesem Computer, für Ihre Länder.
want-title = Was soll die Firma tun?
want-access = Sagen Sie mir, was Sie haben
want-access-desc = Welche Daten haben Sie über mich, woher und wofür? (Art. 15 DSGVO)
want-erasure = Löschen Sie meine Daten
want-erasure-desc = Recht auf Löschung (Art. 17 DSGVO)
draft-button = Anfrage schreiben
no-email-in-record = Für diese Firma steht weder eine E-Mail- noch eine Postadresse im Verzeichnis; Setaright kann ihr nicht schreiben.
need-mailbox = Fügen Sie zuerst ein Postfach hinzu (Einstellungen), damit die Anfrage einen Absender hat.
send-from = Senden aus
send-from-note = Die Anfrage geht aus diesem Postfach, und die Antwort kommt dorthin. Am besten das Postfach mit der Adresse, die die Firma von Ihnen kennt.

## Eine Anfrage.
history-title = Verlauf
history-sent = { $kind } gesendet
history-reply = Antwort: { $label }
history-due = Frist
history-today = Heute
how-computed = So wurde gerechnet

## Firmen.
companies-title = Firmen
companies-count = { $count } Firmen im Verzeichnis auf diesem Computer.
update-check = Nach neuem Stand sehen
update-current = Sie haben den aktuellen Stand. Es wurde nichts heruntergeladen.
update-new = Neuer Stand vom { $date }: { $added } neu, { $changed } geändert, { $removed } entfernt.
update-apply = Neuen Stand übernehmen
update-applied = Verzeichnis aktualisiert. Ihre eigenen Änderungen bleiben.

## Firmen in Ihren Postfächern finden (freiwillig).
found-title = Firmen in Ihren Postfächern finden
found-intro = Setaright kann nachsehen, welche Firmen aus dem Verzeichnis Ihnen geschrieben haben. Gelesen werden nur Absender und Datum jeder Nachricht im Posteingang: kein Betreff, kein Text, keine Anhänge. Nichts wird verändert, und das Ergebnis bleibt auf diesem Computer, bis Sie es löschen.
found-scan = Absender und Datum lesen
found-scan-again = Erneut lesen
found-scanning = Absender werden gelesen …
found-summary = Am { $date } wurden in { $mailboxes ->
        [one] einem Postfach
       *[other] { $mailboxes } Postfächern
    } Absender und Datum von { $messages ->
        [one] einer Nachricht
       *[other] { $messages } Nachrichten
    } gelesen. { $companies ->
        [0] Keine Firma aus dem Verzeichnis ist darunter.
        [one] Darunter ist eine Firma aus dem Verzeichnis.
       *[other] Darunter sind { $companies } Firmen aus dem Verzeichnis.
    }
found-col-company = Firma
found-col-wrote-to = Schrieb an
found-col-last = Zuletzt
found-already = Anfrage besteht
found-no-email = Keine E-Mail-Adresse hinterlegt
found-more = … weitere anzeigen
found-not-preticked = Nichts ist vorab angehakt: Sie entscheiden, welche Firma eine Anfrage bekommt.
found-nothing-sent-title = Hier wird nichts gesendet.
found-nothing-sent = Noch wird nichts gesendet. Sie prüfen jede Anfrage, bevor sie rausgeht.
found-draft-button = Entwürfe anlegen
found-none-ticked = Bitte haken Sie mindestens eine Firma an.
found-not-in-result = „{ $slug }“ ist nicht im Ergebnis.
found-drafted = { $count ->
        [0] Kein Entwurf angelegt.
        [one] Ein Entwurf angelegt.
       *[other] { $count } Entwürfe angelegt.
    } Nichts wurde gesendet; die Entwürfe stehen in der Übersicht.
found-skipped-no-email = Weder E-Mail- noch Postadresse im Verzeichnis, daher kein Entwurf: { $names }
found-skipped-already = Schon angefragt, daher kein Entwurf: { $names }
found-clear = Ergebnis löschen
found-cleared = Ergebnis gelöscht.
found-empty = Keine Firma aus dem Verzeichnis gefunden.
found-need-mailbox = Dafür braucht es ein Postfach mit Verbindung. Postfächer ohne Verbindung kann Setaright nicht lesen.
found-need-directory = Laden Sie zuerst das Firmenverzeichnis (Schritt „Länder“ oder unter „Firmen“).

## Einstellungen.
settings-title = Einstellungen
settings-language = Sprache
settings-countries = Länder
settings-ai = Antworten einordnen
settings-mail-check = Neue Post
settings-updates = Aktualisierungen
update-this-version = Dies ist Setaright { $version }.
update-check-now = Jetzt prüfen
setting-update-check-on-request = Nur wenn ich auf „Jetzt prüfen“ klicke
setting-update-check-weekly = Einmal pro Woche, beim Öffnen der App
update-privacy = Setaright fragt bei GitHub nur die Nummer der neuesten Version ab. Über Sie und Ihre Anfragen wird nichts gesendet, und nichts wird von selbst heruntergeladen oder installiert.
update-newest = Sie haben die neueste Version ({ $version }).
update-available = Version { $version } ist erschienen (Sie haben { $current }). Laden Sie sie von GitHub und installieren Sie sie anstelle dieser; Ihre Anfragen und Einstellungen bleiben auf diesem Computer.
update-open-page = Download-Seite öffnen
update-failed = GitHub war nicht erreichbar. Prüfen Sie die Internetverbindung und versuchen Sie es noch einmal.
settings-saved = Gespeichert.

## How a deadline was worked out, by rule.
rule-one_month_from_receipt = Ein Monat ab dem Tag, an dem Ihr Brief ankam (Art. 12 Abs. 3 DSGVO).
rule-moved_to_next_working_day = Der letzte Tag fiel auf ein Wochenende oder einen Feiertag, daher zählt der nächste Werktag.
rule-unconfirmed_replies_ignored = Antworten, die Sie nicht bestätigt haben, zählen nicht.
rule-acknowledgement_does_not_move_the_date = Eine Eingangsbestätigung verschiebt die Frist nicht.
rule-closed_by_reply = Eine von Ihnen bestätigte Antwort schließt die Anfrage ab.
rule-overdue = Der letzte Tag ist vorbei, ohne dass eine abschließende Antwort kam.
rule-extension_notice_within_first_month_three_months_total = Die Firma hat im ersten Monat mehr Zeit verlangt: insgesamt drei Monate.
rule-extension_notice_after_first_month_not_applied = Die Firma hat erst nach dem ersten Monat mehr Zeit verlangt; das zählt nicht.
rule-extension_reasons_not_checked = Ob die Gründe für mehr Zeit tragen, wird nicht geprüft.
rule-id_requested_period_not_running = Die Firma will einen Nachweis, wer Sie sind; bis Sie ihn schicken, läuft keine Frist.
rule-id_requested_new_month_from_proof = Ab dem Tag Ihres Nachweises zählt ein voller neuer Monat.
rule-id_request_effect_on_period_is_unsettled = Wie eine Ausweis-Anforderung die Frist beeinflusst, ist rechtlich nicht geklärt; Setaright rechnet vorsichtig.
rule-clarification_waiting_for_your_answer = Das Unternehmen wartet auf Ihre Antwort. Die gezeigte Frist geht davon aus, dass die Frist weiterläuft; ob eine Rückfrage sie anhält, ist nicht geklärt.
rule-clarification_date_shown_both_ways = Ob eine Rückfrage die Frist angehalten hat, ist rechtlich nicht geklärt; deshalb stehen beide Daten da: das erste, wenn die Frist weitergelaufen ist, das zweite, wenn sie bis zu Ihrer Antwort angehalten hat. Als überfällig gilt die Anfrage erst nach dem späteren.
history-due-paused = Frist, wenn die Frist angehalten hat
rule-clarification_requested_effect_on_period_not_modelled = Eine Rückfrage kann die Frist beeinflussen; Setaright rechnet das nicht ein.

## Texts the engine reports as fixed kinds (A0c)

note-webform = Laut Eintrag nimmt die Firma Anfragen über ihr Webformular an.
note-webform-at = Laut Eintrag nimmt die Firma Anfragen über ihr Webformular an: { $url }
note-other-medium = Laut Eintrag möchte die Firma Anfragen per { $medium }, nicht per E-Mail.
medium-letter = Brief
medium-fax = Fax
note-id-document = Laut Eintrag verlangt diese Firma bei jeder Anfrage einen Ausweis.
note-wants = Laut Eintrag braucht die Firma zu Ihrer Identifizierung: { $list }.
note-optional = { $item } (freiwillig)
note-special-text = Der Eintrag nennt einen besonderen Anfragetext des Projekts Datenanfragen.de ({ $names }). Setaright hat diesen Text nicht; der Brief ist der allgemeine, der sich auf die DSGVO stützt.
note-comment = Hinweis im Eintrag: { $comment }
note-scraped = Qualität des Eintrags: maschinell gesammelt, von keinem Menschen geprüft.
note-imported = Qualität des Eintrags: aus einem anderen Datensatz übernommen.
note-from-list = Aus der Liste: { $source }. Von Setaright nicht geprüft.

address-from-directory = Firmenverzeichnis, Eintrag „{ $slug }“
address-from-directory-source = Firmenverzeichnis, Eintrag „{ $slug }“ ({ $source })
address-from-typed = von Ihnen eingegeben
address-from-request = die Adresse, an die die Anfrage ging
address-from-reply = Absender der Antwort Nr. { $number }

text-built-in = Mitgelieferter Text, { $kind }, { $language }
text-own = Ihr eigener Text, { $kind }, { $language }
text-edited = { $name }, von Ihnen geändert
letter-language-de = Deutsch
letter-language-en = Englisch
letter-language-cs = Tschechisch
letter-language-el = Griechisch
letter-language-es = Spanisch
letter-language-fr = Französisch
letter-language-hr = Kroatisch
letter-language-it = Italienisch
letter-language-nl = Niederländisch
letter-language-pt = Portugiesisch
letter-language-ro = Rumänisch
letter-language-sv = Schwedisch

mail-problem-unreachable = Der Server war nicht erreichbar. Stimmen Servername und Port, und ist der Computer online?
mail-problem-tls = Die verschlüsselte Verbindung kam nicht zustande.
mail-problem-login = Der Anbieter hat die Anmeldung abgelehnt: Passwort falsch, IMAP ausgeschaltet oder ein App-Passwort nötig.
mail-problem-sending = Lesen klappt, aber der Server zum Senden hat die Anmeldung abgelehnt.
mail-problem-no-password = Für dieses Postfach ist kein Passwort im Passwortspeicher. Bitte das Postfach entfernen und neu hinzufügen.
mail-problem-no-store = Auf diesem Computer ist kein Passwortspeicher erreichbar (unter Linux etwa GNOME-Schlüsselbund oder KWallet). Ohne ihn kann Setaright kein Passwort und keinen Anmeldeschlüssel aufbewahren oder lesen.
mail-problem-other = Die Prüfung des Postfachs ist fehlgeschlagen.
mail-problem-detail = Technische Angabe: { $detail }
provider-unknown = Setaright kennt die Servernamen dieses Anbieters nicht. Bitte unter „IMAP / SMTP“ eintragen.

provider-hint-gmx = Schalten Sie zuerst in den GMX-Einstellungen den Zugriff per POP3/IMAP ein. GMX schaltet ihn nach langer Nichtnutzung wieder aus.
provider-hint-webde = Schalten Sie zuerst in den WEB.DE-Einstellungen den Zugriff per POP3/IMAP ein. WEB.DE schaltet ihn nach langer Nichtnutzung wieder aus.
provider-hint-gmail = IMAP ist immer an. Mit Passwort geht es nur mit Bestätigung in zwei Schritten und einem App-Passwort; Google rät von App-Passwörtern ab.
provider-hint-icloud = Erstellen Sie für Ihren Apple Account ein app-spezifisches Passwort und verwenden Sie es hier.
provider-hint-t-online = Mailprogramme brauchen das eigene „Passwort für E-Mail-Programme“, das Sie im Telekom Kundencenter festlegen.
provider-hint-mailbox = Benutzername ist die Hauptadresse. Mit Zwei-Faktor-Anmeldung ist ein Anwendungspasswort nötig.
provider-hint-posteo = Benutzername ist die volle Posteo-Adresse. Erstellen Sie ein App-Passwort und verwenden Sie es für beide Server.
provider-hint-microsoft = Microsoft nimmt seit 16. September 2024 keine Passwörter von Mailprogrammen mehr an. Nutzen Sie „Im Browser anmelden“: Sie melden sich auf der Seite von Microsoft an. Vorher in Outlook.com unter Einstellungen, E-Mail, Weiterleitung und IMAP „Geräten und Apps die Verwendung von IMAP erlauben“ einschalten.
provider-hint-yahoo = Erstellen Sie in den Sicherheitseinstellungen Ihres Yahoo- oder AOL-Kontos ein App-Passwort und verwenden Sie es hier.
provider-hint-orange = Angeblich: in den Sicherheitseinstellungen des Kontos den POP/IMAP-Zugriff einschalten (womöglich nur im eigenen Livebox-Netz) und das Passwort für fremde Mailprogramme erstellen.
provider-hint-libero = Mit Anmeldung in zwei Schritten braucht Libero ein app-spezifisches Passwort („Password Sicura specifica per app“). Angeblich ist IMAP bei kostenlosen Konten teils eingeschränkt.
provider-hint-wp = Angeblich: IMAP unter Opcje > IMAP/POP einschalten; mit Anmeldung in zwei Schritten das Passwort für Mailprogramme verwenden.
provider-hint-onet = Angeblich: IMAP unter Ustawienia > Konto einschalten; mit Anmeldung in zwei Schritten ein App-Passwort verwenden.
provider-hint-interia = Angeblich: „korzystam z programu pocztowego“ auf TAK stellen. Mit Anmeldung in zwei Schritten sollen Mailprogramme ganz gesperrt sein.
provider-hint-seznam = Mit Anmeldung in zwei Schritten braucht Seznam ein eigenes Zugangspasswort für Mailprogramme. Die Anmeldung im Browser gibt es bei Seznam, in Setaright noch nicht.
provider-hint-tuta = Tuta lässt kein Mailprogramm ins Postfach. Wählen Sie „Keine Verbindung“: Setaright bereitet jeden Brief vor, und Sie senden ihn aus Tuta.
provider-hint-proton = Proton lässt Mailprogramme nur über Proton Bridge in bezahlten Tarifen herein. Ohne Bridge „Keine Verbindung“ wählen.

## Was die Maschine ablehnt, in Ihren Worten (A0c).
problem-other = Das hat nicht geklappt.
problem-detail-not-yours = Diese Angabe gehört nicht zu Ihren Angaben oder steht ohnehin in jeder Anfrage.
problem-already-sent = Diese Anfrage wurde schon gesendet und lässt sich nicht mehr ändern.
problem-saved-for-mail-program = Diese Anfrage wurde schon für Ihr Mailprogramm gespeichert und lässt sich nicht mehr ändern. Legen Sie einen neuen Entwurf an.
problem-details-requests-only = Angaben lassen sich nur bei Auskunfts- und Löschanfragen auswählen.
problem-draft-edited = Dieser Brief passt nicht mehr zu seinem Text: Er wurde geändert, oder der Text oder Ihre Angaben haben sich seitdem geändert. Legen Sie einen neuen Entwurf an, um Angaben auszuwählen.
problem-answer-gap = Im Brief steht noch die markierte Lücke. Schreiben Sie dort zuerst Ihre Antwort hinein; dann lässt er sich senden.
problem-no-details-place = Ihr eigener Brieftext hat keine Stelle für weitere Angaben. Setzen Sie { "{{details}}" } in eine eigene Zeile, wo die Angaben stehen sollen.
problem-letter-needs-name = Für die Anfrage fehlt Ihr Name. Tragen Sie ihn unter „Ihre Angaben“ ein.
problem-letter-needs-address = Für die Anfrage fehlt Ihre Anschrift. Tragen Sie sie unter „Ihre Angaben“ ein.
problem-letter-needs-company = Für die Anfrage fehlt der Name der Firma.
problem-empty = Bitte zuerst etwas eintragen.
problem-detail-kind = Diese Art von Angabe kennt Setaright nicht.
problem-not-email = „{ $value }“ ist keine E-Mail-Adresse.
problem-detail-exists = „{ $value }“ ist schon eingetragen.
problem-directory-empty = Das Firmenverzeichnis ist leer. Laden Sie es unter „Firmen“.
problem-record-no-email = Für { $company } steht weder eine E-Mail- noch eine Postadresse im Verzeichnis; Setaright kann ihr nicht schreiben. Es wurde nichts entworfen.
problem-publisher-http = Datenanfragen.de hat mit dem Fehler HTTP { $code } geantwortet. Es wurde nichts geändert.
problem-directory-shrank = Der neue Stand hat nur { $new } Firmen statt bisher { $now }. Das sieht fehlerhaft aus, deshalb wurde nichts geändert.
problem-directory-unreadable = Der veröffentlichte Stand des Verzeichnisses ließ sich nicht lesen. Es wurde nichts geändert.
problem-not-overdue = Diese Anfrage ist noch nicht überfällig. Eine Erinnerung gibt es erst, wenn die Frist abgelaufen ist.
problem-no-connection = Das Postfach { $account } hat keine Verbindung; Setaright kann daraus nicht senden. Senden Sie den Brief aus Ihrem eigenen Mailprogramm.
directory-problem = Das Verzeichnis ließ sich nicht laden. Ist der Computer online?

## Lokale KI in der App (A6).
ai-read = { $count ->
        [one] Die lokale KI hat eine Antwort gelesen, die die festen Regeln offen ließen.
       *[other] Die lokale KI hat { $count } Antworten gelesen, die die festen Regeln offen ließen.
    } Ihre Vorschläge gelten erst, wenn Sie sie annehmen.
ai-no-model = Die lokale KI ist an, aber es ist kein Modell eingerichtet (Einstellungen). Was die festen Regeln offen ließen, wartet ohne Vorschlag auf Sie.
ai-not-started = Die lokale KI ließ sich nicht starten. Was die festen Regeln offen ließen, wartet ohne Vorschlag auf Sie.
ai-model-ready = Modell: { $file } ({ $size } GB), auf diesem Computer. Es wird nur gestartet, wenn eine Antwort es braucht, und danach wieder beendet.
ai-model-missing = Noch kein Modell eingerichtet. Laden Sie eines mit einem Klick, oder tragen Sie den Pfad zu einer Modelldatei (.gguf) ein.
ai-no-runner = Das Programm llama.cpp („llama-server“) wurde auf diesem Computer nicht gefunden.
ai-engine-packed = KI-Programm: llama.cpp { $version }, in die App eingebaut.
ai-engine-other = KI-Programm: llama.cpp { $version }, aus { $path }.
ai-model-no-file = Unter { $path } liegt keine Datei.
ai-model-path = Modelldatei (.gguf)
ai-model-save = Speichern

## Firmenhinweise beim Brief (A9).
letter-record-notes = Was das Firmenverzeichnis sagt
letter-record-notes-hint = Nur zur Information: Setaright ändert deshalb nichts an der Anfrage.

## Servereinstellungen aus der Datenbank von Thunderbird (M6).
mailbox-checked-ispdb = Verbunden. Lesen und Senden funktionieren; im Postfach wurde nichts verändert. Die Servereinstellungen stammen aus der Datenbank von Thunderbird ({ $provider }); die Anmeldung eben hat sie bestätigt.
mailbox-ispdb-unchecked = Die Servereinstellungen stammen aus der Datenbank von Thunderbird ({ $provider }) und sind von Setaright nicht geprüft. Unter „IMAP / SMTP“ können Sie andere eintragen.

## Anmeldung im Browser in der App (M1).
signin-button = Im Browser anmelden
signin-microsoft = Mit Outlook.com / Hotmail anmelden
signin-google = Mit Gmail anmelden
signin-no-address = Der Anbieter hat nicht gesagt, mit welcher Adresse Sie sich angemeldet haben. Es wurde nichts gespeichert. Geben Sie die Adresse oben ein und melden Sie sich noch einmal an.
signin-other-address = Sie haben sich als { $signed } angemeldet, oben steht aber { $typed }. Es wurde nichts gespeichert. Leeren Sie das Feld oder geben Sie die Adresse ein, mit der Sie sich angemeldet haben.
signin-waiting = Warte auf die Anmeldung im Browser …
signin-note = Für Outlook.com, Hotmail, Live und Gmail: Sie melden sich auf der Seite des Anbieters an. Setaright sieht Ihr Passwort nie; im Passwortspeicher liegt nur ein Anmeldeschlüssel, den Sie beim Anbieter jederzeit zurückziehen können.
signin-not-offered = Für { $email } gibt es in Setaright keine Anmeldung im Browser. Nutzen Sie Passwort oder App-Passwort.
signin-not-registered = Die Anmeldung bei { $provider } kommt, sobald Setaright dort als App eingetragen ist. Bis dahin „Keine Verbindung“ wählen und Briefe aus Ihrem Mailprogramm senden.
signin-failed = Die Anmeldung im Browser hat nicht geklappt. Es wurde nichts gespeichert.
signin-no-refresh = Der Anbieter hat keinen dauerhaften Anmeldeschlüssel gegeben. Es wurde nichts gespeichert.
mailbox-signed-in = Angemeldet ({ $provider }). Lesen und Senden funktionieren; im Postfach wurde nichts verändert. Ihr Passwort hat Setaright nie gesehen.
problem-signin-timeout = Die Anmeldung im Browser wurde nicht innerhalb von 5 Minuten abgeschlossen. Es wurde nichts gespeichert.
problem-signin-mismatch = Die Antwort aus dem Browser gehörte nicht zu dieser Anmeldung. Es wurde nichts gespeichert.
problem-signin-refused = Der Anbieter hat die Anmeldung abgelehnt ({ $code }). Es wurde nichts gespeichert.

## Modell laden, nur auf Klick (A6).
ai-download = Modell laden: { $name } ({ $size } GB)
ai-download-licence = Gemma 4 von Google DeepMind, Lizenz Apache 2.0. Geladen wird nur, wenn Sie klicken, direkt von Hugging Face; die Datei wird vor der Nutzung geprüft. Hugging Face sieht dabei nur die Adresse dieses Computers.
ai-download-progress = { $done } von { $total } GB geladen
ai-download-cancel = Anhalten
ai-download-cancelled = Angehalten. Beim nächsten Klick geht es dort weiter.
ai-download-done = Modell geladen und geprüft. Die lokale KI ist bereit.
ai-download-failed = Das Modell ließ sich nicht laden.
ai-download-running = Es wird gerade ein Modell geladen.
ai-model-delete = Modelldatei löschen ({ $size } GB)
ai-model-deleted = Modelldatei gelöscht.

## Brief selbst ändern.
letter-edit = Text ändern
letter-edit-save = Änderungen speichern
letter-edit-cancel = Abbrechen
letter-edit-note = Sie ändern nur diese eine Anfrage; der mitgelieferte Text bleibt, wie er ist. Danach lesen Sie die ganze Anfrage noch einmal, bevor sie gesendet werden kann.
letter-edit-subject = Betreff
letter-edited = Anfrage geändert. Bitte lesen Sie sie noch einmal ganz.
problem-subject-empty = Die Anfrage braucht einen Betreff.
problem-body-empty = Die Anfrage braucht einen Text unter dem Betreff.
problem-placeholder = In der Anfrage stehen noch Platzhalter mit {"{{"}. Schreiben Sie die Angaben aus.
problem-too-long = Die Anfrage ist zu lang.

## Eigene Brieftexte.
settings-letter-texts = Anfragetexte
own-texts-intro = Sie können jeden mitgelieferten Brieftext durch Ihren eigenen ersetzen. Er gilt für alle neuen Briefe dieser Art; schon entworfene Briefe bleiben, wie sie sind. Die Platzhalter füllt Setaright beim Entwerfen aus.
own-text-tag = eigener Text
built-in-text-tag = mitgeliefert
own-text-edit = Bearbeiten
own-text-placeholders = Platzhalter, die dieser Brief füllen kann:
own-text-save = Als eigenen Text speichern
own-text-reset-button = Mitgelieferten Text wieder verwenden
own-text-saved = Eigener Text gespeichert. Neue Briefe dieser Art verwenden ihn.
own-text-reset = Der mitgelieferte Text wird wieder verwendet.
own-text-note-name = Hinweis: Der Text verwendet {"{{name}}"} nicht und sagt deshalb nicht, wer Sie sind.
own-text-note-details = Hinweis: Der Text verwendet {"{{details}}"} nicht; Angaben, die Sie für einen Brief auswählen (etwa eine alte E-Mail-Adresse), können nicht hinein.
own-text-note-request-date = Hinweis: Die Erinnerung verwendet {"{{request_date}}"} nicht und sagt deshalb nicht, welche Anfrage sie meint.
problem-unclosed = Im Text steht {"{{"} ohne schließendes {"}}"}.
problem-unknown-placeholder = { $name } ist kein Platzhalter, den dieser Brief füllen kann.
check-mail-running = Die Postfächer werden gerade gelesen. Einen Moment, dann geht es wieder.

## Verschlüsselung und Wiederherstellungsschlüssel.
recovery-title = Ihr Wiederherstellungsschlüssel
recovery-intro = Ihre Daten in Setaright sind verschlüsselt. Der Schlüssel liegt im Passwortspeicher dieses Computers, Sie geben also nie ein Passwort ein. Schreiben Sie diese 24 Wörter auf Papier und bewahren Sie sie sicher auf: Mit ihnen öffnen Sie Ihre Daten wieder, wenn der Passwortspeicher verloren geht oder Sie den Computer wechseln.
recovery-warning = Ohne den Passwortspeicher und ohne diese Wörter sind Ihre Daten nicht mehr lesbar. Niemand kann sie dann wiederherstellen, auch wir nicht. Die Originale Ihrer Briefe und Antworten bleiben in Ihrem Postfach.
recovery-confirm-check = Ich habe die 24 Wörter aufgeschrieben.
recovery-continue = Weiter
restore-title = Daten entsperren
restore-intro = Ihre Daten sind verschlüsselt, aber der Schlüssel ist nicht im Passwortspeicher dieses Computers, etwa nach einem Wechsel des Computers. Geben Sie Ihre 24 Wörter ein, getrennt durch Leerzeichen.
restore-button = Entsperren
restore-done = Entsperrt. Der Schlüssel liegt wieder im Passwortspeicher dieses Computers.
problem-recovery-invalid = Das sind nicht 24 gültige Wiederherstellungswörter. Bitte prüfen Sie jedes Wort.
problem-recovery-wrong = Diese Wörter öffnen diese Daten nicht. Gehören sie vielleicht zu einer anderen Einrichtung?

## Gespeicherte Antworten löschen.
reply-delete = Diese Antwort löschen
reply-delete-confirm = Wirklich löschen? Setaright vergisst diese Antwort und ihre Einordnung. Das Original bleibt in Ihrem Postfach.
reply-delete-yes = Ja, löschen
reply-delete-no = Abbrechen
reply-deleted = Antwort gelöscht. Das Original ist weiter in Ihrem Postfach.
settings-stored-replies = Gespeicherte Antworten
replies-delete-all = Alle gespeicherten Antworten löschen
replies-delete-all-confirm = Wirklich alle löschen? Setaright vergisst alle Antworten und ihre Einordnungen; Ihre Anfragen, Briefe und Fristen bleiben. Die Originale bleiben in Ihren Postfächern.
replies-deleted-all = { $count ->
        [0] Es waren keine Antworten gespeichert.
        [one] Eine Antwort gelöscht.
       *[other] { $count } Antworten gelöscht.
    } Die Originale sind weiter in Ihren Postfächern.
replies-keep-note = Setaright löscht nichts von selbst. Antworten bleiben gespeichert, bis Sie sie löschen.
search-all-countries = Auch Firmen aus anderen Ländern zeigen

## Zwei weitere feste Einordnungen (L3, 12. Nov. 2026).
label-undeliverable = Nicht zugestellt
label-undeliverable-desc = Ein Mailserver meldet, dass die Anfrage nicht zugestellt werden konnte. Die Firma hat sie womöglich nie erhalten.
label-portal_requested = Verweist auf Formular oder Portal
label-portal_requested-desc = Die Firma bittet, die Anfrage über ein Web-Formular, ein Portal oder einen anderen Weg zu stellen.
rule-undeliverable_period_not_running = Die Anfrage wurde nicht zugestellt: Es läuft keine Frist, bis Sie sie erneut senden.
rule-portal_requested_does_not_move_the_date = Der Verweis auf ein Formular oder Portal ändert die Frist nicht.
status-undeliverable = Nicht zugestellt
extra-title = Weitere Firmenlisten
extra-intro = Listen mit Datenschutz-Kontakten für andere Länder, aus öffentlichen Quellen. Eine Liste wird erst auf Ihren Klick geladen, direkt von dort, wo sie veröffentlicht ist, und bleibt auf diesem Computer. Setaright hat ihre Einträge nicht geprüft; hat das Hauptverzeichnis die Firma, gilt dessen Eintrag.
extra-cnil-name = Frankreich: Stellen mit Datenschutzbeauftragten (CNIL)
extra-cnil-about = Etwa 34 MB. Behalten werden nur Adressen einer Funktion wie dpo@; Adressen, die eine Person nennen könnten, und Telefonnummern bleiben weg.
extra-mddr-name = Niederlande: My Data Done Right
extra-mddr-about = Etwa 2 MB, in kleinen Teilen geladen. Teilweise veraltet.
extra-load = Laden
extra-reload = Neu laden
extra-remove = Entfernen
extra-loading = Wird geladen … das kann eine Minute dauern.
extra-have = Einträge: { $count }. Quelle: { $source }
extra-loaded = Fertig. Übernommene Einträge: { $count }.
extra-removed = Die Liste wurde von diesem Computer entfernt.
notices-title = Open-Source-Hinweise
notices-intro = Setaright ist mit Open-Source-Software gebaut und nutzt offene Daten. Hier stehen ihre Namen und Lizenzen.
notices-show = Anzeigen
rule-three_months_dsg_ekd = Drei Monate ab dem Tag, an dem Ihr Brief ankam (§ 16 Abs. 3 DSG-EKD, Datenschutzgesetz der Evangelischen Kirche).
rule-extension_not_applied_dsg_ekd = Mehr Zeit nach dem Kirchengesetz wird nicht berechnet: Das Datum bleibt, wie es ist.
extra-maybe-newer = data.gouv.fr erneuert diese Liste jeden Monat; es gibt vielleicht eine neuere Fassung. Laden Sie sie neu, um sie zu bekommen.
about-title = Über Setaright
about-free = Setaright ist kostenlos und quelloffen. Wenn es Ihnen hilft, können Sie die Arbeit daran unterstützen.
about-support = Projekt unterstützen

## Redesigned screens.
nav-home = Start
ask-company = + Firma anfragen
ask-by-name = Firma nach Namen suchen
ask-title = Eine Firma anfragen
ask-intro = Suchen Sie nach dem Namen, oder
back-home = ← Start
choose-address = Adresse wählen
connect-title = Welche Firmen haben Ihre Daten?
connect-intro = Verbinden Sie das Postfach, das Sie für Einkäufe und Konten nutzen. Setaright zeigt die Firmen, die Ihnen schreiben. Sie entscheiden, wer eine Anfrage bekommt.
connect-privacy = Gelesen werden nur Absender und Datum jeder Nachricht, nie der Text. Alles bleibt auf diesem Computer. Bei Outlook.com und Gmail melden Sie sich auf deren eigener Seite an; Setaright sieht Ihr Passwort nie.
connect-skip = Überspringen: Ich suche Firmen selbst
country-home-question = Wo wohnen Sie?
country-others = Weitere Länder, in denen Sie einkaufen oder Konten haben
find-in-mailbox = aus den Firmen in Ihrem Postfach wählen
found-heading = { $count ->
    [one] 1 Firma schreibt Ihnen
   *[other] { $count } Firmen schreiben Ihnen
}
found-scanning-note = Nur Absender und Datum. Das dauert etwa eine Minute.
found-show-all = { $count } weitere zeigen
found-tick = Haken Sie an, wen Sie fragen möchten. Noch wird nichts gesendet.
found-wrote = { $count ->
    [one] zuletzt am { $date } · 1 Nachricht
   *[other] zuletzt am { $date } · { $count } Nachrichten
}
goes-to = Geht an { $address }
helper-title = Antworthilfe
helper-use = Antworthilfe verwenden
helper-settings-intro = Die Antworthilfe liest Antworten von Firmen auf diesem Computer und schlägt vor, was sie bedeuten. Sie bestätigen immer selbst. Keine E-Mail verlässt diesen Computer.
helper-offer-title = Ihre erste Antwort ist da
helper-offer-text = Eine Antworthilfe kann Antworten von Firmen lesen und sagen, was sie bedeuten. Sie läuft auf diesem Computer, keine E-Mail verlässt ihn. Ein Download von etwa 3 GB.
helper-by-hand = Ich ordne selbst ein
helper-download = Antworthilfe laden
helper-downloading = Antworthilfe wird geladen …
home-empty-title = Noch keine Anfragen
home-empty-intro = Finden Sie die Firmen, die Ihnen schreiben, oder fragen Sie eine nach Namen an.
home-tab-all = Alle
home-tab-needs = Für Sie
home-tab-wait = Wartet
home-tab-done = Erledigt
later = Später
letter-included = Was mitgeht
looks-like = Das sieht aus nach
something-else = Nein, etwas anderes
what-does-it-say = Was sagt diese Antwort?
mailbox-other = Anderes Postfach (GMX, web.de, Posteo …)
no-email-has-post = Für diese Firma ist keine E-Mail-Adresse hinterlegt. Geben Sie eine ein oder schicken Sie einen Brief per Post.
no-reply-warning = Das sieht nach einer No-Reply-Adresse aus. Was Sie dorthin senden, liest womöglich niemand.
prepare-requests = { $count ->
    [one] 1 Anfrage vorbereiten
   *[other] { $count } Anfragen vorbereiten
}
privacy-policy-tip = Tipp: Die Datenschutzerklärung der Firma nennt meist die richtige Adresse.
request-kept = Als Entwurf behalten. Sie finden ihn auf der Startseite.
request-n-of = Anfrage { $n } von { $total }
request-skip = Überspringen
search-label = Name der Firma
sender-choice = { $count ->
    [one] { $address } · 1 Nachricht
   *[other] { $address } · { $count } Nachrichten
}
senders-found = In Ihrem Postfach gefunden. Zum Übernehmen antippen:
settings-more = Weiteres
setup-step-of = Schritt { $step } von { $steps }
typed-example = z. B. datenschutz@firma.example
typed-label = Anfrage an diese E-Mail-Adresse senden
welcome-title = Holen Sie sich Ihre Daten zurück
welcome-intro = Setaright fragt Firmen, was sie über Sie wissen, oder fordert sie auf, es zu löschen, und behält ihre Antworten im Blick. Es läuft nur auf diesem Computer.
who-title = Wer fragt an?
who-intro = Firmen brauchen Ihren Namen und Ihre Anschrift, um Sie in ihren Daten zu finden. Sie geben das einmal ein; es bleibt auf diesem Computer.
who-name = Vollständiger Name
who-street = Straße und Hausnummer
who-postcode = Postleitzahl
who-town = Ort
who-needed = Bitte Name, Straße und Ort ausfüllen.
who-continue = Anfragen zeigen
who-optional = Freiwillig: Firmen helfen, Sie zu finden
who-optional-note = Das kommt in jede neue Anfrage, damit eine Firma auch ältere Einträge findet. Sie können es bei jeder Anfrage abwählen.
who-former = Eine frühere Anschrift
who-former-example = z. B. Altstraße 5, 54321 Altstadt
who-former-note = frühere Anschrift
who-other = Eine andere E-Mail-Adresse, die Sie genutzt haben
who-other-example = z. B. erika1987@hotmail.de
write-by-post = Stattdessen Brief per Post
write-to-address = Anfrage an diese Adresse schreiben
who-now = Ihr Name und Ihre aktuelle Anschrift
who-save = Speichern und Anfragen prüfen
who-missing = Bitte ausfüllen.
who-email-bad = Das ist keine E-Mail-Adresse.
who-remove = Entfernen
who-other-addresses = Frühere Anschriften
who-add-address = Frühere Anschrift hinzufügen
who-other-emails = Andere E-Mail-Adressen, die Sie genutzt haben
who-add-email = E-Mail-Adresse hinzufügen
home-find-button = Firmen in meinem Postfach finden
draft-delete = Diese Anfrage löschen
draft-delete-confirm = Zum Löschen noch einmal klicken
draft-delete-note = Sie wurde nie gesendet, die Firma erfährt also nichts.
draft-deleted = Anfrage gelöscht.
draft-delete-sent = Eine gesendete Anfrage bleibt festgehalten und lässt sich nicht löschen.
address-from-directory-short = Aus dem Verzeichnis { $source }
request-next-running = Das Unternehmen hat bis { $date } Zeit zu antworten. Kommt die Antwort, zeigt Setaright sie hier.
request-next-reply = Eine Antwort ist da. Lesen Sie sie und bestätigen Sie, was sie sagt.
request-next-overdue = Die Frist ist ohne vollständige Antwort abgelaufen. Üblich ist jetzt eine Erinnerung.
request-next-waiting = Das Unternehmen braucht vor der Antwort etwas von Ihnen. Lesen Sie seine letzte Antwort.
request-next-question = Das Unternehmen hat Ihnen eine Rückfrage gestellt. Entwerfen Sie Ihre Antwort, schreiben Sie sie in die markierte Lücke, prüfen Sie sie und senden Sie sie ab. Solange Sie nicht antworten, kann Setaright nicht sagen, ob die Frist des Unternehmens läuft.
request-next-closed = Diese Anfrage ist abgeschlossen. Es ist nichts mehr zu tun.
reply-to-request = Zur Anfrage
provider-guide-title = Bevor Sie { $provider } verbinden
provider-guide-empty = Geben Sie oben Ihre E-Mail-Adresse ein. Setaright zeigt dann, was Sie bei Ihrem Anbieter zuerst einschalten müssen.
provider-steps-gmx =
    Melden Sie sich am Computer bei gmx.net an. Klicken Sie auf den Kreis mit Ihren Initialen, dann auf „E-Mail-Einstellungen“.
    Öffnen Sie unter „E-Mail empfangen“ den Punkt „POP3/IMAP“ und schalten Sie „POP3- und IMAP-Zugriff erlauben“ ein.
    Mit Zwei-Faktor-Anmeldung: Legen Sie unter „Account verwalten“, „Login & Sicherheit“, „App-Passwörter“ ein App-Passwort an und geben Sie es unten statt Ihres GMX-Passworts ein.
    GMX schaltet den Zugriff nach langer Nichtnutzung wieder aus. Kann Setaright sich später nicht verbinden, schalten Sie ihn wieder ein.
provider-steps-webde =
    Melden Sie sich am Computer bei web.de an. Klicken Sie auf den Kreis mit Ihren Initialen, dann auf „E-Mail-Einstellungen“.
    Öffnen Sie unter „E-Mail empfangen“ den Punkt „POP3/IMAP“ und schalten Sie „POP3- und IMAP-Zugriff erlauben“ ein.
    Mit Zwei-Faktor-Anmeldung: Legen Sie unter „Account verwalten“, „Login & Sicherheit“, „App-Passwörter“ ein App-Passwort an und geben Sie es unten statt Ihres WEB.DE-Passworts ein.
    WEB.DE schaltet den Zugriff nach langer Nichtnutzung wieder aus. Kann Setaright sich später nicht verbinden, schalten Sie ihn wieder ein.
provider-steps-gmail =
    Am einfachsten: Nutzen Sie oben die Gmail-Schaltfläche. Dann brauchen Sie hier kein Passwort.
    Für ein Passwort stattdessen: Schalten Sie in Ihrem Google-Konto die Bestätigung in zwei Schritten ein.
    Erstellen Sie unter myaccount.google.com/apppasswords ein App-Passwort und geben Sie es unten ein.
provider-steps-icloud =
    Melden Sie sich bei account.apple.com an. Die Zwei-Faktor-Authentifizierung muss eingeschaltet sein.
    Wählen Sie unter „Anmeldung und Sicherheit“ den Punkt „App-spezifische Passwörter“ und erstellen Sie eines.
    Geben Sie dieses Passwort unten ein, nicht das Passwort Ihres Apple Accounts.
provider-steps-mailbox =
    Klicken Sie in mailbox.org auf das Zahnrad, dann „Alle Einstellungen“, „Sicherheit“, „E-Mail-App-Passwörter“.
    Erstellen Sie ein Passwort für IMAP und SMTP und geben Sie es unten ein. Mit Zwei-Faktor-Anmeldung ist es nötig, sonst geht auch Ihr normales Passwort.
provider-steps-t-online =
    Melden Sie sich im Telekom Kundencenter an. Öffnen Sie „Profil verwalten“, „Login-Daten“, „Weitere Passwörter“.
    Legen Sie dort das „Passwort für E-Mail-Programme“ fest. Es sollte nicht dasselbe sein wie Ihr Telekom Login-Passwort. Geben Sie es unten ein.
    Im Ausland lässt die Telekom Empfang und Versand nur in der eigenen Mail App oder im E-Mail Center zu. Auf Reisen kann sich Setaright daher womöglich nicht verbinden.
provider-steps-posteo =
    Öffnen Sie im Webmail von Posteo die Einstellungen, dann „Mein Konto“, „Passwort und Sicherheit“.
    Erstellen Sie unter „App-Passwörter“ ein Passwort und bestätigen Sie mit Ihrem Posteo-Passwort. Kopieren Sie es gleich: Posteo zeigt es nur einmal.
    Geben Sie es unten ein. Ist der zusätzliche Postfachschutz eingeschaltet, brauchen Sie es; sonst geht auch Ihr normales Posteo-Passwort.
provider-steps-yahoo =
    Öffnen Sie die Sicherheitsseite Ihres Yahoo-Kontos: login.yahoo.com/account/security.
    Wählen Sie unter „External connections“ den Punkt „Create app password“, geben Sie einen Namen ein und erzeugen Sie es.
    Geben Sie dieses Passwort unten ein.

suggest-button = Antworten vorschlagen
suggest-intro = Der Helfer auf diesem Computer kann Antworten auf die Frage der Firma vorschlagen. Sie wählen eine aus und können sie noch ändern. Es wird nichts gesendet.
suggest-working = Der Helfer liest die Frage. Das kann eine Minute dauern.
suggest-pick = Diese Antwort verwenden
suggest-not-possible = Antworten lassen sich nur für eine noch nicht gesendete Antwort auf die Frage einer Firma vorschlagen.
suggest-no-helper = Der Antwort-Helfer ist nicht eingeschaltet. Schalten Sie ihn in den Einstellungen ein, um Antworten vorgeschlagen zu bekommen, oder schreiben Sie die Antwort selbst.
suggest-failed = Der Helfer konnte diesmal keine Antwort vorschlagen. Bitte schreiben Sie sie selbst.
