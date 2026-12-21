# Machine-translated from en.ftl on 12 November 2026; not yet reviewed by a native speaker.

app-name = Setaright

label-auto_reply = Samodejni odgovor
label-auto_reply-desc = Obvestilo o odsotnosti ali samodejna potrditev prejema.
label-acknowledged = Prejem potrjen
label-acknowledged-desc = Podjetje je zahtevo prejelo, nič več.
label-id_requested = Zahteva za potrditev identitete
label-id_requested-desc = Podjetje želi dokaz, kdo ste.
label-clarification_requested = Dodatno vprašanje
label-clarification_requested-desc = Podjetje od vas potrebuje še podatek.
label-extension_claimed = Zahtevan daljši rok
label-extension_claimed-desc = Podjetje podaljšuje rok.
label-answered = Odgovorjeno
label-answered-desc = Podjetje je posredovalo podatke.
label-refused = Zavrnjeno
label-refused-desc = Podjetje zahtevo zavrača.
label-deleted = Izbrisano
label-deleted-desc = Podjetje potrjuje izbris.
label-unclear = Nejasno
label-unclear-desc = Ne ustreza nobeni od zgornjih možnosti.

kind-access = Zahteva za dostop
kind-erasure = Zahteva za izbris
kind-reminder = Opomnik
kind-id_reply = Odgovor na zahtevo za potrditev identitete
kind-clarification_reply = Odgovor na vprašanje podjetja

due-on = Rok { $date }
overdue-days = { $days ->
    [one] zamuja { $days } dan
    [two] zamuja { $days } dneva
    [few] zamuja { $days } dni
   *[other] zamuja { $days } dni
}
days-left = { $days ->
    [one] ostaja { $days } dan
    [two] ostajata { $days } dneva
    [few] ostajajo { $days } dnevi
   *[other] ostaja { $days } dni
}
waiting-for-proof = Čaka se na vaš dokaz identitete
closed = Zaprto
overdue-note = »Zamuja« pove le, kar kaže koledar, ne da je podjetje kršilo zakon.

decided-rules = Pravila
decided-model = Lokalna UI
decided-person = Vi
decided-nobody = Nihče
confirmed-by-you = potrdili ste vi
not-confirmed = ni potrjeno

setting-local-ai-on = Stalna pravila in lokalna UI
setting-local-ai-off = Samo stalna pravila, brez UI
setting-mail-check-on-request = Samo ko kliknem »Preveri pošto«
setting-mail-check-every-6-hours = Ob odprtju in vsakih 6 ur

send-button = Pošlji podjetju { $company }
read-all-checkbox = Prebral sem celotno zahtevo.
nothing-sent = Nič ni bilo poslano.

month-1 = januar
month-2 = februar
month-3 = marec
month-4 = april
month-5 = maj
month-6 = junij
month-7 = julij
month-8 = avgust
month-9 = september
month-10 = oktober
month-11 = november
month-12 = december
month-name-1 = januar
month-name-2 = februar
month-name-3 = marec
month-name-4 = april
month-name-5 = maj
month-name-6 = junij
month-name-7 = julij
month-name-8 = avgust
month-name-9 = september
month-name-10 = oktober
month-name-11 = november
month-name-12 = december
month-short-1 = jan
month-short-2 = feb
month-short-3 = mar
month-short-4 = apr
month-short-5 = maj
month-short-6 = jun
month-short-7 = jul
month-short-8 = avg
month-short-9 = sep
month-short-10 = okt
month-short-11 = nov
month-short-12 = dec
weekday-1 = ponedeljek
weekday-2 = torek
weekday-3 = sreda
weekday-4 = četrtek
weekday-5 = petek
weekday-6 = sobota
weekday-7 = nedelja
date-short = { $day }. { $month }
date-medium = { $day }. { $month } { $year }
date-long = { $weekday }, { $day }. { $month } { $year }

nav-overview = Pregled
nav-new = Nova zahteva
nav-companies = Podjetja
nav-details = Vaši podatki
nav-settings = Nastavitve
check-mail = Preveri pošto
checked-at = Pošta nazadnje preverjena ob { $time }
checked-never = Pošta še ni bila preverjena
check-mail-done = { $count ->
    [0] Ni novih odgovorov.
    [one] { $count } nov odgovor.
    [two] { $count } nova odgovora.
    [few] { $count } novi odgovori.
   *[other] { $count } novih odgovorov.
}

overview-title = { $count ->
    [0] Danes nič ne zahteva vaše pozornosti
    [one] Danes { $count } stvar zahteva vašo pozornost
    [two] Danes { $count } stvari zahtevata vašo pozornost
    [few] Danes { $count } stvari zahtevajo vašo pozornost
   *[other] Danes { $count } stvari zahteva vašo pozornost
}
todo-reply = Podjetje { $company } je odgovorilo.
todo-reply-suggest = Podjetje { $company } je odgovorilo. Lokalna UI predlaga »{ $label }«.
todo-reply-when = Odgovor z dne { $date }
todo-reply-action = Preberi odgovor
todo-overdue = Rok pri podjetju { $company } je potekel { $date }.
todo-overdue-when = Zadnji odgovor: { $label }, { $date }
todo-overdue-when-none = Doslej brez odgovora
todo-overdue-action = Pripravi opomnik
todo-answer-action = Napišite svoj odgovor
todo-draft = Vaše pismo podjetju { $company } ni bilo poslano.
todo-draft-when = Osnutek z dne { $date }
todo-draft-action = Preveri in pošlji
home-action-view = Poglej
your-requests = Vaše zahteve
count-open-done = Odprte { $open }   Končane { $done }
column-company = Podjetje
column-status = Stanje
today-marker = danes
sub-sent = { $kind }, poslano { $date }
sub-draft = { $kind }, osnutek z dne { $date }
lane-not-sent = še ni poslano
deadline-on = Rok { $date }
status-reply-waits = Odgovor čaka na vas
status-not-sent = Ni poslano
status-answered-on = dne { $date }, { $who }
legend-running = Rok teče
waiting-for-answer = Čaka na vaš odgovor
legend-overdue = Rok je potekel
legend-reply-confirmed = Odgovor, ki ste ga potrdili
legend-reply-waiting = Odgovor, čaka na vas
no-requests = Zahtev še ni. Pripravite prvo v razdelku »Nova zahteva«.

reply-title = Odgovor podjetja { $company }
reply-meta-from = Od
reply-meta-on = Dne
reply-meta-subject = Zadeva
label-heading = Oznaka
ai-suggests = Lokalna UI predlaga
suggestion-basis = Temelji na označenem stavku. Nič ne velja, dokler se ne strinjate.
accept-suggestion = Da, { $label }
classify-otherwise = Izberi drugo oznako
confirm-label = Potrdi: { $label }
set-label = Nastavi to oznako
marked-note = Oznaka temelji na označenem stavku.
quote-outside = Citata ni v zgornjem besedilu; izvira iz zadeve ali glave: { $quote }
quote-removed-note = Vaše lastno pismo, citirano pod odgovorom, je skrito.
hidden-text-note = To e-poštno sporočilo skriva besedilo, ki ga poštni program ne bi prikazal. Ni bilo prebrano. Se glasi:
no-suggestion-note = Stalna pravila niso našla jasnega stavka. Preberite odgovor in izberite oznako.
labels-fixed-note = Samo potrjene oznake premaknejo rok ali zaprejo zahtevo. Oznake so stalen seznam; Setaright ne svetuje, kaj storiti naprej.
label-saved = Oznaka shranjena.
back-to-overview = Pregled

letter-not-sent = Še ni poslano
letter-sent-on = Poslano { $date }
field-to = Za
field-from = Od
field-subject = Zadeva
field-address-from = Naslov pošiljatelja
field-text = Besedilo pisma
letter-whole = Zgornje besedilo je celotno sporočilo. V besedilo pisma so bili vpisani le vaše ime, vaš naslov, podjetje, datumi in podatki, ki ste jih označili; Setaright ne piše in ne spreminja stavkov.
letter-details-title = Ti podatki gredo v pismo
letter-details-always = Vaše ime in trenutni naslov sta vedno v njem.
letter-details-minimal = Le toliko, kolikor podjetje potrebuje, da vas najde. Česar ne označite, podjetje ne izve.
letter-details-none = Nobenih dodatnih podatkov ni shranjenih. V razdelku »Vaši podatki« lahko dodate stare e-poštne naslove in prejšnje naslove.
letter-details-sender = naslov, s katerega se to pismo pošlje
letter-details-updated = Pismo se je spremenilo. Prosimo, preberite ga znova v celoti.
goes-via = Odšlo bo iz vašega nabiralnika { $account } ({ $host }).
goes-by-post = To podjetje v imeniku nima e-poštnega naslova, zato gre pismo po pošti. Setaright ga shrani kot PDF: natisnite ga, podpišite in pošljite.
pdf-button = Shrani kot PDF za tisk
pdf-saved = Shranjeno kot { $file }. Natisnite ga, podpišite in pošljite, nato vpišite dan pošiljanja.
posted-title = Poslano?
posted-intro = Enomesečni rok teče od dneva, ko pismo pošljete.
posted-label = Poslano dne
posted-button = Zapiši kot poslano
posted-done = Zapisano: poslano { $date }. Rok teče od tega dne.
posted-date-bad = Vpišite dan, ko ste pismo poslali: ne v prihodnosti in ne pred datumom pisma.
by-post-short = po pošti (pismo za tisk)
by-post-note = V imeniku ni e-poštnega naslova: pismo gre po pošti. Setaright iz njega naredi PDF za tisk.
keep-draft = Ohrani kot osnutek
must-tick = Najprej označite polje: nič se ne pošlje, dokler niste prebrali celotnega pisma.
letter-changed = Ni poslano: pismo se je spremenilo po odprtju tega zaslona. Preberite ga znova.
letter-sent = Poslano. Sporočilo je shranjeno pri svoji zahtevi.

country-at = Avstrija
country-be = Belgija
country-bg = Bolgarija
country-cy = Ciper
country-cz = Češka
country-de = Nemčija
country-dk = Danska
country-ee = Estonija
country-es = Španija
country-fi = Finska
country-fr = Francija
country-gr = Grčija
country-hr = Hrvaška
country-hu = Madžarska
country-ie = Irska
country-it = Italija
country-lt = Litva
country-lu = Luksemburg
country-lv = Latvija
country-mt = Malta
country-nl = Nizozemska
country-pl = Poljska
country-pt = Portugalska
country-ro = Romunija
country-se = Švedska
country-si = Slovenija
country-sk = Slovaška
country-is = Islandija
country-li = Lihtenštajn
country-no = Norveška
country-ch = Švica
country-gb = Združeno kraljestvo

setup-welcome = Dobrodošli v Setaright
setup-intro = Z njim podjetja vprašate, katere podatke imajo o vas, in jih dajte izbrisati. Vse ostane v tem računalniku.
setup-step-countries = Države
setup-step-mailboxes = Nabiralniki
setup-step-details = Vaši podatki
setup-step-ai = Lokalna UI
setup-step-found = Poišči podjetja (neobvezno)
language-menu = Jezik
language-machine-short = strojni prevod
language-machine-note = Ta jezik je prevedel stroj in ga domači govorec še ni preveril.
countries-title = Kje imate račune ali pogodbe?
countries-intro = Najprej državo, v kateri živite, nato vsako državo, kjer nakupujete, imate račun ali ste prej živeli.
country-add = Dodaj državo …
country-home = domača
directory-title = Imenik podjetij
directory-none = Še ni prenesen. Datenanfragen.de objavlja naslove približno 3000 podjetij za zahteve glede varstva podatkov, za prosto uporabo (CC0), približno 2 MB. Poznejše iskanje nobenemu strežniku nič ne izda.
directory-have-undated = { $count } podjetij za vaše države (skupaj { $total }).
directory-download = Prenesi imenik
directory-have = { $count } podjetij za vaše države (skupaj { $total }), stanje na dan { $date }.
directory-local-note = Imenik ostane v tem računalniku. Iskanje nobenemu strežniku ne izda, katera podjetja pregledujete.
mailboxes-title = Vaši nabiralniki
mailboxes-intro = Dodajte vsak nabiralnik, ki ste ga dali podjetjem, tudi stare. Odgovori prispejo tja, od koder ste pisali.
mailboxes-reads-only = Setaright bere samo odgovore na vaše zahteve in ničesar ne spreminja: nič se ne briše, premika ali označuje kot prebrano.
mailbox-add = Dodaj nabiralnik
mailbox-email = E-poštni naslov
mailbox-password = Geslo ali geslo aplikacije
mailbox-password-note = Shranjeno v shrambi gesel tega računalnika, nikoli v datoteki.
mailbox-connect = Poveži in preveri
mailbox-hand-only = Brez povezave: pisma pošiljam iz svojega poštnega programa
mailbox-checked = Povezano. Branje in pošiljanje delujeta; v nabiralniku ni bilo nič spremenjeno.
mailbox-remove = Odstrani
mailbox-none = Še ni nabiralnika.
mailbox-not-email = »{ $email }« ni e-poštni naslov.
mailbox-email-first = Najprej zgoraj vpišite e-poštni naslov nabiralnika, nato znova kliknite.
mailbox-exists = { $email } že obstaja.
mailbox-needs-name = Najprej vpišite svoje ime v razdelku »Vaši podatki«; je pošiljatelj vsakega pisma.
how-password = geslo
how-browser = prijava v brskalniku
how-hand-only = brez povezave: pisma se predajo vašemu poštnemu programu
details-title = Po čem vas lahko podjetja poznajo?
details-intro = Podjetja po teh podatkih iščejo svoje podatke. Star, pozabljen e-poštni naslov je lahko ključ do celotnega računa stranke. Shranjeno samo tukaj; pismo vsebuje le to, kar izberete.
kind-name = Imena
kind-email = E-poštni naslovi
kind-address = Poštni naslovi
kind-phone = Telefonske številke
kind-birthdate = Datum rojstva
detail-add = Dodaj
detail-note = Opomba (neobvezno)
detail-remove = Odstrani
ai-title = Kako naj se odgovori označujejo?
ai-on-desc = Stalna pravila prepoznajo jasne stavke. Pri ostalih jezikovni model v tem računalniku prebere odgovor in predlaga oznako skupaj s stavkom, na katerem temelji. Model (3 do 5 GB) ostane v tem računalniku in deluje samo med branjem odgovora; nič ne zapusti računalnika.
ai-off-desc = Jasni stavki se prepoznajo; vse drugo pride k vam, da preberete in označite. Nič za prenos.
setup-back = Nazaj
setup-next = Naprej
setup-finish = Dokončaj nastavitev
setup-later = Vse lahko pozneje spremenite v Nastavitvah.

new-title = Nova zahteva
new-intro = Komu želite pisati?
search-company = Poišči podjetje ali blagovno znamko
search-none = Podjetje ni najdeno. Poskusite drugo ime ali prikažite tudi podjetja iz drugih držav.
search-hint = Išče se samo v imeniku v tem računalniku, za vaše države.
want-title = Kaj želite?
want-access = Povejte mi, kaj imate
want-access-desc = Katere podatke imate o meni, od kod in za kaj? (15. člen GDPR)
want-erasure = Izbrišite moje podatke
want-erasure-desc = Izbrišite moje podatke. (17. člen GDPR)
draft-button = Napiši zahtevo
no-email-in-record = To podjetje v imeniku nima ne e-poštnega ne poštnega naslova; Setaright mu ne more pisati.
need-mailbox = Najprej dodajte nabiralnik (Nastavitve), da ima pismo pošiljatelja.
send-from = Pošlji iz
send-from-note = Pismo odide iz tega nabiralnika in odgovor se vrne tja. Najbolje je nabiralnik z naslovom, pod katerim vas podjetje pozna.

history-title = Zgodovina
history-sent = Poslano: { $kind }
history-reply = Odgovor: { $label }
history-due = Rok
history-today = Danes
how-computed = Kako je bilo izračunano

companies-title = Podjetja
companies-count = { $count } podjetij v imeniku v tem računalniku.
update-check = Poišči novo različico
update-current = Imate trenutno različico. Nič ni bilo preneseno.
update-new = Nova različica z dne { $date }: { $added } novih, { $changed } spremenjenih, { $removed } odstranjenih.
update-apply = Prevzemi novo različico
update-applied = Imenik posodobljen. Vaši lastni popravki so ohranjeni.

found-title = Poišči podjetja v svojih nabiralnikih
found-intro = Setaright lahko poišče, katera podjetja iz imenika so vam pisala. Prebereta se samo pošiljatelj in datum vsakega sporočila v prejetih: brez zadeve, brez besedila, brez prilog. Nič se ne spreminja, rezultat pa ostane v tem računalniku, dokler ga ne izbrišete.
found-scan = Preberi pošiljatelje in datume
found-scan-again = Preberi znova
found-scanning = Berejo se pošiljatelji …
found-summary = Dne { $date } so bili prebrani pošiljatelj in datum { $messages ->
        [one] { $messages } sporočila
        [two] { $messages } sporočil
        [few] { $messages } sporočil
       *[other] { $messages } sporočil
    } v { $mailboxes ->
        [one] { $mailboxes } nabiralniku
        [two] { $mailboxes } nabiralnikih
        [few] { $mailboxes } nabiralnikih
       *[other] { $mailboxes } nabiralnikih
    }. { $companies ->
        [0] Med njimi ni nobenega podjetja iz imenika.
        [one] Med njimi je { $companies } podjetje iz imenika.
        [two] Med njimi sta { $companies } podjetji iz imenika.
        [few] Med njimi so { $companies } podjetja iz imenika.
       *[other] Med njimi je { $companies } podjetij iz imenika.
    }
found-col-company = Podjetje
found-col-wrote-to = Pisalo na
found-col-last = Zadnje sporočilo
found-already = Zahteva obstaja
found-no-email = E-poštni naslov ni znan
found-more = … pokaži več
found-not-preticked = Vnaprej ni nič označeno: vi odločite, katero podjetje dobi zahtevo.
found-nothing-sent-title = Tu se nič ne pošilja.
found-nothing-sent = Nič se še ne pošlje. Vsako zahtevo preverite pred pošiljanjem.
found-draft-button = Ustvari osnutke
found-none-ticked = Označite vsaj eno podjetje.
found-not-in-result = »{ $slug }« ni v rezultatu.
found-drafted = { $count ->
        [0] Noben osnutek ni bil ustvarjen.
        [one] Ustvarjen je { $count } osnutek.
        [two] Ustvarjena sta { $count } osnutka.
        [few] Ustvarjeni so { $count } osnutki.
       *[other] Ustvarjenih je { $count } osnutkov.
    } Nič ni bilo poslano; osnutki so v pregledu.
found-skipped-no-email = V imeniku ni ne e-poštnega ne poštnega naslova, zato ni osnutka: { $names }
found-skipped-already = Že ste vprašali, zato brez osnutka: { $names }
found-clear = Izbriši rezultat
found-cleared = Rezultat izbrisan.
found-empty = Nobeno podjetje iz imenika ni najdeno.
found-need-mailbox = To potrebuje nabiralnik s povezavo. Setaright brez nje ne more brati nabiralnikov.
found-need-directory = Najprej naložite imenik podjetij (korak »Države« ali v razdelku »Podjetja«).

settings-title = Nastavitve
settings-language = Jezik
settings-countries = Države
settings-ai = Označevanje odgovorov
settings-mail-check = Nova pošta
settings-updates = Posodobitve
update-this-version = To je Setaright { $version }.
update-check-now = Preveri zdaj
setting-update-check-on-request = Samo ko kliknem »Preveri zdaj«
setting-update-check-weekly = Enkrat na teden, ob odprtju aplikacije
update-privacy = Setaright pri GitHub vpraša le za številko najnovejše različice. O vas ali vaših zahtevah se ne pošlje nič in nič se samo ne prenese ali namesti.
update-newest = Imate najnovejšo različico ({ $version }).
update-available = Izšla je različica { $version } (vi imate { $current }). Prenesite jo s GitHub in jo namestite namesto te; vaše zahteve in nastavitve ostanejo na tem računalniku.
update-open-page = Odpri stran za prenos
update-failed = GitHub ni dosegljiv. Preverite internetno povezavo in poskusite znova.
settings-saved = Shranjeno.

rule-one_month_from_receipt = En mesec od dneva, ko je zahteva prispela (12. člen, 3. odstavek GDPR).
rule-moved_to_next_working_day = Zadnji dan je padel na vikend ali praznik, zato se premakne na naslednji delovni dan.
rule-unconfirmed_replies_ignored = Odgovori, ki jih niste potrdili, se ne štejejo.
rule-acknowledgement_does_not_move_the_date = Potrditev prejema datuma ne premakne.
rule-closed_by_reply = Odgovor, ki ste ga potrdili, zahtevo zapre.
rule-overdue = Zadnji dan je minil brez odgovora, ki bi zahtevo zaprl.
rule-extension_notice_within_first_month_three_months_total = Podjetje je zahtevalo več časa v prvem mesecu: skupaj tri mesece.
rule-extension_notice_after_first_month_not_applied = Podjetje je zahtevalo več časa po koncu prvega meseca; to se ne upošteva.
rule-extension_reasons_not_checked = Ali so razlogi za daljši rok utemeljeni, se ne preverja.
rule-id_requested_period_not_running = Podjetje je zahtevalo dokaz identitete; noben datum se ne šteje, dokler ga ne predložite.
rule-id_requested_new_month_from_proof = Cel nov mesec se šteje od dneva, ko ste predložili dokaz identitete.
rule-id_request_effect_on_period_is_unsettled = Kako zahteva za dokaz identitete vpliva na rok, pravno ni urejeno; Setaright privzame previdnejšo razlago.
rule-clarification_waiting_for_your_answer = Podjetje čaka na vaš odgovor. Prikazani rok predpostavlja, da ura teče naprej; ali jo vprašanje nazaj ustavi, ni razjasnjeno.
rule-clarification_date_shown_both_ways = Ni pravno razjasnjeno, ali je vprašanje nazaj ustavilo potek roka, zato sta prikazana oba datuma: prvi, če je rok tekel naprej, drugi, če je bil ustavljen do vašega odgovora. Zahteva se šteje za zamujeno šele po poznejšem.
history-due-paused = Rok, če je ura stala
rule-clarification_requested_effect_on_period_not_modelled = Dodatno vprašanje lahko vpliva na rok; Setaright tega ne upošteva.

note-webform = Zapis navaja, da podjetje sprejema zahteve prek svojega spletnega obrazca.
note-webform-at = Zapis navaja, da podjetje sprejema zahteve prek svojega spletnega obrazca: { $url }
note-other-medium = Zapis navaja, da podjetje želi zahteve v obliki: { $medium }, ne po e-pošti.
medium-letter = pismo
medium-fax = faks
note-id-document = Zapis navaja, da to podjetje pri vsaki zahtevi zahteva osebni dokument.
note-wants = Zapis navaja, kaj podjetje potrebuje za vašo identifikacijo: { $list }.
note-optional = { $item } (neobvezno)
note-special-text = Zapis navaja posebno besedilo zahteve projekta Datenanfragen.de ({ $names }). Setaright tega besedila nima; pismo je splošno in se sklicuje na GDPR.
note-comment = Komentar v zapisu: { $comment }
note-scraped = Kakovost zapisa: zbrano strojno, ni preverjeno s strani človeka.
note-imported = Kakovost zapisa: prevzeto iz drugega nabora podatkov.
note-from-list = S seznama: { $source }. Setaright tega ni preveril.

address-from-directory = imenik podjetij, zapis »{ $slug }«
address-from-directory-source = imenik podjetij, zapis »{ $slug }« ({ $source })
address-from-typed = vpisali ste vi
address-from-request = naslov, na katerega je bila zahteva poslana
address-from-reply = pošiljatelj odgovora št. { $number }

text-built-in = Vgrajeno besedilo, { $kind }, { $language }
text-own = Vaše lastno besedilo, { $kind }, { $language }
text-edited = { $name }, spremenili ste ga vi
letter-language-de = nemško
letter-language-en = angleško
letter-language-cs = češko
letter-language-el = grško
letter-language-es = špansko
letter-language-fr = francosko
letter-language-hr = hrvaško
letter-language-it = italijansko
letter-language-nl = nizozemsko
letter-language-pt = portugalsko
letter-language-ro = romunsko
letter-language-sv = švedsko

mail-problem-unreachable = Strežnika ni bilo mogoče doseči. Sta ime strežnika in vrata pravilna in je računalnik na spletu?
mail-problem-tls = Šifrirane povezave ni bilo mogoče vzpostaviti.
mail-problem-login = Ponudnik je prijavo zavrnil: napačno geslo, izklopljen IMAP ali pa je potrebno geslo aplikacije.
mail-problem-sending = Branje deluje, vendar je strežnik za pošiljanje prijavo zavrnil.
mail-problem-no-password = V shrambi gesel za ta nabiralnik ni gesla. Odstranite nabiralnik in ga dodajte znova.
mail-problem-no-store = V tem računalniku ni na voljo shrambe gesel (v sistemu Linux na primer GNOME Keyring ali KWallet). Brez nje Setaright gesla ali prijavnega ključa ne more ne shraniti ne prebrati.
mail-problem-other = Preverjanje nabiralnika ni uspelo.
mail-problem-detail = Tehnična podrobnost: { $detail }
provider-unknown = Setaright ne pozna imen strežnikov tega ponudnika. Vnesite jih v razdelku »IMAP / SMTP«.

provider-hint-gmx = Najprej v nastavitvah GMX vklopite dostop POP3/IMAP. GMX ga po dolgi neuporabi spet izklopi.
provider-hint-webde = Najprej v nastavitvah WEB.DE vklopite dostop POP3/IMAP. WEB.DE ga po dolgi neuporabi spet izklopi.
provider-hint-gmail = IMAP je vedno vklopljen. Prijava z geslom zahteva dvostopenjsko preverjanje in geslo aplikacije; Google gesel aplikacij ne priporoča.
provider-hint-icloud = Ustvarite geslo za posamezno aplikacijo za svoj račun Apple in ga uporabite tukaj.
provider-hint-t-online = Poštni programi potrebujejo ločeno »Passwort für E-Mail-Programme«, ki se nastavi v centru za stranke Telekom.
provider-hint-mailbox = Uporabniško ime je glavni naslov. Pri dvofaktorski prijavi je potrebno geslo aplikacije.
provider-hint-posteo = Uporabniško ime je celoten naslov Posteo. Ustvarite geslo aplikacije in ga uporabite za oba strežnika.
provider-hint-microsoft = Microsoft od poštnih programov gesel ne sprejema več (od 16. septembra 2024). Uporabite »Prijava v brskalniku«: prijavite se na strani samega Microsofta. Najprej v Outlook.com vklopite Nastavitve, Pošta, Posredovanje in IMAP, »Naprave in aplikacijam dovoli uporabo IMAP«.
provider-hint-yahoo = Ustvarite geslo aplikacije v varnostnih nastavitvah računa Yahoo ali AOL in ga uporabite tukaj.
provider-hint-orange = Domnevno: vklopite dostop POP/IMAP v varnostnih nastavitvah računa (morda je potrebno domače omrežje Livebox) in ustvarite geslo za poštne programe tretjih oseb.
provider-hint-libero = Pri dvostopenjski prijavi Libero potrebuje geslo za posamezno aplikacijo (»Password Sicura specifica per app«). Domnevno je IMAP pri brezplačnih računih lahko omejen.
provider-hint-wp = Domnevno: vklopite IMAP v Opcje > IMAP/POP; pri dvostopenjski prijavi uporabite geslo za poštne programe.
provider-hint-onet = Domnevno: vklopite IMAP v Ustawienia > Konto; pri dvostopenjski prijavi uporabite geslo aplikacije.
provider-hint-interia = Domnevno: nastavite »korzystam z programu pocztowego« na TAK. Dvostopenjska prijava domnevno poštne programe popolnoma blokira.
provider-hint-seznam = Pri dvostopenjski prijavi Seznam potrebuje ločeno dostopno geslo za poštne programe. Prijava v brskalniku pri Seznamu obstaja, a je Setaright še nima.
provider-hint-tuta = Tuta ne spusti nobenega poštnega programa v nabiralnik. Izberite »Brez povezave«: Setaright pripravi vsako pismo, vi pa ga pošljete iz Tute.
provider-hint-proton = Proton spusti poštne programe samo prek Proton Bridge pri plačljivih paketih. Brez njega izberite »Brez povezave«.

problem-other = To ni uspelo.
problem-detail-not-yours = Ta podatek ni eden od vaših ali pa je tako ali tako v vsakem pismu.
problem-already-sent = To pismo je bilo že poslano in ga ni mogoče spremeniti.
problem-saved-for-mail-program = To pismo je bilo shranjeno za vaš poštni program in ga ni več mogoče spremeniti. Ustvarite nov osnutek.
problem-details-requests-only = Podatke je mogoče izbirati samo pri zahtevah za dostop in izbris.
problem-draft-edited = To pismo se ne ujema več s svojim besedilom: bilo je urejeno ali pa se je od takrat spremenilo besedilo oziroma vaši podatki. Ustvarite nov osnutek, da lahko izberete podatke.
problem-answer-gap = V pismu je še označena vrzel. Najprej tja napišite svoj odgovor; nato ga lahko pošljete.
problem-no-details-place = Vaše lastno besedilo pisma nima mesta za dodatne podatke. Vstavite { "{{details}}" } v samostojno vrstico tja, kamor sodijo.
problem-letter-needs-name = Pismo potrebuje vaše ime. Dodajte ga v razdelku »Vaši podatki«.
problem-letter-needs-address = Pismo potrebuje vaš poštni naslov. Dodajte ga v razdelku »Vaši podatki«.
problem-letter-needs-company = Pismo potrebuje ime podjetja.
problem-empty = Najprej nekaj vpišite.
problem-detail-kind = Setaright te vrste podatka ne pozna.
problem-not-email = »{ $value }« ni e-poštni naslov.
problem-detail-exists = »{ $value }« že obstaja.
problem-directory-empty = Imenik podjetij je prazen. Naložite ga v razdelku »Podjetja«.
problem-record-no-email = Imenik nima ne e-poštnega ne poštnega naslova za { $company }; Setaright mu ne more pisati. Nič ni bilo pripravljeno.
problem-publisher-http = Datenanfragen.de je odgovoril z napako HTTP { $code }. Nič ni bilo spremenjeno.
problem-directory-shrank = Nova različica ima samo { $new } podjetij v primerjavi z zdajšnjimi { $now }. To izgleda napačno, zato ni bilo nič spremenjeno.
problem-directory-unreadable = Objavljenega imenika ni bilo mogoče prebrati. Nič ni bilo spremenjeno.
problem-not-overdue = Ta zahteva še ne zamuja. Opomnik je na voljo, ko rok poteče.
problem-no-connection = Nabiralnik { $account } nima povezave; Setaright iz njega ne more pošiljati. Pošljite pismo iz svojega poštnega programa.
directory-problem = Imenika ni bilo mogoče naložiti. Je računalnik na spletu?

ai-read = { $count ->
        [one] Lokalna UI je prebrala { $count } odgovor, ki so ga stalna pravila pustila odprtega.
        [two] Lokalna UI je prebrala { $count } odgovora, ki so ju stalna pravila pustila odprta.
        [few] Lokalna UI je prebrala { $count } odgovore, ki so jih stalna pravila pustila odprte.
       *[other] Lokalna UI je prebrala { $count } odgovorov, ki so jih stalna pravila pustila odprte.
    } Njeni predlogi veljajo šele, ko jih sprejmete.
ai-no-model = Lokalna UI je vklopljena, vendar model ni nastavljen (Nastavitve). Kar so stalna pravila pustila odprto, čaka na vas brez predloga.
ai-not-started = Lokalne UI ni bilo mogoče zagnati. Kar so stalna pravila pustila odprto, čaka na vas brez predloga.
ai-model-ready = Model: { $file } ({ $size } GB), v tem računalniku. Zažene se samo, kadar ga odgovor potrebuje, in nato se ustavi.
ai-model-missing = Model še ni nastavljen. Prenesite ga z enim klikom ali vnesite pot do datoteke modela (.gguf).
ai-no-runner = Programa llama.cpp (»llama-server«) v tem računalniku ni bilo mogoče najti.
ai-engine-packed = Program za UI: llama.cpp { $version }, vgrajen v aplikacijo.
ai-engine-other = Program za UI: llama.cpp { $version }, iz { $path }.
ai-model-no-file = Na poti { $path } ni datoteke.
ai-model-path = Datoteka modela (.gguf)
ai-model-save = Shrani

letter-record-notes = Kaj pravi imenik podjetij
letter-record-notes-hint = Samo za vašo informacijo: Setaright zaradi tega v pismu ničesar ne spremeni.

mailbox-checked-ispdb = Povezano. Branje in pošiljanje delujeta; v nabiralniku ni bilo nič spremenjeno. Nastavitve strežnika izvirajo iz zbirke podatkov Thunderbirda ({ $provider }); pravkar opravljena prijava jih je potrdila.
mailbox-ispdb-unchecked = Nastavitve strežnika izvirajo iz zbirke podatkov Thunderbirda ({ $provider }) in jih Setaright ni preveril. Druge lahko vnesete v razdelku »IMAP / SMTP«.

signin-button = Prijava v brskalniku
signin-microsoft = Prijava z Outlook.com / Hotmail
signin-google = Prijava z Gmailom
signin-no-address = Ponudnik ni povedal, s katerim naslovom ste se prijavili. Nič ni bilo shranjeno. Zgoraj vpišite naslov in se znova prijavite.
signin-other-address = Prijavili ste se kot { $signed }, zgoraj pa ste vpisali { $typed }. Nič ni bilo shranjeno. Izpraznite polje ali vpišite naslov, s katerim ste se prijavili.
signin-waiting = Čaka se na prijavo v brskalniku …
signin-note = Za Outlook.com, Hotmail, Live in Gmail: prijavite se na strani samega ponudnika. Setaright nikoli ne vidi vašega gesla; shramba gesel hrani samo prijavni ključ, ki ga lahko pri ponudniku kadar koli prekličete.
signin-not-offered = Setaright nima prijave v brskalniku za { $email }. Uporabite geslo ali geslo aplikacije.
signin-not-registered = Prijava prek { $provider } pride, ko bo Setaright tam registriran kot aplikacija. Do takrat izberite »Brez povezave« in pošiljajte pisma iz svojega poštnega programa.
signin-failed = Prijava v brskalniku ni uspela. Nič ni bilo shranjeno.
signin-no-refresh = Ponudnik ni izdal trajnega prijavnega ključa. Nič ni bilo shranjeno.
mailbox-signed-in = Prijavljeni ({ $provider }). Branje in pošiljanje delujeta; v nabiralniku ni bilo nič spremenjeno. Setaright vašega gesla nikoli ni videl.
problem-signin-timeout = Prijava v brskalniku ni bila dokončana v 5 minutah. Nič ni bilo shranjeno.
problem-signin-mismatch = Odgovor iz brskalnika ni pripadal tej prijavi. Nič ni bilo shranjeno.
problem-signin-refused = Ponudnik je prijavo zavrnil ({ $code }). Nič ni bilo shranjeno.

ai-download = Prenesi model: { $name } ({ $size } GB)
ai-download-licence = Gemma 4 podjetja Google DeepMind, licenca Apache 2.0. Prenese se samo ob kliku, neposredno s Hugging Face, in se pred uporabo preveri. Hugging Face vidi samo naslov tega računalnika.
ai-download-progress = Preneseno { $done } od { $total } GB
ai-download-cancel = Ustavi
ai-download-cancelled = Ustavljeno. Naslednji klik nadaljuje tam, kjer se je ustavilo.
ai-download-done = Model prenesen in preverjen. Lokalna UI je pripravljena.
ai-download-failed = Modela ni bilo mogoče prenesti.
ai-download-running = Model se že prenaša.
ai-model-delete = Izbriši datoteko modela ({ $size } GB)
ai-model-deleted = Datoteka modela izbrisana.

letter-edit = Spremeni besedilo
letter-edit-save = Shrani spremembe
letter-edit-cancel = Prekliči
letter-edit-note = Spremenite samo to eno pismo; vgrajeno besedilo ostane, kakršno je. Nato pred pošiljanjem znova preberete celotno pismo.
letter-edit-subject = Zadeva
letter-edited = Pismo spremenjeno. Prosimo, preberite ga znova v celoti.
problem-subject-empty = Pismo potrebuje zadevo.
problem-body-empty = Pismo potrebuje besedilo pod zadevo.
problem-placeholder = Pismo še vsebuje označbe mest z {"{{"}. Podatke izpišite neposredno.
problem-too-long = Pismo je predolgo.

settings-letter-texts = Besedila pisem
own-texts-intro = Vsako vgrajeno besedilo pisma lahko nadomestite s svojim. Uporabi se za vsa nova pisma te vrste; že pripravljena pisma ostanejo, kakršna so. Setaright označbe mest izpolni, ko pripravi pismo.
own-text-tag = lastno besedilo
built-in-text-tag = vgrajeno
own-text-edit = Uredi
own-text-placeholders = Označbe mest, ki jih lahko to pismo izpolni:
own-text-save = Shrani kot moje lastno besedilo
own-text-reset-button = Znova uporabi vgrajeno besedilo
own-text-saved = Lastno besedilo shranjeno. Nova pisma te vrste ga uporabljajo.
own-text-reset = Znova se uporablja vgrajeno besedilo.
own-text-note-name = Opomba: besedilo ne uporablja {"{{name}}"}, zato ne pove, kdo ste.
own-text-note-details = Opomba: besedilo ne uporablja {"{{details}}"}; podatki, ki jih izberete za pismo (na primer star e-poštni naslov), ne morejo vanj.
own-text-note-request-date = Opomba: opomnik ne uporablja {"{{request_date}}"}, zato ne pove, katero zahtevo ima v mislih.
problem-unclosed = Besedilo ima {"{{"} brez zaključnega {"}}"}.
problem-unknown-placeholder = { $name } ni označba mesta, ki jo lahko to pismo izpolni.
check-mail-running = Nabiralniki se ravno berejo. Poskusite znova čez trenutek.

recovery-title = Vaš obnovitveni ključ
recovery-intro = Vaši podatki v Setaright so šifrirani. Ključ je shranjen v shrambi gesel tega računalnika; ničesar ni treba vtipkati. Zapišite teh 24 besed na papir in jih varno shranite: samo z njimi je mogoče podatke znova odpreti, če se shramba gesel izgubi ali preidete na drug računalnik.
recovery-warning = Brez shrambe gesel in brez teh besed vaših podatkov ni več mogoče prebrati. Nihče jih potem ne more obnoviti, niti mi. Izvirniki vaših pisem in odgovorov ostanejo v vašem nabiralniku.
recovery-confirm-check = Teh 24 besed sem zapisal(a).
recovery-continue = Nadaljuj
restore-title = Odkleni svoje podatke
restore-intro = Vaši podatki so šifrirani, vendar njihovega ključa ni v shrambi gesel tega računalnika, na primer po prehodu na drug računalnik. Vnesite svojih 24 besed, ločenih s presledki.
restore-button = Odkleni
restore-done = Odklenjeno. Ključ je spet v shrambi gesel tega računalnika.
problem-recovery-invalid = To ni 24 veljavnih obnovitvenih besed. Preverite vsako besedo.
problem-recovery-wrong = Te besede teh podatkov ne odprejo. Ali pripadajo drugi nastavitvi?

reply-delete = Izbriši ta odgovor
reply-delete-confirm = Izbrisati? Setaright pozabi ta odgovor in njegovo oznako. Izvirnik ostane v vašem nabiralniku.
reply-delete-yes = Da, izbriši
reply-delete-no = Prekliči
reply-deleted = Odgovor izbrisan. Izvirnik je še vedno v vašem nabiralniku.
settings-stored-replies = Shranjeni odgovori
replies-delete-all = Izbriši vse shranjene odgovore
replies-delete-all-confirm = Izbrisati vse? Setaright pozabi vsak odgovor in njegovo oznako; vaše zahteve, pisma in roki ostanejo. Izvirniki ostanejo v vaših nabiralnikih.
replies-deleted-all = { $count ->
        [0] Noben odgovor ni bil shranjen.
        [one] { $count } odgovor izbrisan.
        [two] { $count } odgovora izbrisana.
        [few] { $count } odgovori izbrisani.
       *[other] { $count } odgovorov izbrisanih.
    } Izvirniki so še vedno v vaših nabiralnikih.
replies-keep-note = Setaright sam nič ne izbriše. Odgovori ostanejo shranjeni, dokler jih ne izbrišete.
search-all-countries = Pokaži tudi podjetja iz drugih držav

label-undeliverable = Ni dostavljeno
label-undeliverable-desc = Poštni strežnik poroča, da zahteve ni bilo mogoče dostaviti. Podjetje je morda nikoli ni prejelo.
label-portal_requested = Napoti na obrazec ali portal
label-portal_requested-desc = Podjetje prosi, naj se zahteva vloži prek spletnega obrazca, portala ali drugega kanala.
rule-undeliverable_period_not_running = Zahteva ni bila dostavljena: noben rok ne teče, dokler je znova ne pošljete.
rule-portal_requested_does_not_move_the_date = Napotitev na obrazec ali portal roka ne spremeni.
status-undeliverable = Ni dostavljeno
extra-title = Več seznamov podjetij
extra-intro = Seznami stikov za varstvo podatkov za druge države iz javnih virov. Seznam se prenese šele, ko kliknete, neposredno s kraja, kjer je objavljen, in ostane v tem računalniku. Setaright njegovih vnosov ni preverila; če glavni imenik podjetje vsebuje, se uporabi njegov vnos.
extra-cnil-name = Francija: organizacije s pooblaščeno osebo za varstvo podatkov (CNIL)
extra-cnil-about = Približno 34 MB. Hranijo se samo naslovi funkcije, kot je dpo@; naslovi, ki lahko navajajo osebo, in telefonske številke so izpuščeni.
extra-mddr-name = Nizozemska: My Data Done Right
extra-mddr-about = Približno 2 MB, pridobljeno v majhnih delih. Delno zastarelo.
extra-load = Prenesi
extra-reload = Prenesi znova
extra-remove = Odstrani
extra-loading = Prenašanje … to lahko traja minuto.
extra-have = Organizacije: { $count }. Vir: { $source }
extra-loaded = Končano. Prevzete organizacije: { $count }.
extra-removed = Seznam je bil odstranjen iz tega računalnika.
notices-title = Obvestila o odprtokodni programski opremi
notices-intro = Setaright je izdelan z odprtokodno programsko opremo in uporablja odprte podatke. Tu so njihova imena in licence.
notices-show = Prikaži
rule-three_months_dsg_ekd = Trije meseci od dneva prejema zahteve (§ 16, odst. 3 DSG-EKD, cerkveni zakon o varstvu podatkov).
rule-extension_not_applied_dsg_ekd = Podaljšanje po cerkvenem zakonu se ne izračuna: datum ostane nespremenjen.
extra-maybe-newer = data.gouv.fr ta seznam posodablja vsak mesec; morda je na voljo novejša različica. Ponovno ga prenesite.
about-title = O Setarightu
about-free = Setaright je brezplačen in odprtokoden. Če vam pomaga, lahko podprete delo na njem.
about-support = Podprite projekt

## Redesigned screens.
nav-home = Domov
ask-company = + Vprašaj podjetje
ask-by-name = Poišči podjetje po imenu
ask-title = Vprašaj podjetje
ask-intro = Iščite po imenu ali
back-home = ← Domov
choose-address = Izberi naslov
connect-title = Katera podjetja imajo vaše podatke?
connect-intro = Povežite nabiralnik, ki ga uporabljate za nakupe in račune. Setaright prikaže podjetja, ki vam pišejo. Vi izberete, kdo dobi zahtevo.
connect-privacy = Bere se samo pošiljatelj in datum vsakega sporočila, nikoli besedilo. Vse ostane na tem računalniku. Pri Outlook.com in Gmailu se prijavite na njihovi strani; Setaright nikoli ne vidi vašega gesla.
connect-skip = Preskoči: podjetja izberem po imenu
country-home-question = Kje živite?
country-others = Druge države, kjer nakupujete ali imate račune
find-in-mailbox = izberite med podjetji v svojem nabiralniku
found-heading = Podjetja, ki vam pišejo: { $count }
found-scanning-note = Samo pošiljatelji in datumi. Traja približno minuto.
found-show-all = Pokaži še: { $count }
found-tick = Označite, koga želite vprašati. Nič se še ne pošlje.
found-wrote = nazadnje { $date } · sporočil: { $count }
goes-to = Gre na { $address }
helper-title = Pomočnik za odgovore
helper-use = Uporabljaj pomočnika za odgovore
helper-settings-intro = Pomočnik bere odgovore podjetij na tem računalniku in predlaga, kaj pomenijo. Vedno potrdite vi. Nobeno e-sporočilo ne zapusti tega računalnika.
helper-offer-title = Prišel je vaš prvi odgovor
helper-offer-text = Pomočnik lahko bere odgovore podjetij in pove, kaj pomenijo. Teče na tem računalniku, zato ga nobeno e-sporočilo ne zapusti. Enkraten prenos približno 3 GB.
helper-by-hand = Razvrstil bom sam
helper-download = Prenesi pomočnika
helper-downloading = Prenašanje pomočnika za odgovore …
home-empty-title = Še ni zahtev
home-empty-intro = Poiščite podjetja, ki vam pišejo, ali vprašajte katero po imenu.
home-tab-all = Vse
home-tab-needs = Čaka vas
home-tab-wait = Čaka
home-tab-done = Opravljeno
later = Pozneje
letter-included = Kaj je vključeno
looks-like = To je videti kot
something-else = Ne, nekaj drugega je
what-does-it-say = Kaj pravi ta odgovor?
mailbox-other = Drug nabiralnik (Siol, Yahoo …)
no-email-has-post = E-poštni naslov ni znan. Vpišite ga ali pošljite pismo po pošti.
no-reply-warning = To je videti kot naslov no-reply. Morda nihče ne bo prebral, kar pošljete tja.
prepare-requests = Pripravi zahteve: { $count }
privacy-policy-tip = Namig: politika zasebnosti podjetja običajno navaja pravi naslov.
request-kept = Shranjeno kot osnutek. Najdete ga na začetni strani.
request-n-of = Zahteva { $n } od { $total }
request-skip = Preskoči
search-label = Ime podjetja
sender-choice = { $address } · sporočil: { $count }
senders-found = Najdeno v vašem nabiralniku. Izberite enega:
settings-more = Več
setup-step-of = Korak { $step } od { $steps }
typed-example = npr. zasebnost@podjetje.example
typed-label = Pošlji zahtevo na ta e-poštni naslov
welcome-title = Vzemite si nazaj svoje podatke
welcome-intro = Setaright vpraša podjetja, kaj vedo o vas, ali jih prosi za izbris, in spremlja odgovore. Teče samo na tem računalniku.
who-title = Kdo sprašuje?
who-intro = Podjetja potrebujejo vaše ime in naslov, da vas najdejo. Vpišete ju enkrat; ostaneta na tem računalniku.
who-name = Ime in priimek
who-street = Ulica in hišna številka
who-postcode = Poštna številka
who-town = Kraj
who-needed = Izpolnite ime, ulico in kraj.
who-continue = Pokaži zahteve
who-optional = Neobvezno: pomagajte podjetjem, da vas najdejo
who-optional-note = Ti podatki so vključeni v vsako novo zahtevo, da lahko podjetje najde tudi starejše zapise. Pri vsaki zahtevi lahko kljukico odstranite.
who-former = Prejšnji naslov
who-former-example = npr. Stara ulica 5, 1000 Ljubljana
who-former-note = prejšnji naslov
who-other = Drug e-poštni naslov, ki ste ga uporabljali
who-other-example = npr. ana1987@siol.net
write-by-post = Raje pošlji pismo po pošti
write-to-address = Napiši zahtevo na ta naslov
who-now = Vaše ime in trenutni naslov
who-save = Shrani in preveri zahteve
who-missing = Izpolnite to polje.
who-email-bad = To ni e-poštni naslov.
who-remove = Odstrani
who-other-addresses = Prejšnji naslovi
who-add-address = Dodaj prejšnji naslov
who-other-emails = Drugi e-poštni naslovi, ki ste jih uporabljali
who-add-email = Dodaj e-poštni naslov
home-find-button = Poišči podjetja v mojem nabiralniku
draft-delete = Izbriši to zahtevo
draft-delete-confirm = Kliknite znova za brisanje
draft-delete-note = Nikoli ni bila poslana, zato podjetje ne izve ničesar.
draft-deleted = Zahteva izbrisana.
draft-delete-sent = Poslana zahteva ostane zapisana in je ni mogoče izbrisati.
address-from-directory-short = Iz imenika { $source }
request-next-running = Podjetje ima za odgovor čas do { $date }. Ko odgovor prispe, ga Setaright pokaže tukaj.
request-next-reply = Prispel je odgovor. Preberite ga in potrdite, kaj pravi.
request-next-overdue = Rok je potekel brez popolnega odgovora. Običajni naslednji korak je opomnik.
request-next-waiting = Podjetje pred odgovorom potrebuje nekaj od vas. Preberite njegov zadnji odgovor.
request-next-question = Podjetje vam je zastavilo vprašanje. Napišite odgovor, vpišite ga v označeno vrzel, preverite ga in pošljite. Dokler ne odgovorite, Setaright ne more vedeti, ali rok podjetja teče.
request-next-closed = Ta zahteva je zaključena. Ničesar več ni treba storiti.
reply-to-request = Ogled zahteve
provider-guide-title = Preden povežete { $provider }
provider-guide-empty = Zgoraj vnesite svoj e-poštni naslov in Setaright pokaže, kaj morate najprej vklopiti pri ponudniku.
provider-steps-gmx =
    V računalniku se prijavite na gmx.net. Kliknite krog s svojimi začetnicami, nato „E-Mail-Einstellungen“.
    Pod „E-Mail empfangen“ odprite „POP3/IMAP“ in vklopite „POP3- und IMAP-Zugriff erlauben“.
    Z dvostopenjsko prijavo: pod „Account verwalten“, „Login & Sicherheit“, „App-Passwörter“ ustvarite geslo za aplikacijo in ga vnesite spodaj namesto gesla za GMX.
    GMX ta dostop po dolgem neuporabljanju izklopi. Če se Setaright pozneje ne more povezati, ga znova vklopite.
provider-steps-webde =
    V računalniku se prijavite na web.de. Kliknite krog s svojimi začetnicami, nato „E-Mail-Einstellungen“.
    Pod „E-Mail empfangen“ odprite „POP3/IMAP“ in vklopite „POP3- und IMAP-Zugriff erlauben“.
    Z dvostopenjsko prijavo: pod „Account verwalten“, „Login & Sicherheit“, „App-Passwörter“ ustvarite geslo za aplikacijo in ga vnesite spodaj namesto gesla za WEB.DE.
    WEB.DE ta dostop po dolgem neuporabljanju izklopi. Če se Setaright pozneje ne more povezati, ga znova vklopite.
provider-steps-gmail =
    Najlažje: uporabite gumb Gmail zgoraj. Tako tukaj ne potrebujete gesla.
    Za geslo: v Google Računu vklopite preverjanje v dveh korakih.
    Na myaccount.google.com/apppasswords ustvarite geslo za aplikacijo in ga vnesite spodaj.
provider-steps-icloud =
    Prijavite se na account.apple.com. Dvostopenjsko preverjanje mora biti vklopljeno.
    Pod „Sign-In and Security“ izberite „App-Specific Passwords“ in ustvarite geslo.
    To geslo vnesite spodaj, ne gesla za Apple Account.
provider-steps-mailbox =
    V mailbox.org kliknite zobnik, nato „Alle Einstellungen“, „Sicherheit“, „E-Mail-App-Passwörter“.
    Ustvarite geslo za IMAP in SMTP in ga vnesite spodaj. Z dvostopenjsko prijavo je obvezno, sicer deluje tudi običajno geslo.
provider-steps-t-online =
    Prijavite se v Telekom Kundencenter. Odprite „Profil verwalten“, „Login-Daten“, „Weitere Passwörter“.
    Tam nastavite „Passwort für E-Mail-Programme“. Ne sme biti enako kot vaše geslo za prijavo v Telekom. Vnesite ga spodaj.
    Iz tujine Telekom omogoča pošiljanje in prejemanje pošte samo v lastni aplikaciji Mail ali v E-Mail Center, zato se Setaright med potovanjem morda ne bo mogel povezati.
provider-steps-posteo =
    V spletni pošti Posteo odprite nastavitve, nato „My account“, „Password and security“.
    Pod „App passwords“ ustvarite geslo in potrdite z geslom za Posteo. Takoj ga kopirajte: Posteo ga pokaže samo enkrat.
    Vnesite ga spodaj. Če je vklopljena „dodatna zaščita e-poštnega računa“ („additional email account protection“), ga potrebujete; sicer deluje tudi običajno geslo za Posteo.
provider-steps-yahoo =
    Odprite varnostno stran računa Yahoo: login.yahoo.com/account/security.
    Pod „External connections“ izberite „Create app password“, ga poimenujte in ustvarite.
    To geslo vnesite spodaj.

suggest-button = Predlagaj odgovore
suggest-intro = Pomočnik za odgovore v tem računalniku lahko predlaga odgovore na vprašanje podjetja. Enega izberete in ga še vedno lahko spremenite. Nič se ne pošlje.
suggest-working = Pomočnik bere vprašanje. To lahko traja minuto.
suggest-pick = Uporabi ta odgovor
suggest-not-possible = Odgovore je mogoče predlagati le za neposlan odgovor na vprašanje podjetja.
suggest-no-helper = Pomočnik za odgovore ni vklopljen. Vklopite ga v nastavitvah, da dobite predlagane odgovore, ali pa odgovor napišite sami.
suggest-failed = Pomočnik tokrat ni mogel predlagati odgovora. Napišite ga sami.
