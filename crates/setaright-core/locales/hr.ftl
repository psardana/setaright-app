# Machine-translated from en.ftl on 12 November 2026; not yet reviewed by a native speaker.

app-name = Setaright

label-auto_reply = Automatski odgovor
label-auto_reply-desc = Obavijest o odsutnosti ili automatska potvrda primitka.
label-acknowledged = Primitak potvrđen
label-acknowledged-desc = Tvrtka je primila zahtjev, ništa više.
label-id_requested = Zatražen dokaz identiteta
label-id_requested-desc = Tvrtka želi dokaz tko ste.
label-clarification_requested = Protupitanje
label-clarification_requested-desc = Tvrtki je potreban podatak od Vas.
label-extension_claimed = Zatraženo više vremena
label-extension_claimed-desc = Tvrtka produljuje rok.
label-answered = Odgovoreno
label-answered-desc = Tvrtka je dala informacije.
label-refused = Odbijeno
label-refused-desc = Tvrtka odbija zahtjev.
label-deleted = Izbrisano
label-deleted-desc = Tvrtka potvrđuje brisanje.
label-unclear = Nejasno
label-unclear-desc = Ne odgovara nijednom od navedenog.

kind-access = Zahtjev za pristup
kind-erasure = Zahtjev za brisanje
kind-reminder = Podsjetnik
kind-id_reply = Odgovor na traženje dokaza identiteta
kind-clarification_reply = Odgovor na pitanje tvrtke

due-on = Rok: { $date }
overdue-days = { $days ->
    [one] kasni { $days } dan
    [few] kasni { $days } dana
   *[other] kasni { $days } dana
}
days-left = { $days ->
    [one] preostaje { $days } dan
    [few] preostaju { $days } dana
   *[other] preostaje { $days } dana
}
waiting-for-proof = Čeka se Vaš dokaz identiteta
closed = Zatvoreno
overdue-note = "Kasni" govori ono što kaže kalendar, a ne da je tvrtka prekršila zakon.

decided-rules = Pravila
decided-model = Lokalna UI
decided-person = Vi
decided-nobody = Nitko
confirmed-by-you = potvrđeno od Vas
not-confirmed = nije potvrđeno

setting-local-ai-on = Fiksna pravila i lokalna UI
setting-local-ai-off = Samo fiksna pravila, bez UI-ja
setting-mail-check-on-request = Samo kad kliknem "Provjeri poštu"
setting-mail-check-every-6-hours = Pri otvaranju i svakih 6 sati

send-button = Pošalji na: { $company }
read-all-checkbox = Pročitao sam cijeli zahtjev.
nothing-sent = Ništa nije poslano.

month-1 = siječnja
month-2 = veljače
month-3 = ožujka
month-4 = travnja
month-5 = svibnja
month-6 = lipnja
month-7 = srpnja
month-8 = kolovoza
month-9 = rujna
month-10 = listopada
month-11 = studenoga
month-12 = prosinca
month-name-1 = siječanj
month-name-2 = veljača
month-name-3 = ožujak
month-name-4 = travanj
month-name-5 = svibanj
month-name-6 = lipanj
month-name-7 = srpanj
month-name-8 = kolovoz
month-name-9 = rujan
month-name-10 = listopad
month-name-11 = studeni
month-name-12 = prosinac
month-short-1 = sij
month-short-2 = velj
month-short-3 = ožu
month-short-4 = tra
month-short-5 = svi
month-short-6 = lip
month-short-7 = srp
month-short-8 = kol
month-short-9 = ruj
month-short-10 = lis
month-short-11 = stu
month-short-12 = pro
weekday-1 = ponedjeljak
weekday-2 = utorak
weekday-3 = srijeda
weekday-4 = četvrtak
weekday-5 = petak
weekday-6 = subota
weekday-7 = nedjelja
date-short = { $day }. { $month }
date-medium = { $day }. { $month } { $year }.
date-long = { $weekday }, { $day }. { $month } { $year }.

nav-overview = Pregled
nav-new = Novi zahtjev
nav-companies = Tvrtke
nav-details = Vaši podaci
nav-settings = Postavke
check-mail = Provjeri poštu
checked-at = Pošta zadnji put provjerena u { $time }
checked-never = Pošta još nije provjeravana
check-mail-done = { $count ->
    [0] Nema novih odgovora.
    [one] { $count } novi odgovor.
    [few] { $count } nova odgovora.
   *[other] { $count } novih odgovora.
}

overview-title = { $count ->
    [0] Danas Vas ništa ne čeka
    [one] Danas Vas čeka { $count } stvar
    [few] Danas Vas čekaju { $count } stvari
   *[other] Danas Vas čeka { $count } stvari
}
todo-reply = Stigao je odgovor tvrtke { $company }.
todo-reply-suggest = Stigao je odgovor tvrtke { $company }. Lokalna UI predlaže "{ $label }".
todo-reply-when = Odgovor od { $date }
todo-reply-action = Pročitajte odgovor
todo-overdue = Rok kod tvrtke { $company } istekao je { $date }.
todo-overdue-when = Zadnji odgovor: { $label }, { $date }
todo-overdue-when-none = Do sada nema odgovora
todo-overdue-action = Sastavite podsjetnik
todo-answer-action = Sastavite svoj odgovor
todo-draft = Vaše pismo tvrtki { $company } nije poslano.
todo-draft-when = Nacrt od { $date }
todo-draft-action = Provjerite i pošaljite
home-action-view = Pogledaj
your-requests = Vaši zahtjevi
count-open-done = Otvoreno { $open }   Gotovo { $done }
column-company = Tvrtka
column-status = Status
today-marker = danas
sub-sent = { $kind }, poslano { $date }
sub-draft = { $kind }, nacrt od { $date }
lane-not-sent = još nije poslano
deadline-on = Rok { $date }
status-reply-waits = Odgovor čeka Vas
status-not-sent = Nije poslano
status-answered-on = { $date }, { $who }
legend-running = Rok teče
waiting-for-answer = Čeka vaš odgovor
legend-overdue = Rok je istekao
legend-reply-confirmed = Odgovor, potvrđen od Vas
legend-reply-waiting = Odgovor, čeka Vas
no-requests = Još nema zahtjeva. Sastavite jedan pod "Novi zahtjev".

reply-title = Odgovor tvrtke { $company }
reply-meta-from = Od
reply-meta-on = Datum
reply-meta-subject = Predmet
label-heading = Oznaka
ai-suggests = Lokalna UI predlaže
suggestion-basis = Temeljeno na označenoj rečenici. Ne vrijedi ništa dok se ne složite.
accept-suggestion = Da, { $label }
classify-otherwise = Odaberite drugu oznaku
confirm-label = Potvrdi: { $label }
set-label = Postavi ovu oznaku
marked-note = Označena rečenica je ono na čemu se oznaka temelji.
quote-outside = Citat nije u tekstu iznad; potječe iz predmeta ili zaglavlja: { $quote }
quote-removed-note = Vaše vlastito pismo, citirano ispod odgovora, skriveno je.
hidden-text-note = Ova e-pošta skriva tekst koji program za e-poštu ne bi prikazao. Nije pročitan. Piše:
no-suggestion-note = Fiksna pravila nisu našla jasnu rečenicu. Pročitajte odgovor i odaberite.
labels-fixed-note = Samo potvrđene oznake pomiču rok ili zatvaraju zahtjev. Oznake su fiksan popis; Setaright ne daje savjete što dalje učiniti.
label-saved = Oznaka je spremljena.
back-to-overview = Pregled

letter-not-sent = Još nije poslano
letter-sent-on = Poslano { $date }
field-to = Za
field-from = Od
field-subject = Predmet
field-address-from = Adresa pošiljatelja
field-text = Tekst pisma
letter-whole = Tekst iznad je cijela poruka. U tekst pisma upisani su samo Vaše ime, adresa, tvrtka, datumi i podaci koje ste označili; Setaright ne piše niti mijenja rečenice.
letter-details-title = Ovi podaci idu u pismo
letter-details-always = Vaše ime i trenutačna adresa uvijek su u njemu.
letter-details-minimal = Samo onoliko koliko tvrtki treba da Vas pronađe. Što ne označite, to ne sazna.
letter-details-none = Nema drugih spremljenih podataka. Pod “Vaši podaci” možete dodati stare adrese e-pošte i prijašnje adrese.
letter-details-sender = adresa s koje se ovo pismo šalje
letter-details-updated = Pismo se promijenilo. Pročitajte ga ponovno u cijelosti.
goes-via = Šalje se iz Vašeg poštanskog sandučića { $account } ({ $host }).
goes-by-post = Ova tvrtka nema adresu e-pošte u imeniku, pa pismo ide poštom. Setaright ga sprema kao PDF: ispišite ga, potpišite i pošaljite.
pdf-button = Spremi kao PDF za ispis
pdf-saved = Spremljeno kao { $file }. Ispišite ga, potpišite i pošaljite, a zatim upišite dan slanja.
posted-title = Poslano?
posted-intro = Rok od mjesec dana teče od dana kada pošaljete pismo.
posted-label = Poslano dana
posted-button = Upiši kao poslano
posted-done = Upisano: poslano { $date }. Rok teče od tog dana.
posted-date-bad = Upišite dan kada ste poslali pismo: ne u budućnosti i ne prije datuma pisma.
by-post-short = poštom (pismo za ispis)
by-post-note = Nema adrese e-pošte u imeniku: pismo ide poštom. Setaright od njega izrađuje PDF za ispis.
keep-draft = Zadrži kao nacrt
must-tick = Prvo označite okvir: ništa se ne šalje ako niste pročitali cijelo pismo.
letter-changed = Nije poslano: pismo se promijenilo nakon otvaranja ovog zaslona. Pročitajte ga ponovno.
letter-sent = Poslano. Poruka je zabilježena uz zahtjev.

country-at = Austrija
country-be = Belgija
country-bg = Bugarska
country-cy = Cipar
country-cz = Češka
country-de = Njemačka
country-dk = Danska
country-ee = Estonija
country-es = Španjolska
country-fi = Finska
country-fr = Francuska
country-gr = Grčka
country-hr = Hrvatska
country-hu = Mađarska
country-ie = Irska
country-it = Italija
country-lt = Litva
country-lu = Luksemburg
country-lv = Latvija
country-mt = Malta
country-nl = Nizozemska
country-pl = Poljska
country-pt = Portugal
country-ro = Rumunjska
country-se = Švedska
country-si = Slovenija
country-sk = Slovačka
country-is = Island
country-li = Lihtenštajn
country-no = Norveška
country-ch = Švicarska
country-gb = Ujedinjeno Kraljevstvo

setup-welcome = Dobro došli u Setaright
setup-intro = Njime pitate tvrtke koje podatke imaju o Vama i tražite njihovo brisanje. Sve ostaje na ovom računalu.
setup-step-countries = Zemlje
setup-step-mailboxes = Poštanski sandučići
setup-step-details = Vaši podaci
setup-step-ai = Lokalna UI
setup-step-found = Pronalaženje tvrtki (neobavezno)
language-menu = Jezik
language-machine-short = strojni prijevod
language-machine-note = Ovaj je jezik preveden strojno i još ga nije provjerio izvorni govornik.
countries-title = Gdje imate račune ili ugovore?
countries-intro = Prvo zemlja u kojoj živite, zatim svaka zemlja u kojoj kupujete, imate račun ili ste nekad živjeli.
country-add = Dodaj zemlju …
country-home = dom
directory-title = Imenik tvrtki
directory-none = Još nije preuzet. Datenanfragen.de objavljuje adrese oko 3000 tvrtki za zahtjeve o zaštiti podataka, slobodne za ponovnu uporabu (CC0), oko 2 MB. Kasnije pretraživanje ne govori nijednom poslužitelju ništa.
directory-have-undated = { $count } tvrtki za Vaše zemlje (ukupno { $total }).
directory-download = Preuzmi imenik
directory-have = { $count } tvrtki za Vaše zemlje (ukupno { $total }), stanje na dan { $date }.
directory-local-note = Imenik ostaje na ovom računalu. Pretraživanje ne govori nijednom poslužitelju koje tvrtke gledate.
mailboxes-title = Vaši poštanski sandučići
mailboxes-intro = Dodajte svaki sandučić koji ste dali tvrtkama, i stare. Odgovori stižu tamo odakle ste pisali.
mailboxes-reads-only = Setaright čita samo odgovore na Vaše zahtjeve i ništa ne mijenja: ništa se ne briše, ne premješta niti označava kao pročitano.
mailbox-add = Dodaj poštanski sandučić
mailbox-email = Adresa e-pošte
mailbox-password = Lozinka ili lozinka za aplikaciju
mailbox-password-note = Pohranjena u pohrani lozinki ovog računala, nikad u datoteci.
mailbox-connect = Poveži i provjeri
mailbox-hand-only = Bez veze: pisma šaljem iz vlastitog programa za e-poštu
mailbox-checked = Povezano. Čitanje i slanje rade; u sandučiću ništa nije promijenjeno.
mailbox-remove = Ukloni
mailbox-none = Još nema poštanskog sandučića.
mailbox-not-email = “{ $email }” nije adresa e-pošte.
mailbox-email-first = Najprije gore upišite adresu e-pošte sandučića, a zatim ponovno kliknite.
mailbox-exists = { $email } već postoji.
mailbox-needs-name = Prvo unesite svoje ime pod “Vaši podaci”; ono je pošiljatelj svakog pisma.
how-password = lozinka
how-browser = prijava u pregledniku
how-hand-only = bez veze: pisma se predaju Vašem programu za e-poštu
details-title = Po čemu Vas tvrtke mogu prepoznati?
details-intro = Tvrtke pretražuju svoje podatke prema ovim podacima. Zaboravljena stara adresa e-pošte može biti ključ cijelog korisničkog računa. Pohranjeno samo ovdje; pismo nosi samo ono što odaberete.
kind-name = Imena
kind-email = Adrese e-pošte
kind-address = Poštanske adrese
kind-phone = Brojevi telefona
kind-birthdate = Datum rođenja
detail-add = Dodaj
detail-note = Napomena (neobavezno)
detail-remove = Ukloni
ai-title = Kako označavati odgovore?
ai-on-desc = Fiksna pravila prepoznaju jasne rečenice. Za ostalo jezični model na ovom računalu čita odgovor i predlaže oznaku, zajedno s rečenicom na kojoj se temelji. Model (3 do 5 GB) ostaje na ovom računalu i radi samo dok čita odgovor; ništa ne napušta računalo.
ai-off-desc = Jasne se rečenice prepoznaju; sve ostalo dolazi Vama da pročitate i označite. Ništa se ne preuzima.
setup-back = Natrag
setup-next = Dalje
setup-finish = Završi postavljanje
setup-later = Sve možete promijeniti kasnije pod Postavke.

new-title = Novi zahtjev
new-intro = Kome želite pisati?
search-company = Potražite tvrtku ili marku
search-none = Tvrtka nije pronađena. Pokušajte drugo ime ili prikažite i tvrtke iz drugih zemalja.
search-hint = Traži se samo u imeniku na ovom računalu, za Vaše zemlje.
want-title = Što želite?
want-access = Recite mi što imate
want-access-desc = Koje podatke imate o meni, odakle su i za što? (čl. 15. GDPR-a)
want-erasure = Izbrišite moje podatke
want-erasure-desc = Izbrišite moje podatke. (čl. 17. GDPR-a)
draft-button = Napiši zahtjev
no-email-in-record = Ova tvrtka u imeniku nema ni adresu e-pošte ni poštansku adresu; Setaright joj ne može pisati.
need-mailbox = Prvo dodajte poštanski sandučić (Postavke) da pismo ima pošiljatelja.
send-from = Pošalji iz
send-from-note = Pismo se šalje iz ovog sandučića i odgovor se vraća u njega. Najbolji je sandučić s adresom po kojoj Vas tvrtka poznaje.

history-title = Povijest
history-sent = { $kind } poslano
history-reply = Odgovor: { $label }
history-due = Rok
history-today = Danas
how-computed = Kako je izračunato

companies-title = Tvrtke
companies-count = { $count } tvrtki u imeniku na ovom računalu.
update-check = Potraži novu verziju
update-current = Imate trenutačnu verziju. Ništa nije preuzeto.
update-new = Nova verzija od { $date }: { $added } novih, { $changed } izmijenjenih, { $removed } uklonjenih.
update-apply = Prihvati novu verziju
update-applied = Imenik je ažuriran. Vaši vlastiti ispravci su zadržani.

found-title = Pronalaženje tvrtki u Vašim poštanskim sandučićima
found-intro = Setaright može potražiti koje su Vam tvrtke iz imenika pisale. Čitaju se samo pošiljatelj i datum svake poruke u pristigloj pošti: bez predmeta, bez teksta, bez privitaka. Ništa se ne mijenja, a rezultat ostaje na ovom računalu dok ga ne izbrišete.
found-scan = Pročitaj pošiljatelje i datume
found-scan-again = Pročitaj ponovno
found-scanning = Čitaju se pošiljatelji …
found-summary = Dana { $date } pročitani su pošiljatelj i datum { $messages ->
        [one] { $messages } poruke
        [few] { $messages } poruke
       *[other] { $messages } poruka
    } u { $mailboxes ->
        [one] { $mailboxes } sandučiću
        [few] { $mailboxes } sandučića
       *[other] { $mailboxes } sandučića
    }. { $companies ->
        [0] Među njima nema nijedne tvrtke iz imenika.
        [one] Među njima je { $companies } tvrtka iz imenika.
        [few] Među njima su { $companies } tvrtke iz imenika.
       *[other] Među njima je { $companies } tvrtki iz imenika.
    }
found-col-company = Tvrtka
found-col-wrote-to = Pisano na
found-col-last = Zadnja poruka
found-already = Zahtjev već postoji
found-no-email = Nema poznate e-mail adrese
found-more = … prikaži više
found-not-preticked = Ništa nije unaprijed označeno: Vi odlučujete koja tvrtka dobiva zahtjev.
found-nothing-sent-title = Ovdje se ništa ne šalje.
found-nothing-sent = Još se ništa ne šalje. Svaki zahtjev provjerite prije slanja.
found-draft-button = Izradi nacrte
found-none-ticked = Označite barem jednu tvrtku.
found-not-in-result = “{ $slug }” nije u rezultatu.
found-drafted = { $count ->
        [0] Nijedan nacrt nije izrađen.
        [one] Izrađen je { $count } nacrt.
        [few] Izrađena su { $count } nacrta.
       *[other] Izrađeno je { $count } nacrta.
    } Ništa nije poslano; nacrti su u pregledu.
found-skipped-no-email = U imeniku nema ni e-pošte ni poštanske adrese, pa nema nacrta: { $names }
found-skipped-already = Već ste pitali, pa nema nacrta: { $names }
found-clear = Izbriši rezultat
found-cleared = Rezultat je izbrisan.
found-empty = Nije pronađena nijedna tvrtka iz imenika.
found-need-mailbox = Za to je potreban poštanski sandučić s vezom. Setaright ne može čitati sandučiće bez veze.
found-need-directory = Prvo učitajte imenik tvrtki (korak “Zemlje” ili pod “Tvrtke”).

settings-title = Postavke
settings-language = Jezik
settings-countries = Zemlje
settings-ai = Označavanje odgovora
settings-mail-check = Nova pošta
settings-updates = Ažuriranja
update-this-version = Ovo je Setaright { $version }.
update-check-now = Provjeri sada
setting-update-check-on-request = Samo kad kliknem „Provjeri sada”
setting-update-check-weekly = Jednom tjedno, pri otvaranju aplikacije
update-privacy = Setaright od GitHub traži samo broj najnovije verzije. Ništa o vama ni vašim zahtjevima ne šalje se i ništa se samo ne preuzima ni instalira.
update-newest = Imate najnoviju verziju ({ $version }).
update-available = Izašla je verzija { $version } (imate { $current }). Preuzmite je sa GitHub i instalirajte umjesto ove; vaši zahtjevi i postavke ostaju na ovom računalu.
update-open-page = Otvori stranicu za preuzimanje
update-failed = GitHub nije dostupan. Provjerite internetsku vezu i pokušajte ponovno.
settings-saved = Spremljeno.

rule-one_month_from_receipt = Jedan mjesec od dana kad je zahtjev stigao (čl. 12. st. 3. GDPR-a).
rule-moved_to_next_working_day = Zadnji je dan pao na vikend ili blagdan pa se pomiče na sljedeći radni dan.
rule-unconfirmed_replies_ignored = Odgovori koje niste potvrdili ne uzimaju se u obzir.
rule-acknowledgement_does_not_move_the_date = Potvrda primitka ne pomiče datum.
rule-closed_by_reply = Odgovor koji ste potvrdili zatvara zahtjev.
rule-overdue = Zadnji je dan prošao bez odgovora koji zatvara zahtjev.
rule-extension_notice_within_first_month_three_months_total = Tvrtka je u prvom mjesecu zatražila više vremena: ukupno tri mjeseca.
rule-extension_notice_after_first_month_not_applied = Tvrtka je zatražila više vremena nakon isteka prvog mjeseca; to se ne primjenjuje.
rule-extension_reasons_not_checked = Ne provjerava se jesu li razlozi za više vremena opravdani.
rule-id_requested_period_not_running = Tvrtka je zatražila dokaz identiteta; nijedan se datum ne računa dok ga ne dostavite.
rule-id_requested_new_month_from_proof = Cijeli novi mjesec računa se od dana kad ste dostavili dokaz identiteta.
rule-id_request_effect_on_period_is_unsettled = Kako traženje dokaza identiteta utječe na rok nije pravno riješeno; Setaright uzima opreznije tumačenje.
rule-clarification_waiting_for_your_answer = Tvrtka čeka vaš odgovor. Prikazani rok pretpostavlja da rok i dalje teče; zakonom nije uređeno zaustavlja li ga protupitanje.
rule-clarification_date_shown_both_ways = Zakonom nije uređeno je li protupitanje zaustavilo rok, pa se prikazuju oba datuma: prvi ako je rok nastavio teći, drugi ako je bio zaustavljen do vašeg odgovora. Zahtjev se smatra zakašnjelim tek nakon kasnijeg.
history-due-paused = Rok ako je bio zaustavljen
rule-clarification_requested_effect_on_period_not_modelled = Protupitanje može utjecati na rok; Setaright to ne uračunava.

note-webform = Zapis kaže da tvrtka prima zahtjeve putem svog web-obrasca.
note-webform-at = Zapis kaže da tvrtka prima zahtjeve putem svog web-obrasca: { $url }
note-other-medium = Zapis kaže da tvrtka zahtjeve želi primati ovako: { $medium }, a ne e-poštom.
medium-letter = pismo
medium-fax = faks
note-id-document = Zapis kaže da ova tvrtka uz svaki zahtjev traži osobnu ispravu.
note-wants = Zapis navodi što tvrtki treba da Vas identificira: { $list }.
note-optional = { $item } (neobavezno)
note-special-text = Zapis navodi poseban tekst zahtjeva projekta Datenanfragen.de ({ $names }). Setaright nema taj tekst; pismo je opće, koje se poziva na GDPR.
note-comment = Komentar u zapisu: { $comment }
note-scraped = Kvaliteta zapisa: prikupio stroj, nije provjerio čovjek.
note-imported = Kvaliteta zapisa: preuzeto iz drugog skupa podataka.
note-from-list = S popisa: { $source }. Setaright nije provjerio.

address-from-directory = imenik tvrtki, zapis “{ $slug }”
address-from-directory-source = imenik tvrtki, zapis “{ $slug }” ({ $source })
address-from-typed = unijeli ste Vi
address-from-request = adresa na koju je zahtjev poslan
address-from-reply = pošiljatelj odgovora br. { $number }

text-built-in = Ugrađeni tekst, { $kind }, { $language }
text-own = Vaš vlastiti tekst, { $kind }, { $language }
text-edited = { $name }, promijenili ste Vi
letter-language-de = njemački
letter-language-en = engleski
letter-language-cs = češki
letter-language-el = grčki
letter-language-es = španjolski
letter-language-fr = francuski
letter-language-hr = hrvatski
letter-language-it = talijanski
letter-language-nl = nizozemski
letter-language-pt = portugalski
letter-language-ro = rumunjski
letter-language-sv = švedski

mail-problem-unreachable = Poslužitelj nije dostupan. Jesu li ime poslužitelja i vrata ispravni te je li računalo na mreži?
mail-problem-tls = Šifrirana veza nije mogla biti uspostavljena.
mail-problem-login = Pružatelj je odbio prijavu: pogrešna lozinka, isključen IMAP ili je potrebna lozinka za aplikaciju.
mail-problem-sending = Čitanje radi, ali je poslužitelj za slanje odbio prijavu.
mail-problem-no-password = Za ovaj poštanski sandučić nema lozinke u pohrani lozinki. Uklonite sandučić i dodajte ga ponovno.
mail-problem-no-store = Na ovom računalu nije dostupna pohrana lozinki (na Linuxu, primjerice, GNOME Keyring ili KWallet). Bez nje Setaright ne može ni pohraniti ni pročitati lozinku ili ključ za prijavu.
mail-problem-other = Provjera poštanskog sandučića nije uspjela.
mail-problem-detail = Tehnički detalj: { $detail }
provider-unknown = Setaright ne poznaje imena poslužitelja ovog pružatelja. Unesite ih pod “IMAP / SMTP”.

provider-hint-gmx = Prvo uključite POP3/IMAP pristup u postavkama GMX-a. GMX ga ponovno isključuje nakon dugog nekorištenja.
provider-hint-webde = Prvo uključite POP3/IMAP pristup u postavkama WEB.DE-a. WEB.DE ga ponovno isključuje nakon dugog nekorištenja.
provider-hint-gmail = IMAP je uvijek uključen. Prijava lozinkom zahtijeva dvostupanjsku provjeru i lozinku za aplikaciju; Google kaže da se lozinke za aplikacije ne preporučuju.
provider-hint-icloud = Izradite lozinku za pojedinu aplikaciju za svoj Apple račun i koristite je ovdje.
provider-hint-t-online = Programima za e-poštu treba zasebna lozinka “Passwort für E-Mail-Programme”, koja se postavlja u Telekomovu korisničkom centru.
provider-hint-mailbox = Korisničko ime je glavna adresa. Uz dvofaktorsku prijavu potrebna je lozinka za aplikaciju.
provider-hint-posteo = Korisničko ime je cijela Posteo adresa. Izradite lozinku za aplikaciju i koristite je za oba poslužitelja.
provider-hint-microsoft = Microsoft više ne prihvaća lozinke iz programa za e-poštu (od 16. rujna 2024.). Koristite “Prijava u pregledniku”: prijavljujete se na Microsoftovoj stranici. Prvo u Outlook.com uključite Postavke, Pošta, Prosljeđivanje i IMAP, “Dopusti uređajima i aplikacijama korištenje IMAP-a”.
provider-hint-yahoo = Izradite lozinku za aplikaciju u sigurnosnim postavkama svog Yahoo ili AOL računa i koristite je ovdje.
provider-hint-orange = Navodno: uključite POP/IMAP pristup u sigurnosnim postavkama računa (možda je potrebna kućna mreža Livebox) i izradite lozinku za programe za e-poštu trećih strana.
provider-hint-libero = Uz dvostupanjsku prijavu Libero traži lozinku za pojedinu aplikaciju (“Password Sicura specifica per app”). Navodno IMAP može biti ograničen na besplatnim računima.
provider-hint-wp = Navodno: uključite IMAP pod Opcje > IMAP/POP; uz dvostupanjsku prijavu koristite lozinku za programe za e-poštu.
provider-hint-onet = Navodno: uključite IMAP pod Ustawienia > Konto; uz dvostupanjsku prijavu koristite lozinku za aplikaciju.
provider-hint-interia = Navodno: postavite “korzystam z programu pocztowego” na TAK. Dvostupanjska prijava navodno potpuno blokira programe za e-poštu.
provider-hint-seznam = Uz dvostupanjsku prijavu Seznam traži zasebnu pristupnu lozinku za programe za e-poštu. Prijava u pregledniku postoji kod Seznama, ali je još nema u Setarightu.
provider-hint-tuta = Tuta ne pušta nijedan program za e-poštu u sandučić. Odaberite “Bez veze”: Setaright priprema svako pismo, a Vi ga šaljete iz Tute.
provider-hint-proton = Proton programe za e-poštu pušta samo preko Proton Bridgea u plaćenim paketima. Bez toga odaberite “Bez veze”.

problem-other = To nije uspjelo.
problem-detail-not-yours = Ovaj podatak nije Vaš ili je ionako u svakom pismu.
problem-already-sent = Ovo je pismo već poslano i ne može se mijenjati.
problem-saved-for-mail-program = Ovo je pismo spremljeno za Vaš program za e-poštu i više se ne može mijenjati. Izradite novi nacrt.
problem-details-requests-only = Podaci se mogu birati samo za zahtjeve za pristup i brisanje.
problem-draft-edited = Ovo pismo više ne odgovara svom tekstu: uređeno je ili su se od tada promijenili tekst ili Vaši podaci. Izradite novi nacrt da biste birali podatke.
problem-answer-gap = U pismu je još označena praznina. Najprije ondje napišite svoj odgovor; zatim se može poslati.
problem-no-details-place = Vaš vlastiti tekst pisma nema mjesta za dodatne podatke. Stavite { "{{details}}" } u zaseban redak tamo gdje pripadaju.
problem-letter-needs-name = Pismu je potrebno Vaše ime. Dodajte ga pod “Vaši podaci”.
problem-letter-needs-address = Pismu je potrebna Vaša poštanska adresa. Dodajte je pod “Vaši podaci”.
problem-letter-needs-company = Pismu je potreban naziv tvrtke.
problem-empty = Prvo nešto upišite.
problem-detail-kind = Setaright ne poznaje ovu vrstu podatka.
problem-not-email = “{ $value }” nije adresa e-pošte.
problem-detail-exists = “{ $value }” već postoji.
problem-directory-empty = Imenik tvrtki je prazan. Učitajte ga pod “Tvrtke”.
problem-record-no-email = Imenik nema ni adresu e-pošte ni poštansku adresu za { $company }; Setaright joj ne može pisati. Ništa nije sastavljeno.
problem-publisher-http = Datenanfragen.de odgovorio je pogreškom HTTP { $code }. Ništa nije promijenjeno.
problem-directory-shrank = Nova verzija ima samo { $new } tvrtki naspram { $now } sada. To izgleda neispravno pa ništa nije promijenjeno.
problem-directory-unreadable = Objavljeni imenik nije se mogao pročitati. Ništa nije promijenjeno.
problem-not-overdue = Rok za ovaj zahtjev još nije istekao. Podsjetnik se nudi nakon isteka roka.
problem-no-connection = Poštanski sandučić { $account } nema vezu; Setaright iz njega ne može slati. Pošaljite pismo iz vlastitog programa za e-poštu.
directory-problem = Imenik se nije mogao učitati. Je li računalo na mreži?

ai-read = { $count ->
        [one] Lokalna UI pročitala je { $count } odgovor koji su fiksna pravila ostavila otvorenim.
        [few] Lokalna UI pročitala je { $count } odgovora koje su fiksna pravila ostavila otvorenima.
       *[other] Lokalna UI pročitala je { $count } odgovora koje su fiksna pravila ostavila otvorenima.
    } Njezini prijedlozi vrijede tek kad ih prihvatite.
ai-no-model = Lokalna UI je uključena, ali model nije postavljen (Postavke). Ono što su fiksna pravila ostavila otvorenim čeka Vas bez prijedloga.
ai-not-started = Lokalna UI nije se mogla pokrenuti. Ono što su fiksna pravila ostavila otvorenim čeka Vas bez prijedloga.
ai-model-ready = Model: { $file } ({ $size } GB), na ovom računalu. Pokreće se samo kad ga odgovor treba i poslije se zaustavlja.
ai-model-missing = Model još nije postavljen. Preuzmite ga jednim klikom ili unesite putanju do datoteke modela (.gguf).
ai-no-runner = Program llama.cpp (“llama-server”) nije pronađen na ovom računalu.
ai-engine-packed = Program za UI: llama.cpp { $version }, ugrađen u aplikaciju.
ai-engine-other = Program za UI: llama.cpp { $version }, iz { $path }.
ai-model-no-file = Na { $path } nema datoteke.
ai-model-path = Datoteka modela (.gguf)
ai-model-save = Spremi

letter-record-notes = Što kaže imenik tvrtki
letter-record-notes-hint = Samo za Vašu informaciju: Setaright zbog toga ništa ne mijenja u pismu.

mailbox-checked-ispdb = Povezano. Čitanje i slanje rade; u sandučiću ništa nije promijenjeno. Postavke poslužitelja potječu iz baze podataka Thunderbirda ({ $provider }); upravo obavljena prijava potvrdila ih je.
mailbox-ispdb-unchecked = Postavke poslužitelja potječu iz baze podataka Thunderbirda ({ $provider }) i Setaright ih nije provjerio. Druge možete unijeti pod “IMAP / SMTP”.

signin-button = Prijava u pregledniku
signin-microsoft = Prijava putem Outlook.com / Hotmail
signin-google = Prijava putem Gmaila
signin-no-address = Pružatelj nije rekao s kojom ste se adresom prijavili. Ništa nije spremljeno. Upišite adresu gore i ponovno se prijavite.
signin-other-address = Prijavili ste se kao { $signed }, a gore ste upisali { $typed }. Ništa nije spremljeno. Ispraznite polje ili upišite adresu s kojom ste se prijavili.
signin-waiting = Čeka se prijava u pregledniku …
signin-note = Za Outlook.com, Hotmail, Live i Gmail: prijavljujete se na stranici samog pružatelja. Setaright nikad ne vidi Vašu lozinku; pohrana lozinki čuva samo ključ za prijavu, koji možete u svakom trenutku povući kod pružatelja.
signin-not-offered = Setaright nema prijavu u pregledniku za { $email }. Koristite lozinku ili lozinku za aplikaciju.
signin-not-registered = Prijava putem { $provider } bit će moguća kad Setaright bude ondje registriran kao aplikacija. Do tada odaberite “Bez veze” i šaljite pisma iz vlastitog programa za e-poštu.
signin-failed = Prijava u pregledniku nije uspjela. Ništa nije spremljeno.
signin-no-refresh = Pružatelj nije dao trajni ključ za prijavu. Ništa nije spremljeno.
mailbox-signed-in = Prijavljeni ste ({ $provider }). Čitanje i slanje rade; u sandučiću ništa nije promijenjeno. Setaright nikad nije vidio Vašu lozinku.
problem-signin-timeout = Prijava u pregledniku nije dovršena unutar 5 minuta. Ništa nije spremljeno.
problem-signin-mismatch = Odgovor iz preglednika nije pripadao ovoj prijavi. Ništa nije spremljeno.
problem-signin-refused = Pružatelj je odbio prijavu ({ $code }). Ništa nije spremljeno.

ai-download = Preuzmi model: { $name } ({ $size } GB)
ai-download-licence = Gemma 4 tvrtke Google DeepMind, Apache License 2.0. Preuzima se samo kad kliknete, izravno s Hugging Facea, i provjerava se prije uporabe. Hugging Face vidi samo adresu ovog računala.
ai-download-progress = Preuzeto { $done } od { $total } GB
ai-download-cancel = Zaustavi
ai-download-cancelled = Zaustavljeno. Sljedeći klik nastavlja ondje gdje je stalo.
ai-download-done = Model je preuzet i provjeren. Lokalna UI je spremna.
ai-download-failed = Model se nije mogao preuzeti.
ai-download-running = Model se već preuzima.
ai-model-delete = Izbriši datoteku modela ({ $size } GB)
ai-model-deleted = Datoteka modela izbrisana.

letter-edit = Promijeni tekst
letter-edit-save = Spremi promjene
letter-edit-cancel = Odustani
letter-edit-note = Mijenjate samo ovo jedno pismo; ugrađeni tekst ostaje kakav jest. Nakon toga ponovno čitate cijelo pismo prije nego što se može poslati.
letter-edit-subject = Predmet
letter-edited = Pismo je promijenjeno. Pročitajte ga ponovno u cijelosti.
problem-subject-empty = Pismu je potreban predmet.
problem-body-empty = Pismu je potreban tekst ispod predmeta.
problem-placeholder = Pismo još sadrži rezervirana mjesta s {"{{"}. Ispišite podatke.
problem-too-long = Pismo je predugo.

settings-letter-texts = Tekstovi pisama
own-texts-intro = Svaki ugrađeni tekst pisma možete zamijeniti vlastitim. Koristi se za sva nova pisma te vrste; već sastavljena pisma ostaju kakva jesu. Setaright popunjava rezervirana mjesta kad sastavlja pismo.
own-text-tag = vlastiti tekst
built-in-text-tag = ugrađeno
own-text-edit = Uredi
own-text-placeholders = Rezervirana mjesta koja ovo pismo može popuniti:
own-text-save = Spremi kao moj tekst
own-text-reset-button = Ponovno koristi ugrađeni tekst
own-text-saved = Vlastiti tekst je spremljen. Nova pisma te vrste koriste ga.
own-text-reset = Ponovno se koristi ugrađeni tekst.
own-text-note-name = Napomena: tekst ne koristi {"{{name}}"}, pa ne kaže tko ste.
own-text-note-details = Napomena: tekst ne koristi {"{{details}}"}; podaci koje birate za pismo (primjerice stara adresa e-pošte) ne mogu u njega.
own-text-note-request-date = Napomena: podsjetnik ne koristi {"{{request_date}}"}, pa ne kaže na koji se zahtjev odnosi.
problem-unclosed = U tekstu je {"{{"} bez zatvarajućeg {"}}"}.
problem-unknown-placeholder = { $name } nije rezervirano mjesto koje ovo pismo može popuniti.
check-mail-running = Poštanski sandučići upravo se čitaju. Pokušajte ponovno za trenutak.

recovery-title = Vaš ključ za oporavak
recovery-intro = Vaši podaci u Setarightu šifrirani su. Ključ se čuva u pohrani lozinki ovog računala; ne morate ništa upisivati. Zapišite ovih 24 riječi na papir i čuvajte ih na sigurnom: samo se uz njih Vaši podaci mogu ponovno otvoriti ako se pohrana lozinki izgubi ili prijeđete na drugo računalo.
recovery-warning = Bez pohrane lozinki i bez ovih riječi Vaši se podaci više ne mogu pročitati. Nitko ih tada ne može vratiti, pa ni mi. Izvornici Vaših pisama i odgovora ostaju u Vašem poštanskom sandučiću.
recovery-confirm-check = Zapisao/la sam 24 riječi.
recovery-continue = Nastavi
restore-title = Otključajte svoje podatke
restore-intro = Vaši su podaci šifrirani, ali njihov ključ nije u pohrani lozinki ovog računala, primjerice nakon prelaska na drugo računalo. Unesite svojih 24 riječi, odvojenih razmacima.
restore-button = Otključaj
restore-done = Otključano. Ključ je ponovno u pohrani lozinki ovog računala.
problem-recovery-invalid = Ovo nije 24 valjanih riječi za oporavak. Provjerite svaku riječ.
problem-recovery-wrong = Ove riječi ne otvaraju ove podatke. Pripadaju li drugom postavljanju?

reply-delete = Izbriši ovaj odgovor
reply-delete-confirm = Izbrisati? Setaright zaboravlja ovaj odgovor i njegovu oznaku. Izvornik ostaje u Vašem poštanskom sandučiću.
reply-delete-yes = Da, izbriši
reply-delete-no = Odustani
reply-deleted = Odgovor je izbrisan. Izvornik je još u Vašem poštanskom sandučiću.
settings-stored-replies = Spremljeni odgovori
replies-delete-all = Izbriši sve spremljene odgovore
replies-delete-all-confirm = Izbrisati sve? Setaright zaboravlja svaki odgovor i njegovu oznaku; Vaši zahtjevi, pisma i rokovi ostaju. Izvornici ostaju u Vašim poštanskim sandučićima.
replies-deleted-all = { $count ->
        [0] Nijedan odgovor nije bio spremljen.
        [one] Izbrisan je { $count } odgovor.
        [few] Izbrisana su { $count } odgovora.
       *[other] Izbrisano je { $count } odgovora.
    } Izvornici su još u Vašim poštanskim sandučićima.
replies-keep-note = Setaright sam ništa ne briše. Odgovori ostaju spremljeni dok ih ne izbrišete.
search-all-countries = Prikaži i tvrtke iz drugih zemalja

label-undeliverable = Nije dostavljeno
label-undeliverable-desc = Poštanski poslužitelj javlja da se zahtjev nije mogao dostaviti. Moguće je da ga tvrtka nikad nije primila.
label-portal_requested = Upućuje na obrazac ili portal
label-portal_requested-desc = Tvrtka traži da se zahtjev podnese putem web-obrasca, portala ili drugog kanala.
rule-undeliverable_period_not_running = Zahtjev nije dostavljen: nijedan rok ne teče dok ga ponovno ne pošaljete.
rule-portal_requested_does_not_move_the_date = Upućivanje na obrazac ili portal ne mijenja rok.
status-undeliverable = Nije dostavljeno
extra-title = Više popisa tvrtki
extra-intro = Popisi kontakata za zaštitu podataka za druge zemlje, iz javnih izvora. Popis se preuzima tek kad kliknete, izravno s mjesta na kojem je objavljen, i čuva se na ovom računalu. Setaright nije provjerila njegove unose; ako glavni imenik ima tvrtku, koristi se njegov unos.
extra-cnil-name = Francuska: organizacije sa službenikom za zaštitu podataka (CNIL)
extra-cnil-about = Oko 34 MB. Čuvaju se samo adrese funkcije, poput dpo@; adrese koje mogu imenovati osobu i telefonski brojevi izostavljaju se.
extra-mddr-name = Nizozemska: My Data Done Right
extra-mddr-about = Oko 2 MB, dohvaćeno u malim dijelovima. Djelomično zastarjelo.
extra-load = Preuzmi
extra-reload = Preuzmi ponovno
extra-remove = Ukloni
extra-loading = Preuzimanje … to može potrajati minutu.
extra-have = Organizacije: { $count }. Izvor: { $source }
extra-loaded = Gotovo. Preuzete organizacije: { $count }.
extra-removed = Popis je uklonjen s ovog računala.
notices-title = Obavijesti o otvorenom kodu
notices-intro = Setaright je izrađen softverom otvorenog koda i koristi otvorene podatke. Ovdje su njihovi nazivi i licencije.
notices-show = Prikaži
rule-three_months_dsg_ekd = Tri mjeseca od dana primitka zahtjeva (§ 16. st. 3. DSG-EKD, crkveni zakon o zaštiti podataka).
rule-extension_not_applied_dsg_ekd = Produljenje prema crkvenom zakonu ne izračunava se: datum ostaje nepromijenjen.
extra-maybe-newer = data.gouv.fr ažurira ovaj popis svaki mjesec; možda postoji novija verzija. Preuzmite ga ponovno.
about-title = O aplikaciji Setaright
about-free = Setaright je besplatan i otvorenog koda. Ako vam pomaže, možete podržati rad na njemu.
about-support = Podržite projekt

## Redesigned screens.
nav-home = Početna
ask-company = + Pitaj tvrtku
ask-by-name = Traži tvrtku po imenu
ask-title = Pitaj tvrtku
ask-intro = Tražite po imenu ili
back-home = ← Početna
choose-address = Odaberi adresu
connect-title = Koje tvrtke imaju vaše podatke?
connect-intro = Povežite sandučić koji koristite za kupnju i račune. Setaright prikazuje tvrtke koje vam pišu. Vi birate tko dobiva zahtjev.
connect-privacy = Čita se samo pošiljatelj i datum svake poruke, nikad tekst. Sve ostaje na ovom računalu. Kod Outlook.com i Gmaila prijavljujete se na njihovoj stranici; Setaright nikad ne vidi vašu lozinku.
connect-skip = Preskoči: tvrtke biram po imenu
country-home-question = Gdje živite?
country-others = Druge zemlje u kojima kupujete ili imate račune
find-in-mailbox = odaberite među tvrtkama u svom sandučiću
found-heading = Tvrtke koje vam pišu: { $count }
found-scanning-note = Samo pošiljatelji i datumi. Traje otprilike minutu.
found-show-all = Prikaži još: { $count }
found-tick = Označite koga želite pitati. Još se ništa ne šalje.
found-wrote = zadnji put { $date } · poruka: { $count }
goes-to = Ide na { $address }
helper-title = Pomoćnik za odgovore
helper-use = Koristi pomoćnika za odgovore
helper-settings-intro = Pomoćnik čita odgovore tvrtki na ovom računalu i predlaže što znače. Uvijek potvrđujete vi. Nijedan e-mail ne napušta ovo računalo.
helper-offer-title = Stigao je vaš prvi odgovor
helper-offer-text = Pomoćnik može čitati odgovore tvrtki i reći što znače. Radi na ovom računalu, pa ga nijedan e-mail ne napušta. Jednokratno preuzimanje od oko 3 GB.
helper-by-hand = Razvrstat ću sam
helper-download = Preuzmi pomoćnika
helper-downloading = Preuzimanje pomoćnika za odgovore …
home-empty-title = Još nema zahtjeva
home-empty-intro = Pronađite tvrtke koje vam pišu ili pitajte neku po imenu.
home-tab-all = Sve
home-tab-needs = Čeka vas
home-tab-wait = Čeka se
home-tab-done = Gotovo
later = Kasnije
letter-included = Što je uključeno
looks-like = Ovo izgleda kao
something-else = Ne, nešto je drugo
what-does-it-say = Što kaže ovaj odgovor?
mailbox-other = Drugi sandučić (T-Com, Yahoo …)
no-email-has-post = Nije poznata e-mail adresa. Upišite je ili pošaljite pismo poštom.
no-reply-warning = Ovo izgleda kao no-reply adresa. Možda nitko neće pročitati što tamo pošaljete.
prepare-requests = Pripremi zahtjeve: { $count }
privacy-policy-tip = Savjet: politika privatnosti tvrtke obično navodi pravu adresu.
request-kept = Spremljeno kao nacrt. Naći ćete ga na početnoj.
request-n-of = Zahtjev { $n } od { $total }
request-skip = Preskoči
search-label = Naziv tvrtke
sender-choice = { $address } · poruka: { $count }
senders-found = Pronađeno u vašem sandučiću. Odaberite jednu:
settings-more = Više
setup-step-of = Korak { $step } od { $steps }
typed-example = npr. privatnost@tvrtka.example
typed-label = Pošalji zahtjev na ovu e-mail adresu
welcome-title = Vratite svoje podatke
welcome-intro = Setaright pita tvrtke što znaju o vama ili traži brisanje, i prati njihove odgovore. Radi samo na ovom računalu.
who-title = Tko pita?
who-intro = Tvrtke trebaju vaše ime i adresu da vas pronađu. Upisujete ih jednom; ostaju na ovom računalu.
who-name = Ime i prezime
who-street = Ulica i broj
who-postcode = Poštanski broj
who-town = Mjesto
who-needed = Ispunite ime, ulicu i mjesto.
who-continue = Prikaži zahtjeve
who-optional = Neobavezno: pomozite tvrtkama da vas pronađu
who-optional-note = Ovi se podaci uključuju u svaki novi zahtjev kako bi tvrtka pronašla i starije zapise. U svakom zahtjevu možete ukloniti kvačicu.
who-former = Prijašnja adresa
who-former-example = npr. Stara ulica 5, 10000 Zagreb
who-former-note = prijašnja adresa
who-other = Druga e-mail adresa koju ste koristili
who-other-example = npr. ana1987@net.hr
write-by-post = Radije pošalji pismo poštom
write-to-address = Napiši zahtjev na ovu adresu
who-now = Vaše ime i trenutna adresa
who-save = Spremi i provjeri zahtjeve
who-missing = Ispunite ovo polje.
who-email-bad = Ovo nije e-mail adresa.
who-remove = Ukloni
who-other-addresses = Prijašnje adrese
who-add-address = Dodaj prijašnju adresu
who-other-emails = Druge e-mail adrese koje ste koristili
who-add-email = Dodaj e-mail adresu
home-find-button = Pronađi tvrtke u mom sandučiću
draft-delete = Izbriši ovaj zahtjev
draft-delete-confirm = Kliknite ponovno za brisanje
draft-delete-note = Nikad nije poslan, pa tvrtka ništa ne saznaje.
draft-deleted = Zahtjev izbrisan.
draft-delete-sent = Poslani zahtjev ostaje zabilježen i ne može se izbrisati.
address-from-directory-short = Iz imenika { $source }
request-next-running = Tvrtka ima vremena za odgovor do { $date }. Kad odgovor stigne, Setaright ga prikazuje ovdje.
request-next-reply = Stigao je odgovor. Pročitajte ga i potvrdite što kaže.
request-next-overdue = Rok je istekao bez potpunog odgovora. Uobičajeni sljedeći korak je podsjetnik.
request-next-waiting = Tvrtka prije odgovora treba nešto od vas. Pročitajte njezin posljednji odgovor.
request-next-question = Tvrtka vam je postavila pitanje. Sastavite svoj odgovor, upišite ga u označeno mjesto, provjerite ga i pošaljite. Dok ne odgovorite, Setaright ne može znati teče li rok tvrtke.
request-next-closed = Ovaj zahtjev je zatvoren. Nema više ništa za učiniti.
reply-to-request = Pogledaj zahtjev
provider-guide-title = Prije nego povežete { $provider }
provider-guide-empty = Gore upišite svoju e-mail adresu i Setaright će pokazati što prvo treba uključiti kod pružatelja.
provider-steps-gmx =
    Prijavite se na računalu na gmx.net. Kliknite krug sa svojim inicijalima, zatim „E-Mail-Einstellungen“.
    Pod „E-Mail empfangen“ otvorite „POP3/IMAP“ i uključite „POP3- und IMAP-Zugriff erlauben“.
    S prijavom u dva koraka: pod „Account verwalten“, „Login & Sicherheit“, „App-Passwörter“ izradite lozinku aplikacije i upišite je dolje umjesto lozinke za GMX.
    GMX isključuje ovaj pristup nakon dugog nekorištenja. Ako se Setaright kasnije ne može povezati, ponovno ga uključite.
provider-steps-webde =
    Prijavite se na računalu na web.de. Kliknite krug sa svojim inicijalima, zatim „E-Mail-Einstellungen“.
    Pod „E-Mail empfangen“ otvorite „POP3/IMAP“ i uključite „POP3- und IMAP-Zugriff erlauben“.
    S prijavom u dva koraka: pod „Account verwalten“, „Login & Sicherheit“, „App-Passwörter“ izradite lozinku aplikacije i upišite je dolje umjesto lozinke za WEB.DE.
    WEB.DE isključuje ovaj pristup nakon dugog nekorištenja. Ako se Setaright kasnije ne može povezati, ponovno ga uključite.
provider-steps-gmail =
    Najlakše: upotrijebite gumb Gmail gore. Tada ovdje ne treba lozinka.
    Za lozinku: uključite potvrdu u dva koraka u Google računu.
    Izradite lozinku aplikacije na myaccount.google.com/apppasswords i upišite je dolje.
provider-steps-icloud =
    Prijavite se na account.apple.com. Dvofaktorska autentifikacija mora biti uključena.
    Pod „Sign-In and Security“ odaberite „App-Specific Passwords“ i izradite jednu.
    Upišite tu lozinku dolje, a ne lozinku Apple računa.
provider-steps-mailbox =
    U mailbox.org kliknite zupčanik, zatim „Alle Einstellungen“, „Sicherheit“, „E-Mail-App-Passwörter“.
    Izradite lozinku za IMAP i SMTP i upišite je dolje. S prijavom u dva koraka je obavezna, inače radi i obična lozinka.
provider-steps-t-online =
    Prijavite se u Kundencenter tvrtke Telekom. Otvorite „Profil verwalten“, „Login-Daten“, „Weitere Passwörter“.
    Ondje postavite „Passwort für E-Mail-Programme“. Ne bi smjela biti ista kao vaša Telekomova lozinka za prijavu. Upišite je dolje.
    Iz inozemstva Telekom dopušta slanje i primanje pošte samo u vlastitoj aplikaciji Mail ili u usluzi E-Mail Center, pa se Setaright možda neće povezati dok putujete.
provider-steps-posteo =
    U Posteo webmailu otvorite postavke, zatim „My account“, „Password and security“.
    Pod „App passwords“ izradite jednu i potvrdite svojom Posteo lozinkom. Odmah je kopirajte: Posteo je prikazuje samo jednom.
    Upišite je dolje. Ako je uključena „dodatna zaštita računa e-pošte“ (additional email account protection), trebate je; inače radi i vaša uobičajena Posteo lozinka.
provider-steps-yahoo =
    Otvorite sigurnosnu stranicu Yahoo računa: login.yahoo.com/account/security.
    Pod „External connections“ odaberite „Create app password“, dajte joj ime i izradite je.
    Upišite tu lozinku dolje.

suggest-button = Predložite odgovore
suggest-intro = Pomoćnik na ovom računalu može predložiti odgovore na pitanje tvrtke. Vi odabirete jedan i još ga možete promijeniti. Ništa se ne šalje.
suggest-working = Pomoćnik čita pitanje. To može potrajati minutu.
suggest-pick = Upotrijebite ovaj odgovor
suggest-not-possible = Odgovori se mogu predlagati samo za neposlani odgovor na pitanje tvrtke.
suggest-no-helper = Pomoćnik za odgovore nije uključen. Uključite ga u postavkama da biste dobivali predložene odgovore ili odgovor napišite sami.
suggest-failed = Pomoćnik ovaj put nije mogao predložiti odgovor. Napišite ga sami.
