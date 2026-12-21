# Machine-translated from en.ftl on 12 November 2026; not yet reviewed by a native speaker.
# Setaright, Latvian. Message IDs are shared by all languages.

app-name = Setaright

## The nine fixed labels for a company's reply, with one line each.
label-auto_reply = Automātiska atbilde
label-auto_reply-desc = Paziņojums par prombūtni vai automātisks saņemšanas apstiprinājums.
label-acknowledged = Saņemšana apstiprināta
label-acknowledged-desc = Uzņēmums ir saņēmis pieprasījumu, vairāk nekā tas.
label-id_requested = Pieprasīta identitāte
label-id_requested-desc = Uzņēmums vēlas pierādījumu, kas Jūs esat.
label-clarification_requested = Pretjautājums
label-clarification_requested-desc = Uzņēmumam no Jums vajadzīga kāda informācija.
label-extension_claimed = Pieprasīts papildu laiks
label-extension_claimed-desc = Uzņēmums pagarina termiņu.
label-answered = Atbildēts
label-answered-desc = Uzņēmums ir sniedzis informāciju.
label-refused = Noraidīts
label-refused-desc = Uzņēmums noraida pieprasījumu.
label-deleted = Dzēsts
label-deleted-desc = Uzņēmums apstiprina dzēšanu.
label-unclear = Nav skaidrs
label-unclear-desc = Neder nevienai no iepriekšminētajām.

## Kinds of letter.
kind-access = Piekļuves pieprasījums
kind-erasure = Dzēšanas pieprasījums
kind-reminder = Atgādinājums
kind-id_reply = Atbilde uz identitātes pieprasījumu
kind-clarification_reply = Atbilde uz uzņēmuma jautājumu

## Where a request stands.
due-on = Termiņš: { $date }
overdue-days = { $days ->
    [zero] termiņš nokavēts par { $days } dienām
    [one] termiņš nokavēts par { $days } dienu
   *[other] termiņš nokavēts par { $days } dienām
}
days-left = { $days ->
    [zero] atlikušas { $days } dienas
    [one] atlikusi { $days } diena
   *[other] atlikušas { $days } dienas
}
waiting-for-proof = Gaidām Jūsu identitātes apliecinājumu
closed = Slēgts
overdue-note = “Nokavēts” norāda to, ko saka kalendārs, nevis to, ka uzņēmums būtu pārkāpis likumu.

## Who decided a label.
decided-rules = Noteikumi
decided-model = Vietējais MI
decided-person = Jūs
decided-nobody = Neviens
confirmed-by-you = Jūsu apstiprināts
not-confirmed = nav apstiprināts

## Settings.
setting-local-ai-on = Fiksēti noteikumi un vietējais MI
setting-local-ai-off = Tikai fiksēti noteikumi, bez MI
setting-mail-check-on-request = Tikai tad, kad noklikšķinu uz “Pārbaudīt pastu”
setting-mail-check-every-6-hours = Atverot un ik pēc 6 stundām

## Sending.
send-button = Sūtīt: { $company }
read-all-checkbox = Esmu izlasījis visu pieprasījumu.
nothing-sent = Nekas nav nosūtīts.

## Dates. Months and weekdays by number (1 = January, 1 = Monday).
month-1 = janvāra
month-2 = februāra
month-3 = marta
month-4 = aprīļa
month-5 = maija
month-6 = jūnija
month-7 = jūlija
month-8 = augusta
month-9 = septembra
month-10 = oktobra
month-11 = novembra
month-12 = decembra
month-name-1 = janvāris
month-name-2 = februāris
month-name-3 = marts
month-name-4 = aprīlis
month-name-5 = maijs
month-name-6 = jūnijs
month-name-7 = jūlijs
month-name-8 = augusts
month-name-9 = septembris
month-name-10 = oktobris
month-name-11 = novembris
month-name-12 = decembris
month-short-1 = janv.
month-short-2 = febr.
month-short-3 = marts
month-short-4 = apr.
month-short-5 = maijs
month-short-6 = jūn.
month-short-7 = jūl.
month-short-8 = aug.
month-short-9 = sept.
month-short-10 = okt.
month-short-11 = nov.
month-short-12 = dec.
weekday-1 = pirmdiena
weekday-2 = otrdiena
weekday-3 = trešdiena
weekday-4 = ceturtdiena
weekday-5 = piektdiena
weekday-6 = sestdiena
weekday-7 = svētdiena
date-short = { $day }. { $month }
date-medium = { $year }. gada { $day }. { $month }
date-long = { $weekday }, { $year }. gada { $day }. { $month }

## Navigation and the top bar.
nav-overview = Pārskats
nav-new = Jauns pieprasījums
nav-companies = Uzņēmumi
nav-details = Jūsu dati
nav-settings = Iestatījumi
check-mail = Pārbaudīt pastu
checked-at = Pasts pēdējoreiz pārbaudīts { $time }
checked-never = Pasts vēl nav pārbaudīts
check-mail-done = { $count ->
    [0] Jaunu atbilžu nav.
    [zero] { $count } jaunu atbilžu.
    [one] { $count } jauna atbilde.
   *[other] { $count } jaunas atbildes.
}

## Overview.
overview-title = { $count ->
    [0] Šodien nekam nav vajadzīga Jūsu uzmanība
    [zero] Šodien { $count } lietām vajadzīga Jūsu uzmanība
    [one] Šodien { $count } lietai vajadzīga Jūsu uzmanība
   *[other] Šodien { $count } lietām vajadzīga Jūsu uzmanība
}
todo-reply = { $company } ir atbildējis.
todo-reply-suggest = { $company } ir atbildējis. Vietējais MI iesaka: “{ $label }”.
todo-reply-when = Atbilde no { $date }
todo-reply-action = Izlasīt atbildi
todo-overdue = Uzņēmuma { $company } termiņš beidzās { $date }.
todo-overdue-when = Pēdējā atbilde: { $label }, { $date }
todo-overdue-when-none = Atbildes līdz šim nav
todo-overdue-action = Sagatavot atgādinājumu
todo-answer-action = Sagatavojiet savu atbildi
todo-draft = Jūsu vēstule uzņēmumam { $company } nav nosūtīta.
todo-draft-when = Melnraksts no { $date }
todo-draft-action = Pārbaudīt un nosūtīt
home-action-view = Skatīt
your-requests = Jūsu pieprasījumi
count-open-done = Atvērti { $open }   Pabeigti { $done }
column-company = Uzņēmums
column-status = Statuss
today-marker = šodien
sub-sent = { $kind }, nosūtīts { $date }
sub-draft = { $kind }, melnraksts no { $date }
lane-not-sent = vēl nav nosūtīts
deadline-on = Termiņš { $date }
status-reply-waits = Atbilde gaida Jūs
status-not-sent = Nav nosūtīts
status-answered-on = { $date }, { $who }
legend-running = Termiņš tek
waiting-for-answer = Gaida jūsu atbildi
legend-overdue = Termiņš nokavēts
legend-reply-confirmed = Atbilde, Jūsu apstiprināta
legend-reply-waiting = Atbilde, gaida Jūs
no-requests = Pieprasījumu vēl nav. Sagatavojiet pirmo sadaļā “Jauns pieprasījums”.

## Reply review.
reply-title = Atbilde no uzņēmuma { $company }
reply-meta-from = No
reply-meta-on = Datums
reply-meta-subject = Tēma
label-heading = Etiķete
ai-suggests = Vietējais MI iesaka
suggestion-basis = Pamatojas uz iezīmēto teikumu. Tas neko nenozīmē, kamēr Jūs nepiekrītat.
accept-suggestion = Jā, { $label }
classify-otherwise = Izvēlēties citu etiķeti
confirm-label = Apstiprināt: { $label }
set-label = Piešķirt šo etiķeti
marked-note = Iezīmētais teikums ir tas, uz ko etiķete balstās.
quote-outside = Citāta nav iepriekšējā tekstā; tas ir no tēmas vai galvenes: { $quote }
quote-removed-note = Jūsu pašu vēstule, kas citēta zem atbildes, ir paslēpta.
hidden-text-note = Šī e-pasta vēstule slēpj tekstu, ko pasta programma nerādītu. Tas netika lasīts. Tajā teikts:
no-suggestion-note = Fiksētie noteikumi neatrada skaidru teikumu. Lūdzu, izlasiet atbildi un izvēlieties.
labels-fixed-note = Tikai apstiprinātas etiķetes pārbīda termiņu vai slēdz pieprasījumu. Etiķetes ir fiksēts saraksts; Setaright nedod padomus, kas darāms tālāk.
label-saved = Etiķete saglabāta.
back-to-overview = Pārskats

## Letter.
letter-not-sent = Vēl nav nosūtīts
letter-sent-on = Nosūtīts { $date }
field-to = Kam
field-from = No
field-subject = Tēma
field-address-from = Sūtītāja adrese
field-text = Vēstules teksts
letter-whole = Iepriekšējais teksts ir viss ziņojums. Vēstules tekstā ir ievietots tikai Jūsu vārds, adrese, uzņēmums, datumi un Jūsu atzīmētie dati; Setaright neraksta un nemaina teikumus.
letter-details-title = Šie dati tiek iekļauti vēstulē
letter-details-always = Jūsu vārds un pašreizējā adrese tajā ir vienmēr.
letter-details-minimal = Tikai tik daudz, cik uzņēmumam vajag, lai Jūs atrastu. Ko neatzīmējat, to uzņēmums neuzzina.
letter-details-none = Citi dati nav saglabāti. Sadaļā “Jūsu dati” varat pievienot vecas e-pasta adreses un bijušās adreses.
letter-details-sender = adrese, no kuras šī vēstule tiek sūtīta
letter-details-updated = Vēstule ir mainījusies. Lūdzu, izlasiet to vēlreiz pilnībā.
goes-via = Tā tiek sūtīta no Jūsu pastkastes { $account } ({ $host }).
goes-by-post = Šim uzņēmumam katalogā nav e-pasta adreses, tāpēc vēstule tiek sūtīta pa pastu. Setaright to saglabā kā PDF: izdrukājiet, parakstiet un nosūtiet to.
pdf-button = Saglabāt kā PDF drukāšanai
pdf-saved = Saglabāts kā { $file }. Izdrukājiet, parakstiet un nosūtiet, pēc tam atzīmējiet nosūtīšanas dienu.
posted-title = Nosūtīts?
posted-intro = Viena mēneša termiņš skaitās no dienas, kad nosūtāt vēstuli.
posted-label = Nosūtīts
posted-button = Atzīmēt kā nosūtītu
posted-done = Atzīmēts: nosūtīts { $date }. Termiņš skaitās no šīs dienas.
posted-date-bad = Norādiet dienu, kad nosūtījāt vēstuli: ne nākotnē un ne pirms vēstules datuma.
by-post-short = pa pastu (vēstule drukāšanai)
by-post-note = Katalogā nav e-pasta adreses: vēstule tiek sūtīta pa pastu. Setaright no tās izveido PDF drukāšanai.
keep-draft = Atstāt kā melnrakstu
must-tick = Vispirms atzīmējiet rūtiņu: nekas netiek sūtīts, ja neesat izlasījis(-usi) visu vēstuli.
letter-changed = Nav nosūtīts: vēstule mainījās pēc šī ekrāna atvēršanas. Izlasiet to vēlreiz.
letter-sent = Nosūtīts. Ziņojums ir saglabāts kopā ar savu pieprasījumu.

## Countries (ISO codes as the company directory uses them).
country-at = Austrija
country-be = Beļģija
country-bg = Bulgārija
country-cy = Kipra
country-cz = Čehija
country-de = Vācija
country-dk = Dānija
country-ee = Igaunija
country-es = Spānija
country-fi = Somija
country-fr = Francija
country-gr = Grieķija
country-hr = Horvātija
country-hu = Ungārija
country-ie = Īrija
country-it = Itālija
country-lt = Lietuva
country-lu = Luksemburga
country-lv = Latvija
country-mt = Malta
country-nl = Nīderlande
country-pl = Polija
country-pt = Portugāle
country-ro = Rumānija
country-se = Zviedrija
country-si = Slovēnija
country-sk = Slovākija
country-is = Islande
country-li = Lihtenšteina
country-no = Norvēģija
country-ch = Šveice
country-gb = Apvienotā Karaliste

## Set-up.
setup-welcome = Laipni lūdzam Setaright
setup-intro = Ar to Jūs jautājat uzņēmumiem, kādus datus tie par Jums glabā, un liekat tos dzēst. Viss paliek šajā datorā.
setup-step-countries = Valstis
setup-step-mailboxes = Pastkastes
setup-step-details = Jūsu dati
setup-step-ai = Vietējais MI
setup-step-found = Atrast uzņēmumus (pēc izvēles)
language-menu = Valoda
language-machine-short = mašīntulkojums
language-machine-note = Šī valoda ir tulkota ar mašīnu, un dzimtā valodā runājošs cilvēks to vēl nav pārbaudījis.
countries-title = Kur Jums ir kontu vai līgumu?
countries-intro = Vispirms valsts, kurā dzīvojat, tad katra valsts, kurā iepērkaties, kurā Jums ir konts vai kurā agrāk dzīvojāt.
country-add = Pievienot valsti …
country-home = mājas
directory-title = Uzņēmumu katalogs
directory-none = Vēl nav lejupielādēts. Datenanfragen.de publicē aptuveni 3000 uzņēmumu adreses datu aizsardzības pieprasījumiem, brīvi atkalizmantojamas (CC0), aptuveni 2 MB. Vēlāka meklēšana tajā nekādam serverim neko neizstāsta.
directory-have-undated = { $count } uzņēmumi Jūsu valstīm (kopā { $total }).
directory-download = Lejupielādēt katalogu
directory-have = { $count } uzņēmumi Jūsu valstīm (kopā { $total }), stāvoklis uz { $date }.
directory-local-note = Katalogs paliek šajā datorā. Meklēšana tajā nekādam serverim neizstāsta, kurus uzņēmumus skatāties.
mailboxes-title = Jūsu pastkastes
mailboxes-intro = Pievienojiet katru pastkasti, ko esat devis uzņēmumiem, arī vecās. Atbildes ienāk tur, no kurienes rakstījāt.
mailboxes-reads-only = Setaright lasa tikai atbildes uz Jūsu pieprasījumiem un neko nemaina: nekas netiek dzēsts, pārvietots vai atzīmēts kā izlasīts.
mailbox-add = Pievienot pastkasti
mailbox-email = E-pasta adrese
mailbox-password = Parole vai lietotnes parole
mailbox-password-note = Glabājas šī datora paroļu krātuvē, nekad failā.
mailbox-connect = Savienot un pārbaudīt
mailbox-hand-only = Bez savienojuma: vēstules sūtu no savas pasta programmas
mailbox-checked = Savienots. Lasīšana un sūtīšana darbojas; pastkastē nekas netika mainīts.
mailbox-remove = Noņemt
mailbox-none = Pastkastes vēl nav.
mailbox-not-email = “{ $email }” nav e-pasta adrese.
mailbox-email-first = Vispirms augšā ierakstiet pastkastes e-pasta adresi, tad noklikšķiniet vēlreiz.
mailbox-exists = { $email } jau ir.
mailbox-needs-name = Vispirms ievadiet savu vārdu sadaļā “Jūsu dati”; tas ir katras vēstules sūtītājs.
how-password = parole
how-browser = pierakstīšanās pārlūkprogrammā
how-hand-only = bez savienojuma: vēstules tiek nodotas Jūsu pasta programmai
details-title = Pēc kā uzņēmumi var Jūs pazīt?
details-intro = Uzņēmumi meklē savos datos pēc šiem datiem. Aizmirsta veca e-pasta adrese var būt atslēga uz veselu klienta kontu. Glabājas tikai šeit; vēstulē ir tikai tas, ko izvēlaties.
kind-name = Vārdi
kind-email = E-pasta adreses
kind-address = Pasta adreses
kind-phone = Tālruņa numuri
kind-birthdate = Dzimšanas datums
detail-add = Pievienot
detail-note = Piezīme (pēc izvēles)
detail-remove = Noņemt
ai-title = Kā marķēt atbildes?
ai-on-desc = Fiksētie noteikumi atpazīst skaidrus teikumus. Pārējo lasa valodas modelis šajā datorā un iesaka etiķeti kopā ar teikumu, uz kura tā balstās. Modelis (3 līdz 5 GB) paliek šajā datorā un darbojas tikai, kamēr lasa atbildi; nekas neatstāj datoru.
ai-off-desc = Skaidri teikumi tiek atpazīti; viss pārējais nonāk pie Jums izlasīšanai un marķēšanai. Nekas nav jālejupielādē.
setup-back = Atpakaļ
setup-next = Tālāk
setup-finish = Pabeigt iestatīšanu
setup-later = Visu varat mainīt vēlāk sadaļā Iestatījumi.

## New request.
new-title = Jauns pieprasījums
new-intro = Kam vēlaties rakstīt?
search-company = Meklēt uzņēmumu vai zīmolu
search-none = Uzņēmums nav atrasts. Mēģiniet citu nosaukumu vai rādiet arī citu valstu uzņēmumus.
search-hint = Meklē tikai šī datora katalogā, Jūsu valstīm.
want-title = Ko vēlaties?
want-access = Pastāstiet, kas jums ir
want-access-desc = Kādus datus Jūs par mani glabājat, no kurienes tie nākuši un kādam nolūkam? (VDAR 15. pants)
want-erasure = Dzēsiet manus datus
want-erasure-desc = Dzēsiet manus datus. (VDAR 17. pants)
draft-button = Rakstīt pieprasījumu
no-email-in-record = Šim uzņēmumam katalogā nav ne e-pasta, ne pasta adreses; Setaright nevar tam rakstīt.
need-mailbox = Vispirms pievienojiet pastkasti (Iestatījumi), lai vēstulei būtu sūtītājs.
send-from = Sūtīt no
send-from-note = Vēstule tiek sūtīta no šīs pastkastes, un atbilde ienāk atpakaļ turp. Vislabāk izvēlēties pastkasti ar adresi, pēc kuras uzņēmums Jūs pazīst.

## One request.
history-title = Vēsture
history-sent = { $kind } nosūtīts
history-reply = Atbilde: { $label }
history-due = Termiņš
history-today = Šodien
how-computed = Kā tas aprēķināts

## Companies.
companies-title = Uzņēmumi
companies-count = { $count } uzņēmumi katalogā šajā datorā.
update-check = Meklēt jaunu versiju
update-current = Jums ir pašreizējā versija. Nekas netika lejupielādēts.
update-new = Jauna versija no { $date }: { $added } jauni, { $changed } mainīti, { $removed } noņemti.
update-apply = Izmantot jauno versiju
update-applied = Katalogs atjaunināts. Jūsu pašu labojumi tika saglabāti.

## Finding companies in your mailboxes (optional).
found-title = Atrast uzņēmumus savās pastkastēs
found-intro = Setaright var noskaidrot, kuri kataloga uzņēmumi Jums ir rakstījuši. Tiek lasīts tikai katras ienākošās vēstules sūtītājs un datums: nevis tēma, teksts vai pielikumi. Nekas netiek mainīts, un rezultāts paliek šajā datorā, kamēr to izdzēšat.
found-scan = Lasīt sūtītājus un datumus
found-scan-again = Lasīt vēlreiz
found-scanning = Lasa sūtītājus …
found-summary = { $date } tika izlasīts { $messages ->
        [one] { $messages } ziņojuma
       *[other] { $messages } ziņojumu
    } sūtītājs un datums { $mailboxes ->
        [one] { $mailboxes } pastkastē
       *[other] { $mailboxes } pastkastēs
    }. { $companies ->
        [0] To vidū nav neviena kataloga uzņēmuma.
        [zero] To vidū ir { $companies } kataloga uzņēmumu.
        [one] To vidū ir { $companies } kataloga uzņēmums.
       *[other] To vidū ir { $companies } kataloga uzņēmumi.
    }
found-col-company = Uzņēmums
found-col-wrote-to = Rakstīja uz
found-col-last = Pēdējā vēstule
found-already = Pieprasījums jau ir
found-no-email = Nav reģistrētas e-pasta adreses
found-more = … rādīt vairāk
found-not-preticked = Nekas nav atzīmēts iepriekš: Jūs izlemjat, kuram uzņēmumam sūtīt pieprasījumu.
found-nothing-sent-title = Šeit nekas netiek sūtīts.
found-nothing-sent = Vēl nekas netiek sūtīts. Jūs pārbaudāt katru pieprasījumu pirms nosūtīšanas.
found-draft-button = Izveidot melnrakstus
found-none-ticked = Lūdzu, atzīmējiet vismaz vienu uzņēmumu.
found-not-in-result = “{ $slug }” nav rezultātā.
found-drafted = { $count ->
        [0] Neviens melnraksts netika izveidots.
        [zero] Izveidoti { $count } melnraksti.
        [one] Izveidots { $count } melnraksts.
       *[other] Izveidoti { $count } melnraksti.
    } Nekas netika nosūtīts; melnraksti ir pārskatā.
found-skipped-no-email = Katalogā nav ne e-pasta, ne pasta adreses, tāpēc nav melnraksta: { $names }
found-skipped-already = Jau pieprasīts, tāpēc melnraksta nav: { $names }
found-clear = Dzēst rezultātu
found-cleared = Rezultāts izdzēsts.
found-empty = Neviens uzņēmums no kataloga netika atrasts.
found-need-mailbox = Tam vajadzīga pastkaste ar savienojumu. Setaright nevar lasīt pastkastes bez tā.
found-need-directory = Vispirms ielādējiet uzņēmumu katalogu (solis “Valstis” vai sadaļa “Uzņēmumi”).

## Settings.
settings-title = Iestatījumi
settings-language = Valoda
settings-countries = Valstis
settings-ai = Atbilžu marķēšana
settings-mail-check = Jauns pasts
settings-updates = Atjauninājumi
update-this-version = Šī ir Setaright { $version }.
update-check-now = Pārbaudīt tagad
setting-update-check-on-request = Tikai tad, kad noklikšķinu “Pārbaudīt tagad”
setting-update-check-weekly = Reizi nedēļā, atverot lietotni
update-privacy = Setaright no GitHub jautā tikai jaunākās versijas numuru. Nekas par jums vai jūsu pieprasījumiem netiek nosūtīts, un nekas netiek pats lejupielādēts vai instalēts.
update-newest = Jums ir jaunākā versija ({ $version }).
update-available = Iznākusi versija { $version } (jums ir { $current }). Lejupielādējiet to no GitHub un instalējiet šīs vietā; jūsu pieprasījumi un iestatījumi paliek šajā datorā.
update-open-page = Atvērt lejupielādes lapu
update-failed = Neizdevās sasniegt GitHub. Pārbaudiet interneta savienojumu un mēģiniet vēlreiz.
settings-saved = Saglabāts.

## How a deadline was worked out, by rule.
rule-one_month_from_receipt = Viens mēnesis no pieprasījuma saņemšanas dienas (VDAR 12. panta 3. punkts).
rule-moved_to_next_working_day = Pēdējā diena iekrita nedēļas nogalē vai svētku dienā, tāpēc tā pārceļas uz nākamo darbdienu.
rule-unconfirmed_replies_ignored = Atbildes, ko neesat apstiprinājis(-usi), netiek ņemtas vērā.
rule-acknowledgement_does_not_move_the_date = Saņemšanas apstiprinājums datumu nepārbīda.
rule-closed_by_reply = Atbilde, ko apstiprinājāt, slēdz pieprasījumu.
rule-overdue = Pēdējā diena ir pagājusi bez atbildes, kas slēdz pieprasījumu.
rule-extension_notice_within_first_month_three_months_total = Uzņēmums pieprasīja papildu laiku pirmā mēneša laikā: kopā trīs mēneši.
rule-extension_notice_after_first_month_not_applied = Uzņēmums pieprasīja papildu laiku pēc pirmā mēneša beigām; to nepiemēro.
rule-extension_reasons_not_checked = Netiek pārbaudīts, vai papildu laika iemesli ir pamatoti.
rule-id_requested_period_not_running = Uzņēmums pieprasīja identitātes apliecinājumu; neviens datums netiek skaitīts, kamēr to nesniedzat.
rule-id_requested_new_month_from_proof = Pilns jauns mēnesis tiek skaitīts no dienas, kad sniedzāt identitātes apliecinājumu.
rule-id_request_effect_on_period_is_unsettled = Kā identitātes pieprasījums ietekmē termiņu, likumā nav skaidri noteikts; Setaright izmanto piesardzīgo traktējumu.
rule-clarification_waiting_for_your_answer = Uzņēmums gaida jūsu atbildi. Parādītais termiņš pieņem, ka laiks turpina tecēt; vai pretjautājums to aptur, nav noskaidrots.
rule-clarification_date_shown_both_ways = Likumā nav noteikts, vai pretjautājums apturēja termiņu, tāpēc tiek rādīti abi datumi: pirmais, ja termiņš turpināja tecēt, otrais, ja tas bija apturēts līdz jūsu atbildei. Pieprasījums tiek uzskatīts par nokavētu tikai pēc vēlākā datuma.
history-due-paused = Termiņš, ja laiks apturēts
rule-clarification_requested_effect_on_period_not_modelled = Pretjautājums var ietekmēt termiņu; Setaright to neņem vērā.

## Texts the engine reports as fixed kinds (A0c)

note-webform = Ierakstā teikts, ka uzņēmums pieņem pieprasījumus caur savu tīmekļa veidlapu.
note-webform-at = Ierakstā teikts, ka uzņēmums pieņem pieprasījumus caur savu tīmekļa veidlapu: { $url }
note-other-medium = Ierakstā teikts, ka uzņēmums vēlas pieprasījumus ar { $medium }, nevis pa e-pastu.
medium-letter = vēstuli
medium-fax = faksu
note-id-document = Ierakstā teikts, ka šis uzņēmums pie katra pieprasījuma prasa personu apliecinošu dokumentu.
note-wants = Ierakstā uzskaitīts, kas uzņēmumam vajadzīgs, lai Jūs identificētu: { $list }.
note-optional = { $item } (pēc izvēles)
note-special-text = Ierakstā minēts projekta Datenanfragen.de īpašs pieprasījuma teksts ({ $names }). Setaright šī teksta nav; vēstule ir vispārīgā, kas atsaucas uz VDAR.
note-comment = Komentārs ierakstā: { $comment }
note-scraped = Ieraksta kvalitāte: savākts ar mašīnu, cilvēks nav pārbaudījis.
note-imported = Ieraksta kvalitāte: ņemts no citas datu kopas.
note-from-list = No saraksta: { $source }. Setaright nav pārbaudījis.

address-from-directory = uzņēmumu katalogs, ieraksts “{ $slug }”
address-from-directory-source = uzņēmumu katalogs, ieraksts “{ $slug }” ({ $source })
address-from-typed = Jūsu ievadīta
address-from-request = adrese, uz kuru pieprasījums tika nosūtīts
address-from-reply = atbildes nr. { $number } sūtītājs

text-built-in = Iebūvēts teksts, { $kind }, { $language }
text-own = Jūsu pašu teksts, { $kind }, { $language }
text-edited = { $name }, Jūsu mainīts
letter-language-de = vācu valoda
letter-language-en = angļu valoda
letter-language-cs = čehu valoda
letter-language-el = grieķu valoda
letter-language-es = spāņu valoda
letter-language-fr = franču valoda
letter-language-hr = horvātu valoda
letter-language-it = itāļu valoda
letter-language-nl = holandiešu valoda
letter-language-pt = portugāļu valoda
letter-language-ro = rumāņu valoda
letter-language-sv = zviedru valoda

mail-problem-unreachable = Serveri neizdevās sasniegt. Vai servera nosaukums un ports ir pareizi, un vai dators ir tiešsaistē?
mail-problem-tls = Šifrēto savienojumu neizdevās izveidot.
mail-problem-login = Pakalpojumu sniedzējs noraidīja pierakstīšanos: nepareiza parole, IMAP izslēgts vai vajadzīga lietotnes parole.
mail-problem-sending = Lasīšana darbojas, bet sūtīšanas serveris noraidīja pierakstīšanos.
mail-problem-no-password = Šai pastkastei paroļu krātuvē nav paroles. Noņemiet pastkasti un pievienojiet to vēlreiz.
mail-problem-no-store = Šajā datorā nav pieejama paroļu krātuve (Linux sistēmā, piemēram, GNOME Keyring vai KWallet). Bez tās Setaright nevar ne glabāt, ne nolasīt paroli vai pierakstīšanās atslēgu.
mail-problem-other = Pastkastes pārbaude neizdevās.
mail-problem-detail = Tehniska informācija: { $detail }
provider-unknown = Setaright nepazīst šī pakalpojumu sniedzēja serveru nosaukumus. Ievadiet tos sadaļā “IMAP / SMTP”.

provider-hint-gmx = Vispirms GMX iestatījumos ieslēdziet POP3/IMAP piekļuvi. GMX to atkal izslēdz pēc ilgas neizmantošanas.
provider-hint-webde = Vispirms WEB.DE iestatījumos ieslēdziet POP3/IMAP piekļuvi. WEB.DE to atkal izslēdz pēc ilgas neizmantošanas.
provider-hint-gmail = IMAP vienmēr ir ieslēgts. Pierakstīšanās ar paroli prasa divpakāpju verifikāciju un lietotnes paroli; Google norāda, ka lietotņu paroles nav ieteicamas.
provider-hint-icloud = Izveidojiet savam Apple kontam lietotnei specifisku paroli un izmantojiet to šeit.
provider-hint-t-online = Pasta programmām vajadzīga atsevišķa “Passwort für E-Mail-Programme”, ko iestata Telekom klientu centrā.
provider-hint-mailbox = Lietotājvārds ir galvenā adrese. Ar divfaktoru pierakstīšanos vajadzīga lietotnes parole.
provider-hint-posteo = Lietotājvārds ir pilna Posteo adrese. Izveidojiet lietotnes paroli un izmantojiet to abiem serveriem.
provider-hint-microsoft = Microsoft vairs nepieņem paroles no pasta programmām (kopš 2024. gada 16. septembra). Izmantojiet “Pierakstīties pārlūkprogrammā”: pierakstāties pašas Microsoft lapā. Vispirms Outlook.com ieslēdziet Iestatījumi, Pasts, Pārsūtīšana un IMAP, “Atļaut ierīcēm un lietotnēm izmantot IMAP”.
provider-hint-yahoo = Izveidojiet lietotnes paroli sava Yahoo vai AOL konta drošības iestatījumos un izmantojiet to šeit.
provider-hint-orange = Esot ziņots: ieslēdziet POP/IMAP piekļuvi konta drošības iestatījumos (var būt vajadzīgs mājas Livebox tīkls) un izveidojiet paroli trešo pušu pasta programmām.
provider-hint-libero = Ar divpakāpju pierakstīšanos Libero vajadzīga lietotnei specifiska parole (“Password Sicura specifica per app”). Esot ziņots, ka bezmaksas kontiem IMAP var būt ierobežots.
provider-hint-wp = Esot ziņots: ieslēdziet IMAP sadaļā Opcje > IMAP/POP; ar divpakāpju pierakstīšanos izmantojiet paroli pasta programmām.
provider-hint-onet = Esot ziņots: ieslēdziet IMAP sadaļā Ustawienia > Konto; ar divpakāpju pierakstīšanos izmantojiet lietotnes paroli.
provider-hint-interia = Esot ziņots: iestatiet “korzystam z programu pocztowego” uz TAK. Divpakāpju pierakstīšanās esot ziņots pilnībā bloķē pasta programmas.
provider-hint-seznam = Ar divpakāpju pierakstīšanos Seznam vajadzīga atsevišķa piekļuves parole pasta programmām. Pierakstīšanās pārlūkprogrammā Seznam pastāv, bet Setaright vēl nav.
provider-hint-tuta = Tuta nelaiž pastkastē nevienu pasta programmu. Izvēlieties “Bez savienojuma”: Setaright sagatavo katru vēstuli, un Jūs to nosūtāt no Tuta.
provider-hint-proton = Proton pasta programmas ielaiž tikai caur Proton Bridge maksas plānos. Bez tā izvēlieties “Bez savienojuma”.

## What the engine refuses, in your words (A0c).
problem-other = Tas neizdevās.
problem-detail-not-yours = Šie dati nav Jūsu vai arī tie jebkurā gadījumā ir katrā vēstulē.
problem-already-sent = Šī vēstule jau ir nosūtīta, un to nevar mainīt.
problem-saved-for-mail-program = Šī vēstule ir saglabāta Jūsu pasta programmai, un to vairs nevar mainīt. Izveidojiet jaunu melnrakstu.
problem-details-requests-only = Datus var izvēlēties tikai piekļuves un dzēšanas pieprasījumiem.
problem-draft-edited = Šī vēstule vairs neatbilst savam tekstam: tā ir rediģēta, vai arī teksts vai Jūsu dati kopš tā laika ir mainījušies. Lai izvēlētos datus, izveidojiet jaunu melnrakstu.
problem-answer-gap = Vēstulē joprojām ir atzīmētā tukšā vieta. Vispirms ierakstiet tur savu atbildi; pēc tam to varēs nosūtīt.
problem-no-details-place = Jūsu pašu vēstules tekstā nav vietas papildu datiem. Ievietojiet { "{{details}}" } atsevišķā rindā tur, kur tiem jābūt.
problem-letter-needs-name = Vēstulei vajadzīgs Jūsu vārds. Pievienojiet to sadaļā “Jūsu dati”.
problem-letter-needs-address = Vēstulei vajadzīga Jūsu pasta adrese. Pievienojiet to sadaļā “Jūsu dati”.
problem-letter-needs-company = Vēstulei vajadzīgs uzņēmuma nosaukums.
problem-empty = Lūdzu, vispirms kaut ko ierakstiet.
problem-detail-kind = Setaright nepazīst šo datu veidu.
problem-not-email = “{ $value }” nav e-pasta adrese.
problem-detail-exists = “{ $value }” jau ir.
problem-directory-empty = Uzņēmumu katalogs ir tukšs. Ielādējiet to sadaļā “Uzņēmumi”.
problem-record-no-email = Katalogā nav ne e-pasta, ne pasta adreses uzņēmumam { $company }; Setaright nevar tam rakstīt. Nekas netika sagatavots.
problem-publisher-http = Datenanfragen.de atbildēja ar kļūdu HTTP { $code }. Nekas netika mainīts.
problem-directory-shrank = Jaunajā versijā ir tikai { $new } uzņēmumi pret pašreizējiem { $now }. Tas izskatās bojāti, tāpēc nekas netika mainīts.
problem-directory-unreadable = Publicēto katalogu neizdevās nolasīt. Nekas netika mainīts.
problem-not-overdue = Šī pieprasījuma termiņš vēl nav nokavēts. Atgādinājums tiek piedāvāts, kad termiņš ir pagājis.
problem-no-connection = Pastkastei { $account } nav savienojuma; Setaright no tās nevar sūtīt. Nosūtiet vēstuli no savas pasta programmas.
directory-problem = Katalogu neizdevās ielādēt. Vai dators ir tiešsaistē?

## Local AI in the app (A6).
ai-read = { $count ->
        [one] Vietējais MI izlasīja { $count } atbildi, ko fiksētie noteikumi atstāja neatrisinātu.
       *[other] Vietējais MI izlasīja { $count } atbildes, ko fiksētie noteikumi atstāja neatrisinātas.
    } Tā ieteikumi skaitās tikai tad, kad Jūs tiem piekrītat.
ai-no-model = Vietējais MI ir ieslēgts, bet modelis nav iestatīts (Iestatījumi). Ko fiksētie noteikumi atstāja neatrisinātu, gaida Jūs bez ieteikuma.
ai-not-started = Vietējo MI neizdevās palaist. Ko fiksētie noteikumi atstāja neatrisinātu, gaida Jūs bez ieteikuma.
ai-model-ready = Modelis: { $file } ({ $size } GB), šajā datorā. Tas tiek palaists tikai tad, kad atbilde to prasa, un pēc tam apturēts.
ai-model-missing = Modelis vēl nav iestatīts. Lejupielādējiet vienu ar klikšķi vai ievadiet ceļu uz modeļa failu (.gguf).
ai-no-runner = Programma llama.cpp (“llama-server”) šajā datorā netika atrasta.
ai-engine-packed = MI programma: llama.cpp { $version }, iebūvēta lietotnē.
ai-engine-other = MI programma: llama.cpp { $version }, no { $path }.
ai-model-no-file = Pie { $path } nav faila.
ai-model-path = Modeļa fails (.gguf)
ai-model-save = Saglabāt

## Record notes next to a letter (A9).
letter-record-notes = Ko saka uzņēmumu katalogs
letter-record-notes-hint = Tikai informācijai: Setaright šī iemesla dēļ vēstulē neko nemaina.

## Server settings from Thunderbird's database (M6).
mailbox-checked-ispdb = Savienots. Lasīšana un sūtīšana darbojas; pastkastē nekas netika mainīts. Servera iestatījumi nāk no Thunderbird datubāzes ({ $provider }); tikko veiktā pierakstīšanās tos apstiprināja.
mailbox-ispdb-unchecked = Servera iestatījumi nāk no Thunderbird datubāzes ({ $provider }), un Setaright tos nav pārbaudījis. Citus varat ievadīt sadaļā “IMAP / SMTP”.

## Browser sign-in in the app (M1).
signin-button = Pierakstīties pārlūkprogrammā
signin-microsoft = Pierakstīties ar Outlook.com / Hotmail
signin-google = Pierakstīties ar Gmail
signin-no-address = Pakalpojuma sniedzējs nepateica, ar kuru adresi jūs pierakstījāties. Nekas netika saglabāts. Ierakstiet adresi augšā un pierakstieties vēlreiz.
signin-other-address = Jūs pierakstījāties kā { $signed }, bet augšā ierakstījāt { $typed }. Nekas netika saglabāts. Iztīriet lauku vai ierakstiet adresi, ar kuru pierakstījāties.
signin-waiting = Gaida pierakstīšanos pārlūkprogrammā …
signin-note = Pakalpojumiem Outlook.com, Hotmail, Live un Gmail: pierakstāties paša pakalpojumu sniedzēja lapā. Setaright nekad neredz Jūsu paroli; paroļu krātuvē glabājas tikai pierakstīšanās atslēga, ko jebkurā laikā varat atsaukt pie pakalpojumu sniedzēja.
signin-not-offered = Setaright nav pierakstīšanās pārlūkprogrammā adresei { $email }. Izmantojiet paroli vai lietotnes paroli.
signin-not-registered = Pierakstīšanās ar { $provider } būs pieejama, kad Setaright tur būs reģistrēts kā lietotne. Līdz tam izvēlieties “Bez savienojuma” un sūtiet vēstules no savas pasta programmas.
signin-failed = Pierakstīšanās pārlūkprogrammā neizdevās. Nekas netika saglabāts.
signin-no-refresh = Pakalpojumu sniedzējs nedeva ilgstošu pierakstīšanās atslēgu. Nekas netika saglabāts.
mailbox-signed-in = Pierakstīts ({ $provider }). Lasīšana un sūtīšana darbojas; pastkastē nekas netika mainīts. Setaright nekad neredzēja Jūsu paroli.
problem-signin-timeout = Pierakstīšanās pārlūkprogrammā netika pabeigta 5 minūšu laikā. Nekas netika saglabāts.
problem-signin-mismatch = Atbilde no pārlūkprogrammas nepiederēja šai pierakstīšanās reizei. Nekas netika saglabāts.
problem-signin-refused = Pakalpojumu sniedzējs noraidīja pierakstīšanos ({ $code }). Nekas netika saglabāts.

## Downloading the model, only on a click (A6).
ai-download = Lejupielādēt modeli: { $name } ({ $size } GB)
ai-download-licence = Gemma 4, Google DeepMind, Apache License 2.0. Tas tiek lejupielādēts tikai pēc Jūsu klikšķa, tieši no Hugging Face, un pirms lietošanas tiek pārbaudīts. Hugging Face redz tikai šī datora adresi.
ai-download-progress = Lejupielādēti { $done } no { $total } GB
ai-download-cancel = Apturēt
ai-download-cancelled = Apturēts. Nākamais klikšķis turpina no vietas, kur apstājās.
ai-download-done = Modelis lejupielādēts un pārbaudīts. Vietējais MI ir gatavs.
ai-download-failed = Modeli neizdevās lejupielādēt.
ai-download-running = Modelis jau tiek lejupielādēts.
ai-model-delete = Dzēst modeļa failu ({ $size } GB)
ai-model-deleted = Modeļa fails izdzēsts.

## Changing a letter yourself.
letter-edit = Mainīt tekstu
letter-edit-save = Saglabāt izmaiņas
letter-edit-cancel = Atcelt
letter-edit-note = Jūs mainat tikai šo vienu vēstuli; iebūvētais teksts paliek nemainīts. Pēc tam Jūs vēlreiz izlasāt visu vēstuli, pirms to var nosūtīt.
letter-edit-subject = Tēma
letter-edited = Vēstule mainīta. Lūdzu, izlasiet to vēlreiz pilnībā.
problem-subject-empty = Vēstulei vajadzīga tēma.
problem-body-empty = Vēstulei zem tēmas vajadzīgs teksts.
problem-placeholder = Vēstulē vēl ir vietturi ar {"{{"}. Uzrakstiet datus pilnībā.
problem-too-long = Vēstule ir pārāk gara.

## Your own letter texts.
settings-letter-texts = Vēstuļu teksti
own-texts-intro = Katru iebūvēto vēstules tekstu varat aizstāt ar savu. To izmanto visām jaunajām šāda veida vēstulēm; jau sagatavotās vēstules paliek, kā bija. Setaright aizpilda vietturus, kad sagatavo vēstuli.
own-text-tag = paša teksts
built-in-text-tag = iebūvēts
own-text-edit = Rediģēt
own-text-placeholders = Vietturi, ko šī vēstule var aizpildīt:
own-text-save = Saglabāt kā savu tekstu
own-text-reset-button = Atkal izmantot iebūvēto tekstu
own-text-saved = Savs teksts saglabāts. Jaunās šāda veida vēstules to izmanto.
own-text-reset = Atkal tiek izmantots iebūvētais teksts.
own-text-note-name = Piezīme: teksts neizmanto {"{{name}}"}, tāpēc tajā nav teikts, kas Jūs esat.
own-text-note-details = Piezīme: teksts neizmanto {"{{details}}"}; datus, ko izvēlaties vēstulei (piemēram, veco e-pasta adresi), tajā nevar ievietot.
own-text-note-request-date = Piezīme: atgādinājums neizmanto {"{{request_date}}"}, tāpēc tajā nav teikts, uz kuru pieprasījumu tas attiecas.
problem-unclosed = Tekstā ir {"{{"} bez noslēdzošā {"}}"}.
problem-unknown-placeholder = { $name } nav vietturis, ko šī vēstule var aizpildīt.
check-mail-running = Pastkastes tiek lasītas tieši tagad. Mēģiniet vēlreiz pēc brīža.

## Encryption and recovery key.
recovery-title = Jūsu atkopšanas atslēga
recovery-intro = Jūsu dati Setaright ir šifrēti. Atslēga glabājas šī datora paroļu krātuvē; nekas nav jāievada. Pierakstiet šos 24 vārdus uz papīra un glabājiet tos drošībā: tikai ar tiem Jūsu datus var atkal atvērt, ja paroļu krātuve ir pazaudēta vai pārejat uz citu datoru.
recovery-warning = Bez paroļu krātuves un bez šiem vārdiem Jūsu datus vairs nevar nolasīt. Neviens tos tad nevar atjaunot, arī mēs ne. Jūsu vēstuļu un atbilžu oriģināli paliek Jūsu pastkastē.
recovery-confirm-check = Esmu pierakstījis(-usi) 24 vārdus.
recovery-continue = Turpināt
restore-title = Atbloķēt savus datus
restore-intro = Jūsu dati ir šifrēti, bet to atslēgas nav šī datora paroļu krātuvē, piemēram, pēc pārejas uz citu datoru. Ievadiet savus 24 vārdus, atdalot ar atstarpēm.
restore-button = Atbloķēt
restore-done = Atbloķēts. Atslēga atkal ir šī datora paroļu krātuvē.
problem-recovery-invalid = Tie nav 24 derīgi atkopšanas vārdi. Lūdzu, pārbaudiet katru vārdu.
problem-recovery-wrong = Šie vārdi neatver šos datus. Vai tie pieder citai iestatīšanai?

## Deleting stored replies.
reply-delete = Dzēst šo atbildi
reply-delete-confirm = Dzēst? Setaright aizmirst šo atbildi un tās etiķeti. Oriģināls paliek Jūsu pastkastē.
reply-delete-yes = Jā, dzēst
reply-delete-no = Atcelt
reply-deleted = Atbilde izdzēsta. Oriģināls joprojām ir Jūsu pastkastē.
settings-stored-replies = Saglabātās atbildes
replies-delete-all = Dzēst visas saglabātās atbildes
replies-delete-all-confirm = Dzēst visas? Setaright aizmirst katru atbildi un tās etiķeti; Jūsu pieprasījumi, vēstules un termiņi paliek. Oriģināli paliek Jūsu pastkastēs.
replies-deleted-all = { $count ->
        [0] Saglabātu atbilžu nebija.
        [zero] Izdzēstas { $count } atbildes.
        [one] Izdzēsta { $count } atbilde.
       *[other] Izdzēstas { $count } atbildes.
    } Oriģināli joprojām ir Jūsu pastkastēs.
replies-keep-note = Setaright pats neko nedzēš. Atbildes paliek saglabātas, kamēr Jūs tās izdzēšat.
search-all-countries = Rādīt arī uzņēmumus no citām valstīm

## Two more fixed labels (L3, 12 Nov 2026).
label-undeliverable = Nav piegādāts
label-undeliverable-desc = Pasta serveris ziņo, ka pieprasījumu neizdevās piegādāt. Uzņēmums to, iespējams, nekad nav saņēmis.
label-portal_requested = Norāda uz veidlapu vai portālu
label-portal_requested-desc = Uzņēmums lūdz pieprasījumu iesniegt caur tīmekļa veidlapu, portālu vai citu kanālu.
rule-undeliverable_period_not_running = Pieprasījums netika piegādāts: neviens termiņš netek, kamēr to nenosūtāt vēlreiz.
rule-portal_requested_does_not_move_the_date = Norāde uz veidlapu vai portālu termiņu nemaina.
status-undeliverable = Nav piegādāts
extra-title = Vairāk uzņēmumu sarakstu
extra-intro = Citu valstu datu aizsardzības kontaktu saraksti no publiskiem avotiem. Saraksts tiek lejupielādēts tikai pēc jūsu noklikšķināšanas, tieši no vietas, kur tas publicēts, un tiek glabāts šajā datorā. Setaright tā ierakstus nav pārbaudījusi; ja galvenajā katalogā uzņēmums ir, tiek izmantots tā ieraksts.
extra-cnil-name = Francija: organizācijas ar datu aizsardzības speciālistu (CNIL)
extra-cnil-about = Apmēram 34 MB. Tiek saglabātas tikai funkcijas adreses, piemēram, dpo@; adreses, kas var norādīt personu, un tālruņa numuri tiek izlaisti.
extra-mddr-name = Nīderlande: My Data Done Right
extra-mddr-about = Apmēram 2 MB, iegūts mazās daļās. Daļēji novecojis.
extra-load = Lejupielādēt
extra-reload = Lejupielādēt vēlreiz
extra-remove = Noņemt
extra-loading = Notiek lejupielāde … tas var aizņemt minūti.
extra-have = Organizācijas: { $count }. Avots: { $source }
extra-loaded = Gatavs. Pārņemtās organizācijas: { $count }.
extra-removed = Saraksts tika noņemts no šī datora.
notices-title = Atvērtā pirmkoda paziņojumi
notices-intro = Setaright ir veidots ar atvērtā pirmkoda programmatūru un izmanto atvērtos datus. Šeit ir to nosaukumi un licences.
notices-show = Rādīt
rule-three_months_dsg_ekd = Trīs mēneši no dienas, kad pieprasījums saņemts (DSG-EKD 16. § 3. punkts, baznīcas datu aizsardzības likums).
rule-extension_not_applied_dsg_ekd = Pagarinājums saskaņā ar baznīcas likumu netiek aprēķināts: datums paliek nemainīgs.
extra-maybe-newer = data.gouv.fr šo sarakstu atjaunina katru mēnesi; iespējams, ir jaunāka versija. Lejupielādējiet to vēlreiz.
about-title = Par Setaright
about-free = Setaright ir bezmaksas un atvērtā koda. Ja tas jums palīdz, varat atbalstīt tā izstrādi.
about-support = Atbalstīt projektu

## Redesigned screens.
nav-home = Sākums
ask-company = + Jautāt uzņēmumam
ask-by-name = Meklēt uzņēmumu pēc nosaukuma
ask-title = Jautāt uzņēmumam
ask-intro = Meklējiet pēc nosaukuma vai
back-home = ← Sākums
choose-address = Izvēlēties adresi
connect-title = Kuriem uzņēmumiem ir jūsu dati?
connect-intro = Pievienojiet pastkastīti, ko izmantojat pirkumiem un kontiem. Setaright parāda uzņēmumus, kas jums raksta. Jūs izvēlaties, kurš saņem pieprasījumu.
connect-privacy = Tiek lasīts tikai katras vēstules sūtītājs un datums, nekad teksts. Viss paliek šajā datorā. Ar Outlook.com un Gmail jūs piesakāties to lapā; Setaright nekad neredz jūsu paroli.
connect-skip = Izlaist: izvēlēšos uzņēmumus pēc nosaukuma
country-home-question = Kur jūs dzīvojat?
country-others = Citas valstis, kur iepērkaties vai jums ir konti
find-in-mailbox = izvēlieties no uzņēmumiem jūsu pastkastītē
found-heading = Uzņēmumi, kas jums raksta: { $count }
found-scanning-note = Tikai sūtītāji un datumi. Tas aizņem apmēram minūti.
found-show-all = Rādīt vēl: { $count }
found-tick = Atzīmējiet, kam vēlaties jautāt. Vēl nekas netiek sūtīts.
found-wrote = pēdējoreiz { $date } · vēstules: { $count }
goes-to = Uz { $address }
helper-title = Atbilžu palīgs
helper-use = Izmantot atbilžu palīgu
helper-settings-intro = Atbilžu palīgs šajā datorā lasa uzņēmumu atbildes un iesaka, ko tās nozīmē. Jūs vienmēr apstiprināt. Neviens e-pasts neatstāj šo datoru.
helper-offer-title = Pienākusi jūsu pirmā atbilde
helper-offer-text = Atbilžu palīgs var lasīt uzņēmumu atbildes un pateikt, ko tās nozīmē. Tas darbojas šajā datorā, tāpēc neviens e-pasts to neatstāj. Lejupielāde apmēram 3 GB.
helper-by-hand = Kārtošu pats
helper-download = Lejupielādēt atbilžu palīgu
helper-downloading = Notiek atbilžu palīga lejupielāde …
home-empty-title = Vēl nav pieprasījumu
home-empty-intro = Atrodiet uzņēmumus, kas jums raksta, vai jautājiet kādam pēc nosaukuma.
home-tab-all = Visi
home-tab-needs = Jums jārīkojas
home-tab-wait = Gaida
home-tab-done = Pabeigti
later = Vēlāk
letter-included = Kas tiek iekļauts
looks-like = Tas izskatās pēc
something-else = Nē, tas ir kas cits
what-does-it-say = Ko saka šī atbilde?
mailbox-other = Cita pastkastīte (Inbox.lv, Yahoo …)
no-email-has-post = Nav reģistrēta e-pasta adrese. Ierakstiet to vai sūtiet vēstuli pa pastu.
no-reply-warning = Tā izskatās pēc no-reply adreses. Iespējams, neviens nelasīs, ko tur sūtāt.
prepare-requests = Sagatavot pieprasījumus: { $count }
privacy-policy-tip = Padoms: uzņēmuma privātuma politikā parasti norādīta pareizā adrese.
request-kept = Saglabāts kā melnraksts. Atradīsiet to sākumā.
request-n-of = Pieprasījums { $n } no { $total }
request-skip = Izlaist
search-label = Uzņēmuma nosaukums
sender-choice = { $address } · vēstules: { $count }
senders-found = Atrasts jūsu pastkastītē. Izvēlieties vienu:
settings-more = Vairāk
setup-step-of = { $step }. solis no { $steps }
typed-example = piem., privacy@uznemums.example
typed-label = Sūtīt pieprasījumu uz šo e-pasta adresi
welcome-title = Atgūstiet savus datus
welcome-intro = Setaright jautā uzņēmumiem, ko tie par jums zina, vai lūdz to dzēst, un seko atbildēm. Tas darbojas tikai šajā datorā.
who-title = Kas jautā?
who-intro = Uzņēmumiem vajag jūsu vārdu un adresi, lai jūs atrastu. Jūs to ierakstāt vienreiz; tas paliek šajā datorā.
who-name = Vārds un uzvārds
who-street = Iela un mājas numurs
who-postcode = Pasta indekss
who-town = Pilsēta
who-needed = Aizpildiet vārdu, ielu un pilsētu.
who-continue = Rādīt pieprasījumus
who-optional = Pēc izvēles: palīdziet uzņēmumiem jūs atrast
who-optional-note = Šie dati tiek iekļauti katrā jaunā pieprasījumā, lai uzņēmums atrastu arī vecākus ierakstus. Jebkurā pieprasījumā varat noņemt atzīmi.
who-former = Iepriekšējā adrese
who-former-example = piem., Vecā iela 5, Rīga, LV-1001
who-former-note = iepriekšējā adrese
who-other = Cita e-pasta adrese, ko esat lietojis
who-other-example = piem., anna1987@inbox.lv
write-by-post = Labāk sūtīt vēstuli pa pastu
write-to-address = Rakstīt pieprasījumu uz šo adresi
who-now = Jūsu vārds, uzvārds un pašreizējā adrese
who-save = Saglabāt un pārbaudīt pieprasījumus
who-missing = Lūdzu, aizpildiet.
who-email-bad = Tā nav e-pasta adrese.
who-remove = Noņemt
who-other-addresses = Iepriekšējās adreses
who-add-address = Pievienot iepriekšējo adresi
who-other-emails = Citas izmantotās e-pasta adreses
who-add-email = Pievienot e-pasta adresi
home-find-button = Atrast uzņēmumus manā pastkastē
draft-delete = Dzēst šo pieprasījumu
draft-delete-confirm = Noklikšķiniet vēlreiz, lai dzēstu
draft-delete-note = Tas netika nosūtīts, tāpēc uzņēmums neko neuzzina.
draft-deleted = Pieprasījums dzēsts.
draft-delete-sent = Nosūtīts pieprasījums paliek saglabāts, un to nevar dzēst.
address-from-directory-short = No kataloga { $source }
request-next-running = Uzņēmumam jāatbild līdz { $date }. Kad atbilde pienāks, Setaright to parādīs šeit.
request-next-reply = Ir pienākusi atbilde. Izlasiet to un apstipriniet, ko tā saka.
request-next-overdue = Termiņš beidzies bez pilnas atbildes. Parastais nākamais solis ir atgādinājums.
request-next-waiting = Uzņēmumam pirms atbildes kaut kas no jums vajadzīgs. Izlasiet tā pēdējo atbildi.
request-next-question = Uzņēmums jums uzdeva jautājumu. Sagatavojiet atbildi, ierakstiet to atzīmētajā vietā, pārbaudiet un nosūtiet. Kamēr neatbildēsiet, Setaright nevar zināt, vai uzņēmuma termiņš skrien.
request-next-closed = Šis pieprasījums ir slēgts. Vairs nekas nav jādara.
reply-to-request = Skatīt pieprasījumu
provider-guide-title = Pirms pievienojat { $provider }
provider-guide-empty = Augšā ierakstiet savu e-pasta adresi, un Setaright parādīs, kas pakalpojumu sniedzējam vispirms jāieslēdz.
provider-steps-gmx =
    Datorā piesakieties gmx.net. Noklikšķiniet uz apļa ar saviem iniciāļiem, tad uz “E-Mail-Einstellungen”.
    Sadaļā “E-Mail empfangen” atveriet “POP3/IMAP” un ieslēdziet “POP3- und IMAP-Zugriff erlauben”.
    Ar divpakāpju pieteikšanos: sadaļā “Account verwalten”, “Login & Sicherheit”, “App-Passwörter” izveidojiet lietotnes paroli un ierakstiet to zemāk GMX paroles vietā.
    GMX pēc ilgas nelietošanas šo piekļuvi izslēdz. Ja Setaright vēlāk nevar savienoties, ieslēdziet to atkal.
provider-steps-webde =
    Datorā piesakieties web.de. Noklikšķiniet uz apļa ar saviem iniciāļiem, tad uz “E-Mail-Einstellungen”.
    Sadaļā “E-Mail empfangen” atveriet “POP3/IMAP” un ieslēdziet “POP3- und IMAP-Zugriff erlauben”.
    Ar divpakāpju pieteikšanos: sadaļā “Account verwalten”, “Login & Sicherheit”, “App-Passwörter” izveidojiet lietotnes paroli un ierakstiet to zemāk WEB.DE paroles vietā.
    WEB.DE pēc ilgas nelietošanas šo piekļuvi izslēdz. Ja Setaright vēlāk nevar savienoties, ieslēdziet to atkal.
provider-steps-gmail =
    Vienkāršākais: izmantojiet augšā Gmail pogu. Tad parole šeit nav vajadzīga.
    Lai lietotu paroli: Google kontā ieslēdziet verifikāciju divās darbībās.
    Izveidojiet lietotnes paroli vietnē myaccount.google.com/apppasswords un ierakstiet to zemāk.
provider-steps-icloud =
    Piesakieties account.apple.com. Divu faktoru autentifikācijai jābūt ieslēgtai.
    Sadaļā “Sign-In and Security” izvēlieties “App-Specific Passwords” un izveidojiet paroli.
    Ierakstiet šo paroli zemāk, nevis Apple konta paroli.
provider-steps-mailbox =
    Vietnē mailbox.org noklikšķiniet uz zobrata, tad “Alle Einstellungen”, “Sicherheit”, “E-Mail-App-Passwörter”.
    Izveidojiet paroli IMAP un SMTP un ierakstiet to zemāk. Ar divpakāpju pieteikšanos tā ir obligāta, citādi der arī parastā parole.
provider-steps-t-online =
    Piesakieties Telekom Kundencenter. Atveriet “Profil verwalten”, “Login-Daten”, “Weitere Passwörter”.
    Tur iestatiet “Passwort für E-Mail-Programme”. Tai nevajadzētu sakrist ar jūsu Telekom pieteikšanās paroli. Ierakstiet to zemāk.
    No ārzemēm Telekom ļauj sūtīt un saņemt pastu tikai savā Mail lietotnē vai E-Mail Center, tāpēc ceļojuma laikā Setaright var nespēt pieslēgties.
provider-steps-posteo =
    Posteo tīmekļa pastā atveriet iestatījumus, tad “My account”, “Password and security”.
    Sadaļā “App passwords” izveidojiet paroli un apstipriniet ar savu Posteo paroli. Nokopējiet to uzreiz: Posteo to parāda tikai vienu reizi.
    Ierakstiet to zemāk. Ja ieslēgta “papildu e-pasta konta aizsardzība” (“additional email account protection”), tā ir vajadzīga; citādi der arī parastā Posteo parole.
provider-steps-yahoo =
    Atveriet Yahoo konta drošības lapu: login.yahoo.com/account/security.
    Sadaļā “External connections” izvēlieties “Create app password”, piešķiriet nosaukumu un ģenerējiet to.
    Ierakstiet šo paroli zemāk.

suggest-button = Ieteikt atbildes
suggest-intro = Atbilžu palīgs šajā datorā var ieteikt atbildes uz uzņēmuma jautājumu. Jūs izvēlaties vienu un varat to vēl mainīt. Nekas netiek nosūtīts.
suggest-working = Palīgs lasa jautājumu. Tas var aizņemt minūti.
suggest-pick = Izmantot šo atbildi
suggest-not-possible = Atbildes var ieteikt tikai nenosūtītai atbildei uz uzņēmuma jautājumu.
suggest-no-helper = Atbilžu palīgs nav ieslēgts. Ieslēdziet to iestatījumos, lai saņemtu ieteiktas atbildes, vai uzrakstiet atbildi paši.
suggest-failed = Šoreiz palīgs nevarēja ieteikt atbildi. Lūdzu, uzrakstiet to paši.
