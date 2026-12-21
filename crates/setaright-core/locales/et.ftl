# Machine-translated from en.ftl on 12 November 2026; not yet reviewed by a native speaker.
# Setaright, Estonian. Message IDs are shared by all languages.

app-name = Setaright

## The nine fixed labels for a company's reply, with one line each.
label-auto_reply = Automaatvastus
label-auto_reply-desc = Eemalolekuteade või automaatne kättesaamisteade.
label-acknowledged = Kättesaamine kinnitatud
label-acknowledged-desc = Ettevõte on taotluse kätte saanud, rohkem midagi.
label-id_requested = Isikutuvastust küsitud
label-id_requested-desc = Ettevõte soovib tõendit selle kohta, kes Te olete.
label-clarification_requested = Vastusküsimus
label-clarification_requested-desc = Ettevõte vajab Teilt mõnda täpsustust.
label-extension_claimed = Lisaaega nõutud
label-extension_claimed-desc = Ettevõte pikendab tähtaega.
label-answered = Vastatud
label-answered-desc = Ettevõte on andmed andnud.
label-refused = Keeldutud
label-refused-desc = Ettevõte keeldub taotlusest.
label-deleted = Kustutatud
label-deleted-desc = Ettevõte kinnitab kustutamist.
label-unclear = Ebaselge
label-unclear-desc = Ei sobi ühegi ülaltooduga.

## Kinds of letter.
kind-access = Juurdepääsutaotlus
kind-erasure = Kustutamistaotlus
kind-reminder = Meeldetuletus
kind-id_reply = Vastus isikutuvastuse küsimisele
kind-clarification_reply = Vastus ettevõtte küsimusele

## Where a request stands.
due-on = Tähtaeg { $date }
overdue-days = { $days ->
    [one] tähtaeg ületatud { $days } päeva võrra
   *[other] tähtaeg ületatud { $days } päeva võrra
}
days-left = { $days ->
    [one] jäänud { $days } päev
   *[other] jäänud { $days } päeva
}
waiting-for-proof = Ootame Teie isikutõendit
closed = Suletud
overdue-note = „Tähtaeg ületatud“ näitab, mida kalender ütleb, mitte seda, et ettevõte oleks seadust rikkunud.

## Who decided a label.
decided-rules = Reeglid
decided-model = Kohalik tehisintellekt
decided-person = Teie
decided-nobody = Mitte keegi
confirmed-by-you = Teie kinnitatud
not-confirmed = kinnitamata

## Settings.
setting-local-ai-on = Kindlad reeglid ja kohalik tehisintellekt
setting-local-ai-off = Ainult kindlad reeglid, ilma tehisintellektita
setting-mail-check-on-request = Ainult siis, kui klõpsan „Kontrolli posti“
setting-mail-check-every-6-hours = Avamisel ja iga 6 tunni järel

## Sending.
send-button = Saada: { $company }
read-all-checkbox = Olen kogu taotluse läbi lugenud.
nothing-sent = Midagi ei ole saadetud.

## Dates. Months and weekdays by number (1 = January, 1 = Monday).
month-1 = jaanuar
month-2 = veebruar
month-3 = märts
month-4 = aprill
month-5 = mai
month-6 = juuni
month-7 = juuli
month-8 = august
month-9 = september
month-10 = oktoober
month-11 = november
month-12 = detsember
month-name-1 = jaanuar
month-name-2 = veebruar
month-name-3 = märts
month-name-4 = aprill
month-name-5 = mai
month-name-6 = juuni
month-name-7 = juuli
month-name-8 = august
month-name-9 = september
month-name-10 = oktoober
month-name-11 = november
month-name-12 = detsember
month-short-1 = jaan
month-short-2 = veebr
month-short-3 = märts
month-short-4 = apr
month-short-5 = mai
month-short-6 = juuni
month-short-7 = juuli
month-short-8 = aug
month-short-9 = sept
month-short-10 = okt
month-short-11 = nov
month-short-12 = dets
weekday-1 = esmaspäev
weekday-2 = teisipäev
weekday-3 = kolmapäev
weekday-4 = neljapäev
weekday-5 = reede
weekday-6 = laupäev
weekday-7 = pühapäev
date-short = { $day }. { $month }
date-medium = { $day }. { $month } { $year }
date-long = { $weekday }, { $day }. { $month } { $year }

## Navigation and the top bar.
nav-overview = Ülevaade
nav-new = Uus taotlus
nav-companies = Ettevõtted
nav-details = Teie andmed
nav-settings = Seaded
check-mail = Kontrolli posti
checked-at = Posti kontrolliti viimati { $time }
checked-never = Posti ei ole veel kontrollitud
check-mail-done = { $count ->
    [0] Uusi vastuseid ei ole.
    [one] 1 uus vastus.
   *[other] { $count } uut vastust.
}

## Overview.
overview-title = { $count ->
    [0] Täna ei vaja midagi Teie tähelepanu
    [one] Täna vajab üks asi Teie tähelepanu
   *[other] Täna vajab { $count } asja Teie tähelepanu
}
todo-reply = { $company } on vastanud.
todo-reply-suggest = { $company } on vastanud. Kohalik tehisintellekt soovitab: „{ $label }“.
todo-reply-when = Vastus kuupäevast { $date }
todo-reply-action = Loe vastus
todo-overdue = Ettevõtte { $company } tähtaeg möödus { $date }.
todo-overdue-when = Viimane vastus: { $label }, { $date }
todo-overdue-when-none = Vastust pole siiani tulnud
todo-overdue-action = Koosta meeldetuletus
todo-answer-action = Koostage oma vastus
todo-draft = Teie kirja ettevõttele { $company } ei ole saadetud.
todo-draft-when = Mustand kuupäevast { $date }
todo-draft-action = Vaata üle ja saada
home-action-view = Vaata
your-requests = Teie taotlused
count-open-done = Avatud { $open }   Valmis { $done }
column-company = Ettevõte
column-status = Olek
today-marker = täna
sub-sent = { $kind }, saadetud { $date }
sub-draft = { $kind }, mustand kuupäevast { $date }
lane-not-sent = pole veel saadetud
deadline-on = Tähtaeg { $date }
status-reply-waits = Vastus ootab Teid
status-not-sent = Saatmata
status-answered-on = { $date }, { $who }
legend-running = Tähtaeg kulgeb
waiting-for-answer = Ootab Teie vastust
legend-overdue = Tähtaeg möödas
legend-reply-confirmed = Vastus, Teie kinnitatud
legend-reply-waiting = Vastus, ootab Teid
no-requests = Taotlusi veel ei ole. Koostage esimene valikust „Uus taotlus“.

## Reply review.
reply-title = Vastus ettevõttelt { $company }
reply-meta-from = Saatja
reply-meta-on = Kuupäev
reply-meta-subject = Teema
label-heading = Silt
ai-suggests = Kohalik tehisintellekt soovitab
suggestion-basis = Põhineb märgitud lausel. See ei loe midagi, kuni Te ei nõustu.
accept-suggestion = Jah, { $label }
classify-otherwise = Vali teine silt
confirm-label = Kinnita: { $label }
set-label = Määra see silt
marked-note = Märgitud lause on see, millel silt põhineb.
quote-outside = Tsitaati ülaltoodud tekstis ei ole; see pärineb teemareast või päisest: { $quote }
quote-removed-note = Teie enda kiri, mida vastuses tsiteeritakse, on peidetud.
hidden-text-note = See e-kiri peidab teksti, mida meiliprogramm ei näitaks. Seda ei loetud. Seal on kirjas:
no-suggestion-note = Kindlad reeglid ei leidnud selget lauset. Palun lugege vastus läbi ja valige.
labels-fixed-note = Ainult kinnitatud sildid nihutavad tähtaega või sulgevad taotluse. Sildid on kindel loend; Setaright ei anna nõu, mida edasi teha.
label-saved = Silt salvestatud.
back-to-overview = Ülevaade

## Letter.
letter-not-sent = Pole veel saadetud
letter-sent-on = Saadetud { $date }
field-to = Saaja
field-from = Saatja
field-subject = Teema
field-address-from = Saatja aadress
field-text = Kirja tekst
letter-whole = Ülaltoodud tekst on kogu sõnum. Kirja teksti on lisatud ainult Teie nimi, aadress, ettevõte, kuupäevad ja Teie märgitud andmed; Setaright ei kirjuta ega muuda lauseid.
letter-details-title = Need andmed lähevad kirja
letter-details-always = Teie nimi ja praegune aadress on alati kirjas.
letter-details-minimal = Ainult nii palju, kui ettevõte vajab Teid leidmiseks. Mida Te ei märgi, seda ettevõte ei saa teada.
letter-details-none = Muid andmeid ei ole salvestatud. Jaotises „Teie andmed“ saate lisada vanu e-posti aadresse ja endisi aadresse.
letter-details-sender = aadress, millelt see kiri saadetakse
letter-details-updated = Kiri on muutunud. Palun lugege see uuesti täielikult läbi.
goes-via = See saadetakse Teie postkastist { $account } ({ $host }).
goes-by-post = Sellel firmal pole kataloogis e-posti aadressi, seega läheb kiri postiga. Setaright salvestab selle PDF-ina: printige see välja, allkirjastage ja saatke ära.
pdf-button = Salvesta PDF-ina printimiseks
pdf-saved = Salvestatud: { $file }. Printige, allkirjastage ja saatke ära, seejärel märkige saatmise päev.
posted-title = Saadetud?
posted-intro = Ühekuuline tähtaeg loetakse kirja saatmise päevast.
posted-label = Saadetud
posted-button = Märgi saadetuks
posted-done = Märgitud: saadetud { $date }. Tähtaeg loetakse sellest päevast.
posted-date-bad = Sisestage kirja saatmise päev: mitte tulevikus ega enne kirja kuupäeva.
by-post-short = postiga (prinditav kiri)
by-post-note = Kataloogis pole e-posti aadressi: kiri läheb postiga. Setaright teeb sellest prinditava PDF-i.
keep-draft = Jäta mustandiks
must-tick = Märkige esmalt ruut: midagi ei saadeta, kui ei ole kogu kirja läbi loetud.
letter-changed = Ei saadetud: kiri muutus pärast selle ekraani avamist. Lugege see uuesti läbi.
letter-sent = Saadetud. Sõnum on salvestatud koos oma taotlusega.

## Countries (ISO codes as the company directory uses them).
country-at = Austria
country-be = Belgia
country-bg = Bulgaaria
country-cy = Küpros
country-cz = Tšehhi
country-de = Saksamaa
country-dk = Taani
country-ee = Eesti
country-es = Hispaania
country-fi = Soome
country-fr = Prantsusmaa
country-gr = Kreeka
country-hr = Horvaatia
country-hu = Ungari
country-ie = Iirimaa
country-it = Itaalia
country-lt = Leedu
country-lu = Luksemburg
country-lv = Läti
country-mt = Malta
country-nl = Madalmaad
country-pl = Poola
country-pt = Portugal
country-ro = Rumeenia
country-se = Rootsi
country-si = Sloveenia
country-sk = Slovakkia
country-is = Island
country-li = Liechtenstein
country-no = Norra
country-ch = Šveits
country-gb = Ühendkuningriik

## Set-up.
setup-welcome = Tere tulemast Setaright'i kasutama
setup-intro = Selle abil küsite ettevõtetelt, milliseid andmeid nad Teie kohta hoiavad, ja laske need kustutada. Kõik jääb sellesse arvutisse.
setup-step-countries = Riigid
setup-step-mailboxes = Postkastid
setup-step-details = Teie andmed
setup-step-ai = Kohalik tehisintellekt
setup-step-found = Leia ettevõtteid (valikuline)
language-menu = Keel
language-machine-short = masintõlge
language-machine-note = See keel on tõlgitud masinaga ja emakeelne kõneleja ei ole seda veel kontrollinud.
countries-title = Kus Teil on kontod või lepingud?
countries-intro = Kõigepealt riik, kus elate, seejärel iga riik, kus ostate, Teil on konto või kus varem elasite.
country-add = Lisa riik …
country-home = kodu
directory-title = Ettevõtete kataloog
directory-none = Pole veel alla laaditud. Datenanfragen.de avaldab umbes 3000 ettevõtte aadressid andmekaitsetaotluste jaoks, vabalt taaskasutatavana (CC0), umbes 2 MB. Hilisem otsimine ei anna ühelegi serverile midagi teada.
directory-have-undated = { $count } ettevõtet Teie riikide jaoks (kokku { $total }).
directory-download = Laadi kataloog alla
directory-have = { $count } ettevõtet Teie riikide jaoks (kokku { $total }), seisuga { $date }.
directory-local-note = Kataloog jääb sellesse arvutisse. Selles otsimine ei anna ühelegi serverile teada, milliseid ettevõtteid Te vaatate.
mailboxes-title = Teie postkastid
mailboxes-intro = Lisage iga postkast, mille olete ettevõtetele andnud, ka vanad. Vastused tulevad sinna, kust Te kirjutasite.
mailboxes-reads-only = Setaright loeb ainult vastuseid Teie taotlustele ega muuda midagi: midagi ei kustutata, ei teisaldata ega märgita loetuks.
mailbox-add = Lisa postkast
mailbox-email = E-posti aadress
mailbox-password = Parool või rakenduse parool
mailbox-password-note = Salvestatakse selle arvuti paroolihoidlasse, mitte kunagi faili.
mailbox-connect = Ühenda ja kontrolli
mailbox-hand-only = Ühendust ei ole: saadan kirjad oma meiliprogrammist
mailbox-checked = Ühendatud. Lugemine ja saatmine töötavad; postkastis ei muudetud midagi.
mailbox-remove = Eemalda
mailbox-none = Postkasti veel ei ole.
mailbox-not-email = „{ $email }“ ei ole e-posti aadress.
mailbox-email-first = Sisestage kõigepealt ülal postkasti e-posti aadress ja klõpsake siis uuesti.
mailbox-exists = { $email } on juba olemas.
mailbox-needs-name = Sisestage esmalt oma nimi jaotises „Teie andmed“; see on iga kirja saatja.
how-password = parool
how-browser = brauserisse sisselogimine
how-hand-only = ühendust ei ole: kirjad antakse üle Teie meiliprogrammile
details-title = Mille järgi võivad ettevõtted Teid tunda?
details-intro = Ettevõtted otsivad oma andmetest nende andmete järgi. Unustatud vana e-posti aadress võib olla võtmeks tervele kliendikontole. Salvestatakse ainult siin; kiri sisaldab ainult seda, mille Te valite.
kind-name = Nimed
kind-email = E-posti aadressid
kind-address = Postiaadressid
kind-phone = Telefoninumbrid
kind-birthdate = Sünniaeg
detail-add = Lisa
detail-note = Märkus (valikuline)
detail-remove = Eemalda
ai-title = Kuidas vastuseid sildistada?
ai-on-desc = Kindlad reeglid tunnevad ära selged laused. Ülejäänu puhul loeb keelemudel selles arvutis vastuse läbi ja soovitab silti koos lausega, millel see põhineb. Mudel (3 kuni 5 GB) jääb sellesse arvutisse ja töötab ainult vastuse lugemise ajal; midagi ei lahku arvutist.
ai-off-desc = Selged laused tuntakse ära; kõik muu tuleb Teile lugemiseks ja sildistamiseks. Alla laadida pole vaja midagi.
setup-back = Tagasi
setup-next = Edasi
setup-finish = Lõpeta seadistus
setup-later = Kõike saate hiljem muuta jaotises Seaded.

## New request.
new-title = Uus taotlus
new-intro = Kellele soovite kirjutada?
search-company = Otsi ettevõtet või kaubamärki
search-none = Ettevõtet ei leitud. Proovige teist nime või näidake ka teiste riikide ettevõtteid.
search-hint = Otsitakse ainult selles arvutis olevast kataloogist, Teie riikide jaoks.
want-title = Mida soovite?
want-access = Öelge, mida teil on
want-access-desc = Milliseid andmeid te minu kohta hoiate, kust need pärinevad ja milleks? (IKÜM art 15)
want-erasure = Kustutage minu andmed
want-erasure-desc = Kustutage minu andmed. (IKÜM art 17)
draft-button = Kirjuta taotlus
no-email-in-record = Sellel firmal pole kataloogis ei e-posti ega postiaadressi; Setaright ei saa talle kirjutada.
need-mailbox = Lisage esmalt postkast (Seaded), et kirjal oleks saatja.
send-from = Saada postkastist
send-from-note = Kiri saadetakse sellest postkastist ja vastus tuleb sinna tagasi. Parim on postkast, mille aadressi järgi ettevõte Teid tunneb.

## One request.
history-title = Ajalugu
history-sent = { $kind } saadetud
history-reply = Vastus: { $label }
history-due = Tähtaeg
history-today = Täna
how-computed = Kuidas see arvutati

## Companies.
companies-title = Ettevõtted
companies-count = { $count } ettevõtet selle arvuti kataloogis.
update-check = Otsi uut versiooni
update-current = Teil on praegune versioon. Midagi ei laaditud alla.
update-new = Uus versioon kuupäevast { $date }: { $added } uut, { $changed } muudetud, { $removed } eemaldatud.
update-apply = Võta uus versioon kasutusele
update-applied = Kataloog on uuendatud. Teie enda parandused säilitati.

## Finding companies in your mailboxes (optional).
found-title = Leia ettevõtteid oma postkastidest
found-intro = Setaright saab leida, millised kataloogi ettevõtted on Teile kirjutanud. Loetakse ainult saabunud kirjade saatjat ja kuupäeva: mitte teemat, mitte teksti, mitte manuseid. Midagi ei muudeta ja tulemus jääb sellesse arvutisse, kuni Te selle kustutate.
found-scan = Loe saatjad ja kuupäevad
found-scan-again = Loe uuesti
found-scanning = Saatjate lugemine …
found-summary = Kuupäeval { $date } loeti { $mailboxes ->
        [one] ühes postkastis
       *[other] { $mailboxes } postkastis
    } { $messages ->
        [one] ühe sõnumi
       *[other] { $messages } sõnumi
    } saatja ja kuupäev. { $companies ->
        [0] Nende hulgas ei ole ühtegi kataloogi ettevõtet.
        [one] Nende hulgas on üks kataloogi ettevõte.
       *[other] Nende hulgas on { $companies } kataloogi ettevõtet.
    }
found-col-company = Ettevõte
found-col-wrote-to = Kirjutas aadressile
found-col-last = Viimane kiri
found-already = Taotlus on olemas
found-no-email = E-posti aadressi pole teada
found-more = … näita rohkem
found-not-preticked = Midagi ei ole ette märgitud: Te otsustate, milline ettevõte taotluse saab.
found-nothing-sent-title = Siin ei saadeta midagi.
found-nothing-sent = Midagi ei saadeta veel. Kontrollite iga taotlust enne saatmist.
found-draft-button = Loo mustandid
found-none-ticked = Palun märkige vähemalt üks ettevõte.
found-not-in-result = „{ $slug }“ ei ole tulemuses.
found-drafted = { $count ->
        [0] Ühtegi mustandit ei loodud.
        [one] Loodi üks mustand.
       *[other] Loodi { $count } mustandit.
    } Midagi ei saadetud; mustandid on ülevaates.
found-skipped-no-email = Kataloogis pole ei e-posti ega postiaadressi, seega mustandit pole: { $names }
found-skipped-already = Juba küsitud, seega mustandit ei ole: { $names }
found-clear = Kustuta tulemus
found-cleared = Tulemus kustutatud.
found-empty = Ühtegi kataloogi ettevõtet ei leitud.
found-need-mailbox = See vajab postkasti, millel on ühendus. Setaright ei saa postkaste ilma selleta lugeda.
found-need-directory = Laadige esmalt ettevõtete kataloog (samm „Riigid“ või jaotis „Ettevõtted“).

## Settings.
settings-title = Seaded
settings-language = Keel
settings-countries = Riigid
settings-ai = Vastuste sildistamine
settings-mail-check = Uus post
settings-updates = Uuendused
update-this-version = See on Setaright { $version }.
update-check-now = Kontrolli kohe
setting-update-check-on-request = Ainult siis, kui klõpsan „Kontrolli kohe“
setting-update-check-weekly = Kord nädalas, rakenduse avamisel
update-privacy = Setaright küsib GitHubilt ainult uusima versiooni numbrit. Sinu ega sinu taotluste kohta ei saadeta midagi ning midagi ei laadita ega paigaldata iseenesest.
update-newest = Sul on uusim versioon ({ $version }).
update-available = Ilmunud on versioon { $version } (sul on { $current }). Laadi see alla GitHubist ja paigalda selle asemel; sinu taotlused ja seaded jäävad sellesse arvutisse.
update-open-page = Ava allalaadimisleht
update-failed = GitHubiga ei saanud ühendust. Kontrolli internetiühendust ja proovi uuesti.
settings-saved = Salvestatud.

## How a deadline was worked out, by rule.
rule-one_month_from_receipt = Üks kuu taotluse saabumise päevast (IKÜM art 12 lõige 3).
rule-moved_to_next_working_day = Viimane päev langes nädalavahetusele või pühale, seega nihkub see järgmisele tööpäevale.
rule-unconfirmed_replies_ignored = Vastuseid, mida Te ei ole kinnitanud, ei arvestata.
rule-acknowledgement_does_not_move_the_date = Kättesaamise kinnitus ei nihuta kuupäeva.
rule-closed_by_reply = Teie kinnitatud vastus sulgeb taotluse.
rule-overdue = Viimane päev on möödas ilma taotluse sulgeva vastuseta.
rule-extension_notice_within_first_month_three_months_total = Ettevõte nõudis lisaaega esimese kuu jooksul: kokku kolm kuud.
rule-extension_notice_after_first_month_not_applied = Ettevõte nõudis lisaaega pärast esimese kuu lõppu; seda ei rakendata.
rule-extension_reasons_not_checked = Seda, kas lisaaja põhjused peavad paika, ei kontrollita.
rule-id_requested_period_not_running = Ettevõte küsis isikutõendit; ühtegi kuupäeva ei arvestata, kuni Te seda ei esita.
rule-id_requested_new_month_from_proof = Täis uus kuu arvestatakse päevast, mil esitasite isikutõendi.
rule-id_request_effect_on_period_is_unsettled = Seadus ei ütle selgelt, kuidas isikutuvastuse küsimine tähtaega mõjutab; Setaright võtab ettevaatliku tõlgenduse.
rule-clarification_waiting_for_your_answer = Ettevõte ootab Teie vastust. Näidatud tähtaeg eeldab, et tähtaeg jookseb edasi; seaduses pole selge, kas vastuküsimus selle peatab.
rule-clarification_date_shown_both_ways = Seaduses pole selge, kas vastuküsimus peatas tähtaja jooksmise, seepärast näidatakse mõlemat kuupäeva: esimest, kui tähtaeg jooksis edasi, teist, kui see oli peatatud kuni Teie vastuseni. Taotlus loetakse tähtaja ületanuks alles pärast hilisemat.
history-due-paused = Tähtaeg, kui jooksmine peatati
rule-clarification_requested_effect_on_period_not_modelled = Vastusküsimus võib tähtaega mõjutada; Setaright seda ei arvesta.

## Texts the engine reports as fixed kinds (A0c)

note-webform = Kirje järgi võtab ettevõte taotlusi vastu oma veebivormi kaudu.
note-webform-at = Kirje järgi võtab ettevõte taotlusi vastu oma veebivormi kaudu: { $url }
note-other-medium = Kirje järgi soovib ettevõte taotlusi { $medium } teel, mitte e-postiga.
medium-letter = kirja
medium-fax = faksi
note-id-document = Kirje järgi küsib see ettevõte iga taotluse puhul isikut tõendavat dokumenti.
note-wants = Kirje loetleb, mida ettevõte Teie tuvastamiseks vajab: { $list }.
note-optional = { $item } (valikuline)
note-special-text = Kirje nimetab projekti Datenanfragen.de erilist taotlusteksti ({ $names }). Setaright'il seda teksti ei ole; kiri on üldine, mis viitab IKÜM-ile.
note-comment = Kirje märkus: { $comment }
note-scraped = Kirje kvaliteet: kogutud masinaga, inimene ei ole kontrollinud.
note-imported = Kirje kvaliteet: võetud teisest andmekogust.
note-from-list = Loendist: { $source }. Setaright ei ole kontrollinud.

address-from-directory = ettevõtete kataloog, kirje „{ $slug }“
address-from-directory-source = ettevõtete kataloog, kirje „{ $slug }“ ({ $source })
address-from-typed = Teie sisestatud
address-from-request = aadress, kuhu taotlus saadeti
address-from-reply = vastuse nr { $number } saatja

text-built-in = Sisseehitatud tekst, { $kind }, { $language }
text-own = Teie oma tekst, { $kind }, { $language }
text-edited = { $name }, Teie muudetud
letter-language-de = saksa keel
letter-language-en = inglise keel
letter-language-cs = tšehhi keel
letter-language-el = kreeka keel
letter-language-es = hispaania keel
letter-language-fr = prantsuse keel
letter-language-hr = horvaadi keel
letter-language-it = itaalia keel
letter-language-nl = hollandi keel
letter-language-pt = portugali keel
letter-language-ro = rumeenia keel
letter-language-sv = rootsi keel

mail-problem-unreachable = Serverit ei õnnestunud kätte saada. Kas serveri nimi ja port on õiged ning kas arvuti on võrgus?
mail-problem-tls = Krüptitud ühendust ei õnnestunud luua.
mail-problem-login = Teenusepakkuja lükkas sisselogimise tagasi: vale parool, IMAP välja lülitatud või on vaja rakenduse parooli.
mail-problem-sending = Lugemine töötab, kuid saatmisserver lükkas sisselogimise tagasi.
mail-problem-no-password = Selle postkasti parooli ei ole paroolihoidlas. Eemaldage postkast ja lisage see uuesti.
mail-problem-no-store = Selles arvutis ei ole paroolihoidlat saadaval (Linuxis näiteks GNOME Keyring või KWallet). Ilma selleta ei saa Setaright parooli ega sisselogimisvõtit ei hoida ega lugeda.
mail-problem-other = Postkasti kontrollimine ebaõnnestus.
mail-problem-detail = Tehniline üksikasi: { $detail }
provider-unknown = Setaright ei tea selle teenusepakkuja serverinimesid. Sisestage need jaotises „IMAP / SMTP“.

provider-hint-gmx = Lülitage esmalt GMX-i seadetes sisse POP3/IMAP-juurdepääs. GMX lülitab selle pika kasutamatuse järel uuesti välja.
provider-hint-webde = Lülitage esmalt WEB.DE seadetes sisse POP3/IMAP-juurdepääs. WEB.DE lülitab selle pika kasutamatuse järel uuesti välja.
provider-hint-gmail = IMAP on alati sees. Parooliga sisselogimiseks on vaja kaheastmelist kinnitamist ja rakenduse parooli; Google ütleb, et rakenduste paroole ei soovitata.
provider-hint-icloud = Looge oma Apple'i konto jaoks rakendusespetsiifiline parool ja kasutage seda siin.
provider-hint-t-online = Meiliprogrammid vajavad eraldi parooli „Passwort für E-Mail-Programme“, mis määratakse Telekomi klienditeeninduses.
provider-hint-mailbox = Kasutajanimi on põhiaadress. Kaheastmelise sisselogimise korral on vaja rakenduse parooli.
provider-hint-posteo = Kasutajanimi on täielik Posteo aadress. Looge rakenduse parool ja kasutage seda mõlema serveri jaoks.
provider-hint-microsoft = Microsoft ei võta meiliprogrammidelt enam paroole vastu (alates 16. septembrist 2024). Kasutage valikut „Logi sisse brauseris“: logite sisse Microsofti enda lehel. Lülitage esmalt Outlook.com-is sisse Seaded, Meil, Edastamine ja IMAP, „Luba seadmetel ja rakendustel kasutada IMAP-i“.
provider-hint-yahoo = Looge oma Yahoo või AOL-i konto turvaseadetes rakenduse parool ja kasutage seda siin.
provider-hint-orange = Väidetavalt: lülitage konto turvaseadetes sisse POP/IMAP-juurdepääs (võib vajada kodust Livebox-võrku) ja looge parool kolmandate osapoolte meiliprogrammide jaoks.
provider-hint-libero = Kaheastmelise sisselogimise korral vajab Libero rakendusespetsiifilist parooli („Password Sicura specifica per app“). Väidetavalt võib IMAP olla tasuta kontodel piiratud.
provider-hint-wp = Väidetavalt: lülitage IMAP sisse jaotises Opcje > IMAP/POP; kaheastmelise sisselogimise korral kasutage meiliprogrammide parooli.
provider-hint-onet = Väidetavalt: lülitage IMAP sisse jaotises Ustawienia > Konto; kaheastmelise sisselogimise korral kasutage rakenduse parooli.
provider-hint-interia = Väidetavalt: määrake „korzystam z programu pocztowego“ väärtuseks TAK. Kaheastmeline sisselogimine blokeerib väidetavalt meiliprogrammid täielikult.
provider-hint-seznam = Kaheastmelise sisselogimise korral vajab Seznam meiliprogrammide jaoks eraldi juurdepääsuparooli. Brauseris sisselogimine on Seznamis olemas, kuid Setaright'is veel mitte.
provider-hint-tuta = Tuta ei lase ühtegi meiliprogrammi postkasti. Valige „Ühendust ei ole“: Setaright valmistab iga kirja ette ja Te saadate selle Tutast.
provider-hint-proton = Proton laseb meiliprogramme sisse ainult Proton Bridge'i kaudu tasulistes pakettides. Ilma selleta valige „Ühendust ei ole“.

## What the engine refuses, in your words (A0c).
problem-other = See ei õnnestunud.
problem-detail-not-yours = See andmeüksus ei ole Teie oma või on see igas kirjas niikuinii olemas.
problem-already-sent = See kiri on juba saadetud ja seda ei saa muuta.
problem-saved-for-mail-program = See kiri salvestati Teie meiliprogrammi jaoks ja seda ei saa enam muuta. Tehke uus mustand.
problem-details-requests-only = Andmeid saab valida ainult juurdepääsu- ja kustutamistaotlustele.
problem-draft-edited = See kiri ei vasta enam oma tekstile: seda on muudetud või on tekst või Teie andmed vahepeal muutunud. Andmete valimiseks tehke uus mustand.
problem-answer-gap = Kirjas on ikka veel märgitud lünk. Kirjutage esmalt sinna oma vastus; seejärel saab kirja saata.
problem-no-details-place = Teie enda kirjatekstis ei ole kohta lisaandmetele. Pange { "{{details}}" } eraldi reale sinna, kuhu need kuuluvad.
problem-letter-needs-name = Kiri vajab Teie nime. Lisage see jaotises „Teie andmed“.
problem-letter-needs-address = Kiri vajab Teie postiaadressi. Lisage see jaotises „Teie andmed“.
problem-letter-needs-company = Kiri vajab ettevõtte nime.
problem-empty = Palun sisestage esmalt midagi.
problem-detail-kind = Setaright ei tunne seda andmeliiki.
problem-not-email = „{ $value }“ ei ole e-posti aadress.
problem-detail-exists = „{ $value }“ on juba olemas.
problem-directory-empty = Ettevõtete kataloog on tühi. Laadige see jaotises „Ettevõtted“.
problem-record-no-email = Kataloogis pole ettevõtte { $company } kohta ei e-posti ega postiaadressi; Setaright ei saa talle kirjutada. Midagi ei koostatud.
problem-publisher-http = Datenanfragen.de vastas veaga HTTP { $code }. Midagi ei muudetud.
problem-directory-shrank = Uues versioonis on ainult { $new } ettevõtet praeguse { $now } vastu. See näib vigane, seega ei muudetud midagi.
problem-directory-unreadable = Avaldatud kataloogi ei õnnestunud lugeda. Midagi ei muudetud.
problem-not-overdue = See taotlus ei ole veel tähtaja ületanud. Meeldetuletust pakutakse, kui tähtaeg on möödunud.
problem-no-connection = Postkastil { $account } ei ole ühendust; Setaright ei saa sealt saata. Saatke kiri oma meiliprogrammist.
directory-problem = Kataloogi ei õnnestunud laadida. Kas arvuti on võrgus?

## Local AI in the app (A6).
ai-read = { $count ->
        [one] Kohalik tehisintellekt luges ühe vastuse, mille kindlad reeglid lahtiseks jätsid.
       *[other] Kohalik tehisintellekt luges { $count } vastust, mille kindlad reeglid lahtiseks jätsid.
    } Selle soovitused loevad ainult siis, kui Te nendega nõustute.
ai-no-model = Kohalik tehisintellekt on sees, kuid mudelit ei ole seadistatud (Seaded). Mida kindlad reeglid lahtiseks jätsid, ootab Teid ilma soovituseta.
ai-not-started = Kohalikku tehisintellekti ei õnnestunud käivitada. Mida kindlad reeglid lahtiseks jätsid, ootab Teid ilma soovituseta.
ai-model-ready = Mudel: { $file } ({ $size } GB), selles arvutis. See käivitatakse ainult siis, kui vastus seda vajab, ja peatatakse pärast.
ai-model-missing = Mudelit pole veel seadistatud. Laadige üks alla ühe klõpsuga või sisestage mudelifaili (.gguf) asukoht.
ai-no-runner = Programmi llama.cpp („llama-server“) ei leitud sellest arvutist.
ai-engine-packed = Tehisintellekti programm: llama.cpp { $version }, rakendusse sisse ehitatud.
ai-engine-other = Tehisintellekti programm: llama.cpp { $version }, asukohast { $path }.
ai-model-no-file = Asukohas { $path } ei ole faili.
ai-model-path = Mudelifail (.gguf)
ai-model-save = Salvesta

## Record notes next to a letter (A9).
letter-record-notes = Mida ettevõtete kataloog ütleb
letter-record-notes-hint = Ainult teadmiseks: Setaright ei muuda selle põhjal kirjas midagi.

## Server settings from Thunderbird's database (M6).
mailbox-checked-ispdb = Ühendatud. Lugemine ja saatmine töötavad; postkastis ei muudetud midagi. Serveriseaded pärinevad Thunderbirdi andmebaasist ({ $provider }); äsjane sisselogimine kinnitas need.
mailbox-ispdb-unchecked = Serveriseaded pärinevad Thunderbirdi andmebaasist ({ $provider }) ja Setaright ei ole neid kontrollinud. Teisi saate sisestada jaotises „IMAP / SMTP“.

## Browser sign-in in the app (M1).
signin-button = Logi sisse brauseris
signin-microsoft = Logi sisse Outlook.com / Hotmailiga
signin-google = Logi sisse Gmailiga
signin-no-address = Teenusepakkuja ei öelnud, millise aadressiga Te sisse logisite. Midagi ei salvestatud. Sisestage aadress ülal ja logige uuesti sisse.
signin-other-address = Logisite sisse kui { $signed }, kuid ülal on { $typed }. Midagi ei salvestatud. Tühjendage väli või sisestage aadress, millega sisse logisite.
signin-waiting = Ootan brauseris sisselogimist …
signin-note = Teenuste Outlook.com, Hotmail, Live ja Gmail puhul: logite sisse teenusepakkuja enda lehel. Setaright ei näe kunagi Teie parooli; paroolihoidlas on ainult sisselogimisvõti, mille saate teenusepakkuja juures igal ajal tühistada.
signin-not-offered = Setaright'il ei ole aadressi { $email } jaoks brauserisse sisselogimist. Kasutage parooli või rakenduse parooli.
signin-not-registered = Sisselogimine teenusega { $provider } tuleb siis, kui Setaright on seal rakendusena registreeritud. Seni valige „Ühendust ei ole“ ja saatke kirjad oma meiliprogrammist.
signin-failed = Brauseris sisselogimine ei õnnestunud. Midagi ei salvestatud.
signin-no-refresh = Teenusepakkuja ei andnud püsivat sisselogimisvõtit. Midagi ei salvestatud.
mailbox-signed-in = Sisse logitud ({ $provider }). Lugemine ja saatmine töötavad; postkastis ei muudetud midagi. Setaright ei näinud kunagi Teie parooli.
problem-signin-timeout = Brauseris sisselogimist ei lõpetatud 5 minuti jooksul. Midagi ei salvestatud.
problem-signin-mismatch = Brauseri vastus ei kuulunud sellele sisselogimisele. Midagi ei salvestatud.
problem-signin-refused = Teenusepakkuja lükkas sisselogimise tagasi ({ $code }). Midagi ei salvestatud.

## Downloading the model, only on a click (A6).
ai-download = Laadi mudel alla: { $name } ({ $size } GB)
ai-download-licence = Gemma 4, Google DeepMind, Apache License 2.0. See laaditakse alla ainult Teie klõpsu peale, otse Hugging Facest, ja kontrollitakse enne kasutamist. Hugging Face näeb ainult selle arvuti aadressi.
ai-download-progress = { $done } GB { $total } GB-st alla laaditud
ai-download-cancel = Peata
ai-download-cancelled = Peatatud. Järgmine klõps jätkab sealt, kus pooleli jäi.
ai-download-done = Mudel on alla laaditud ja kontrollitud. Kohalik tehisintellekt on valmis.
ai-download-failed = Mudelit ei õnnestunud alla laadida.
ai-download-running = Mudelit laaditakse juba alla.
ai-model-delete = Kustuta mudelifail ({ $size } GB)
ai-model-deleted = Mudelifail kustutatud.

## Changing a letter yourself.
letter-edit = Muuda teksti
letter-edit-save = Salvesta muudatused
letter-edit-cancel = Tühista
letter-edit-note = Muudate ainult seda ühte kirja; sisseehitatud tekst jääb samaks. Pärast seda loete kogu kirja uuesti läbi, enne kui see saab minna.
letter-edit-subject = Teema
letter-edited = Kiri on muudetud. Palun lugege see uuesti täielikult läbi.
problem-subject-empty = Kiri vajab teemat.
problem-body-empty = Kiri vajab teemarea all teksti.
problem-placeholder = Kirjas on veel kohahoidjaid, milles on {"{{"}. Kirjutage andmed välja.
problem-too-long = Kiri on liiga pikk.

## Your own letter texts.
settings-letter-texts = Kirjatekstid
own-texts-intro = Iga sisseehitatud kirjateksti saate asendada oma tekstiga. Seda kasutatakse kõigi selle liigi uute kirjade jaoks; juba koostatud kirjad jäävad samaks. Setaright täidab kohahoidjad kirja koostamisel.
own-text-tag = oma tekst
built-in-text-tag = sisseehitatud
own-text-edit = Muuda
own-text-placeholders = Kohahoidjad, mida see kiri saab täita:
own-text-save = Salvesta oma tekstina
own-text-reset-button = Kasuta uuesti sisseehitatud teksti
own-text-saved = Oma tekst salvestatud. Selle liigi uued kirjad kasutavad seda.
own-text-reset = Sisseehitatud teksti kasutatakse jälle.
own-text-note-name = Märkus: tekst ei kasuta {"{{name}}"}, seega ei ütle see, kes Te olete.
own-text-note-details = Märkus: tekst ei kasuta {"{{details}}"}; andmeid, mille kirja jaoks valite (näiteks vana e-posti aadress), ei saa sinna panna.
own-text-note-request-date = Märkus: meeldetuletus ei kasuta {"{{request_date}}"}, seega ei ütle see, millist taotlust see silmas peab.
problem-unclosed = Tekstis on {"{{"} ilma sulgeva {"}}"}.
problem-unknown-placeholder = { $name } ei ole kohahoidja, mida see kiri saab täita.
check-mail-running = Postkaste loetakse parajasti. Proovige hetke pärast uuesti.

## Encryption and recovery key.
recovery-title = Teie taastevõti
recovery-intro = Teie andmed Setaright'is on krüptitud. Võti hoitakse selle arvuti paroolihoidlas; midagi pole vaja sisestada. Kirjutage need 24 sõna paberile ja hoidke neid turvaliselt: ainult nendega saab Teie andmed uuesti avada, kui paroolihoidla kaob või kolite teise arvutisse.
recovery-warning = Ilma paroolihoidla ja nende sõnadeta ei ole Teie andmeid enam võimalik lugeda. Keegi ei saa neid siis taastada, isegi meie mitte. Teie kirjade ja vastuste originaalid jäävad Teie postkasti.
recovery-confirm-check = Olen need 24 sõna üles kirjutanud.
recovery-continue = Jätka
restore-title = Ava oma andmed
restore-intro = Teie andmed on krüptitud, kuid nende võtit ei ole selle arvuti paroolihoidlas, näiteks pärast teise arvutisse kolimist. Sisestage oma 24 sõna, eraldatud tühikutega.
restore-button = Ava
restore-done = Avatud. Võti on jälle selle arvuti paroolihoidlas.
problem-recovery-invalid = Need ei ole 24 kehtivat taastesõna. Palun kontrollige iga sõna.
problem-recovery-wrong = Need sõnad ei ava neid andmeid. Kas need kuuluvad mõnele teisele seadistusele?

## Deleting stored replies.
reply-delete = Kustuta see vastus
reply-delete-confirm = Kas kustutada? Setaright unustab selle vastuse ja selle sildi. Originaal jääb Teie postkasti.
reply-delete-yes = Jah, kustuta
reply-delete-no = Tühista
reply-deleted = Vastus kustutatud. Originaal on endiselt Teie postkastis.
settings-stored-replies = Salvestatud vastused
replies-delete-all = Kustuta kõik salvestatud vastused
replies-delete-all-confirm = Kas kustutada kõik? Setaright unustab iga vastuse ja selle sildi; Teie taotlused, kirjad ja tähtajad jäävad. Originaalid jäävad Teie postkastidesse.
replies-deleted-all = { $count ->
        [0] Salvestatud vastuseid ei olnud.
        [one] Üks vastus kustutatud.
       *[other] { $count } vastust kustutatud.
    } Originaalid on endiselt Teie postkastides.
replies-keep-note = Setaright ei kustuta midagi ise. Vastused jäävad salvestatuks, kuni Te need kustutate.
search-all-countries = Näita ka teiste riikide ettevõtteid

## Two more fixed labels (L3, 12 Nov 2026).
label-undeliverable = Kohale toimetamata
label-undeliverable-desc = Meiliserver teatab, et taotlust ei õnnestunud kohale toimetada. Ettevõte ei pruugi seda kunagi saanud olla.
label-portal_requested = Viitab vormile või portaalile
label-portal_requested-desc = Ettevõte palub taotluse esitada veebivormi, portaali või muu kanali kaudu.
rule-undeliverable_period_not_running = Taotlust ei toimetatud kohale: ühtegi tähtaega ei arvestata, kuni Te seda uuesti ei saada.
rule-portal_requested_does_not_move_the_date = Vormile või portaalile viitamine ei muuda tähtaega.
status-undeliverable = Kohale toimetamata
extra-title = Veel ettevõtete nimekirju
extra-intro = Teiste riikide andmekaitsekontaktide nimekirjad avalikest allikatest. Nimekiri laaditakse alla alles Teie klõpsul, otse sealt, kus see on avaldatud, ja hoitakse selles arvutis. Setaright ei ole selle kirjeid kontrollinud; kui põhikataloogis on ettevõte olemas, kasutatakse selle kirjet.
extra-cnil-name = Prantsusmaa: andmekaitsespetsialistiga organisatsioonid (CNIL)
extra-cnil-about = Umbes 34 MB. Säilitatakse ainult funktsiooni aadressid, näiteks dpo@; aadressid, mis võivad nimetada isikut, ja telefoninumbrid jäetakse välja.
extra-mddr-name = Holland: My Data Done Right
extra-mddr-about = Umbes 2 MB, laaditakse väikeste osadena. Osaliselt aegunud.
extra-load = Laadi alla
extra-reload = Laadi uuesti alla
extra-remove = Eemalda
extra-loading = Allalaadimine … see võib võtta minuti.
extra-have = Organisatsioone: { $count }. Allikas: { $source }
extra-loaded = Valmis. Üle võetud organisatsioone: { $count }.
extra-removed = Nimekiri eemaldati sellest arvutist.
notices-title = Avatud lähtekoodi teave
notices-intro = Setaright on tehtud avatud lähtekoodiga tarkvaraga ja kasutab avaandmeid. Siin on nende nimed ja litsentsid.
notices-show = Näita
rule-three_months_dsg_ekd = Kolm kuud taotluse kättesaamise päevast (§ 16 lg 3 DSG-EKD, kiriku andmekaitseseadus).
rule-extension_not_applied_dsg_ekd = Kiriku seaduse järgset pikendust ei arvutata: kuupäev jääb samaks.
extra-maybe-newer = data.gouv.fr uuendab seda nimekirja igal kuul; uuem versioon võib olla saadaval. Laadige see uuesti alla.
about-title = Setarighti teave
about-free = Setaright on tasuta ja avatud lähtekoodiga. Kui see on teile abiks, saate selle tööd toetada.
about-support = Toeta projekti

## Redesigned screens.
nav-home = Avaleht
ask-company = + Küsi ettevõttelt
ask-by-name = Otsi ettevõtet nime järgi
ask-title = Küsi ettevõttelt
ask-intro = Otsige nime järgi või
back-home = ← Avaleht
choose-address = Vali aadress
connect-title = Millistel ettevõtetel on Teie andmed?
connect-intro = Ühendage postkast, mida kasutate ostudeks ja kontodeks. Setaright näitab ettevõtteid, kes Teile kirjutavad. Teie valite, kes taotluse saab.
connect-privacy = Loetakse ainult iga kirja saatja ja kuupäev, mitte kunagi teksti. Kõik jääb sellesse arvutisse. Outlook.com'i ja Gmaili puhul logite sisse nende oma lehel; Setaright ei näe kunagi Teie parooli.
connect-skip = Jäta vahele: valin ettevõtted nime järgi
country-home-question = Kus Te elate?
country-others = Teised riigid, kus Te ostate või kus Teil on kontod
find-in-mailbox = valige oma postkasti ettevõtete hulgast
found-heading = Teile kirjutavad ettevõtted: { $count }
found-scanning-note = Ainult saatjad ja kuupäevad. See võtab umbes minuti.
found-show-all = Näita veel { $count }
found-tick = Märkige need, kellelt soovite küsida. Midagi ei saadeta veel.
found-wrote = viimati { $date } · kirju: { $count }
goes-to = Läheb aadressile { $address }
helper-title = Vastuseabi
helper-use = Kasuta vastuseabi
helper-settings-intro = Vastuseabi loeb ettevõtete vastuseid selles arvutis ja pakub, mida need tähendavad. Teie kinnitate alati. Ükski e-kiri ei lahku sellest arvutist.
helper-offer-title = Esimene vastus on saabunud
helper-offer-text = Vastuseabi oskab lugeda ettevõtete vastuseid ja öelda, mida need tähendavad. See töötab selles arvutis, nii et ükski e-kiri ei lahku. Umbes 3 GB allalaadimine.
helper-by-hand = Sorteerin ise
helper-download = Laadi vastuseabi alla
helper-downloading = Vastuseabi laaditakse alla …
home-empty-title = Taotlusi veel pole
home-empty-intro = Leidke ettevõtted, kes Teile kirjutavad, või küsige mõnelt nime järgi.
home-tab-all = Kõik
home-tab-needs = Vajab Teid
home-tab-wait = Ootel
home-tab-done = Valmis
later = Hiljem
letter-included = Mis kaasa läheb
looks-like = See näib olevat
something-else = Ei, see on midagi muud
what-does-it-say = Mida see vastus ütleb?
mailbox-other = Muu postkast (Telia, Elisa …)
no-email-has-post = E-posti aadressi pole teada. Sisestage aadress või saatke kiri posti teel.
no-reply-warning = See näib olevat no-reply-aadress. Võib-olla ei loe keegi, mida sinna saadate.
prepare-requests = Valmista taotlused ette: { $count }
privacy-policy-tip = Vihje: ettevõtte privaatsuspoliitika nimetab tavaliselt õige aadressi.
request-kept = Hoitud mustandina. Leiate selle avalehelt.
request-n-of = Taotlus { $n } / { $total }
request-skip = Jäta vahele
search-label = Ettevõtte nimi
sender-choice = { $address } · kirju: { $count }
senders-found = Leitud Teie postkastist. Valige üks:
settings-more = Veel
setup-step-of = Samm { $step } / { $steps }
typed-example = nt privacy@ettevote.example
typed-label = Saada taotlus sellele e-posti aadressile
welcome-title = Võtke oma andmed tagasi
welcome-intro = Setaright küsib ettevõtetelt, mida nad Teist teavad, või palub need kustutada, ning jälgib vastuseid. See töötab ainult selles arvutis.
who-title = Kes küsib?
who-intro = Ettevõtted vajavad Teie nime ja aadressi, et Teid leida. Sisestate need korra; need jäävad sellesse arvutisse.
who-name = Täisnimi
who-street = Tänav ja maja
who-postcode = Postiindeks
who-town = Linn
who-needed = Täida nimi, tänav ja linn.
who-continue = Näita taotlusi
who-optional = Valikuline: aidake ettevõtetel Teid leida
who-optional-note = Need lähevad igasse uude taotlusse, et ettevõte leiaks ka vanemad kirjed. Iga taotluse puhul saate linnukese eemaldada.
who-former = Varasem aadress
who-former-example = nt Vana tn 5, 10111 Tallinn
who-former-note = varasem aadress
who-other = Muu e-posti aadress, mida olete kasutanud
who-other-example = nt mari1987@hotmail.com
write-by-post = Saada parem kiri posti teel
write-to-address = Kirjuta taotlus sellele aadressile
who-now = Teie nimi ja praegune aadress
who-save = Salvesta ja kontrolli taotlusi
who-missing = Palun täida see.
who-email-bad = See pole e-posti aadress.
who-remove = Eemalda
who-other-addresses = Varasemad aadressid
who-add-address = Lisa varasem aadress
who-other-emails = Muud e-posti aadressid, mida kasutasite
who-add-email = Lisa e-posti aadress
home-find-button = Leia ettevõtted minu postkastist
draft-delete = Kustuta see taotlus
draft-delete-confirm = Kustutamiseks klõpsake uuesti
draft-delete-note = Seda ei saadetud kunagi, nii et ettevõte ei saa midagi teada.
draft-deleted = Taotlus kustutatud.
draft-delete-sent = Saadetud taotlus jääb alles ja seda ei saa kustutada.
address-from-directory-short = Kataloogist { $source }
request-next-running = Ettevõttel on vastamiseks aega kuni { $date }. Kui vastus saabub, näitab Setaright seda siin.
request-next-reply = Vastus on saabunud. Lugege see läbi ja kinnitage, mida see ütleb.
request-next-overdue = Tähtaeg möödus ilma täieliku vastuseta. Tavaline järgmine samm on meeldetuletus.
request-next-waiting = Ettevõte vajab enne vastamist teilt midagi. Lugege tema viimast vastust.
request-next-question = Ettevõte esitas Teile küsimuse. Koostage oma vastus, kirjutage see märgitud tühikusse, vaadake üle ja saatke ära. Kuni Te pole vastanud, ei saa Setaright öelda, kas ettevõtte tähtaeg jookseb.
request-next-closed = See taotlus on suletud. Rohkem pole midagi teha.
reply-to-request = Vaata taotlust
provider-guide-title = Enne kui ühendate { $provider }
provider-guide-empty = Kirjutage üles oma e-posti aadress ja Setaright näitab, mida tuleb teenusepakkuja juures kõigepealt sisse lülitada.
provider-steps-gmx =
    Logige arvutis sisse lehel gmx.net. Klõpsake oma initsiaalidega ringil, seejärel „E-Mail-Einstellungen“.
    Avage jaotises „E-Mail empfangen“ „POP3/IMAP“ ja lülitage sisse „POP3- und IMAP-Zugriff erlauben“.
    Kaheastmelise sisselogimisega: looge jaotises „Account verwalten“, „Login & Sicherheit“, „App-Passwörter“ rakenduse parool ja kirjutage see allpool GMX-i parooli asemel.
    GMX lülitab juurdepääsu pärast pikka kasutamatust välja. Kui Setaright hiljem ei saa ühendust, lülitage see uuesti sisse.
provider-steps-webde =
    Logige arvutis sisse lehel web.de. Klõpsake oma initsiaalidega ringil, seejärel „E-Mail-Einstellungen“.
    Avage jaotises „E-Mail empfangen“ „POP3/IMAP“ ja lülitage sisse „POP3- und IMAP-Zugriff erlauben“.
    Kaheastmelise sisselogimisega: looge jaotises „Account verwalten“, „Login & Sicherheit“, „App-Passwörter“ rakenduse parool ja kirjutage see allpool WEB.DE-i parooli asemel.
    WEB.DE lülitab juurdepääsu pärast pikka kasutamatust välja. Kui Setaright hiljem ei saa ühendust, lülitage see uuesti sisse.
provider-steps-gmail =
    Kõige lihtsam: kasutage ülal Gmaili nuppu. Siis pole siin parooli vaja.
    Parooli jaoks: lülitage Google'i kontol sisse kaheastmeline kinnitamine.
    Looge rakenduse parool lehel myaccount.google.com/apppasswords ja kirjutage see allpool.
provider-steps-icloud =
    Logige sisse lehel account.apple.com. Kahefaktoriline autentimine peab olema sees.
    Valige jaotises „Sign-In and Security“ „App-Specific Passwords“ ja looge parool.
    Kirjutage see parool allpool, mitte Apple'i konto parool.
provider-steps-mailbox =
    Klõpsake mailbox.orgis hammasrattal, seejärel „Alle Einstellungen“, „Sicherheit“, „E-Mail-App-Passwörter“.
    Looge parool IMAPi ja SMTP jaoks ning kirjutage see allpool. Kaheastmelise sisselogimisega on see kohustuslik, muidu töötab ka tavaline parool.
provider-steps-t-online =
    Logige sisse Telekomi portaali Kundencenter. Avage „Profil verwalten“, „Login-Daten“, „Weitere Passwörter“.
    Määrake seal „Passwort für E-Mail-Programme“. See ei tohiks olla sama mis Teie Telekomi sisselogimisparool. Sisestage see allpool.
    Välismaalt lubab Telekom e-kirju saata ja vastu võtta ainult oma rakenduses Mail või teenuses E-Mail Center, seega ei pruugi Setaright reisi ajal ühendust saada.
provider-steps-posteo =
    Avage Posteo veebimeilis seaded, seejärel „My account“, „Password and security“.
    Looge jaotises „App passwords“ üks ja kinnitage oma Posteo parooliga. Kopeerige see kohe: Posteo näitab seda ainult ühe korra.
    Sisestage see allpool. Kui „e-posti konto lisakaitse“ (additional email account protection) on sisse lülitatud, on see vajalik; muidu sobib ka Teie tavaline Posteo parool.
provider-steps-yahoo =
    Avage Yahoo konto turvaleht: login.yahoo.com/account/security.
    Valige jaotises „External connections“ „Create app password“, andke nimi ja looge see.
    Kirjutage see parool allpool.

suggest-button = Soovita vastuseid
suggest-intro = Vastuseabi selles arvutis saab soovitada vastuseid ettevõtte küsimusele. Teie valite ühe ja võite seda veel muuta. Midagi ei saadeta.
suggest-working = Vastuseabi loeb küsimust. See võib võtta minuti.
suggest-pick = Kasuta seda vastust
suggest-not-possible = Vastuseid saab soovitada ainult ettevõtte küsimusele saatmata vastuse jaoks.
suggest-no-helper = Vastuseabi pole sisse lülitatud. Soovitatud vastuste saamiseks lülitage see seadetes sisse või kirjutage vastus ise.
suggest-failed = Vastuseabi ei suutnud seekord vastust soovitada. Palun kirjutage see ise.
