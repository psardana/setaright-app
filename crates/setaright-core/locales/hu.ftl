# Machine-translated from en.ftl on 12 November 2026; not yet reviewed by a native speaker.

app-name = Setaright

label-auto_reply = Automatikus válasz
label-auto_reply-desc = Távollétről szóló értesítés vagy automatikus visszaigazolás.
label-acknowledged = Átvétel visszaigazolva
label-acknowledged-desc = A vállalat megkapta a kérelmet, többet nem közölt.
label-id_requested = Személyazonosság igazolása kérve
label-id_requested-desc = A vállalat igazolást kér arról, hogy Ön kicsoda.
label-clarification_requested = Visszakérdezés
label-clarification_requested-desc = A vállalatnak szüksége van egy adatra Öntől.
label-extension_claimed = Hosszabb határidő igényelve
label-extension_claimed-desc = A vállalat meghosszabbítja a határidőt.
label-answered = Megválaszolva
label-answered-desc = A vállalat megadta az információt.
label-refused = Elutasítva
label-refused-desc = A vállalat elutasítja a kérelmet.
label-deleted = Törölve
label-deleted-desc = A vállalat megerősíti a törlést.
label-unclear = Nem egyértelmű
label-unclear-desc = Egyik fenti kategóriába sem illik.

kind-access = Hozzáférési kérelem
kind-erasure = Törlési kérelem
kind-reminder = Emlékeztető
kind-id_reply = Válasz a személyazonosság-igazolási kérésre
kind-clarification_reply = Válasz a cég kérdésére

due-on = Határidő: { $date }
overdue-days = { $days ->
    [one] { $days } napja lejárt
   *[other] { $days } napja lejárt
}
days-left = { $days ->
    [one] { $days } nap van hátra
   *[other] { $days } nap van hátra
}
waiting-for-proof = Az Ön személyazonosság-igazolására vár
closed = Lezárva
overdue-note = A "Lejárt" a naptár szerinti állapotot jelenti, nem azt, hogy a vállalat megszegte a törvényt.

decided-rules = Szabályok
decided-model = Helyi MI
decided-person = Ön
decided-nobody = Senki
confirmed-by-you = Ön megerősítette
not-confirmed = nincs megerősítve

setting-local-ai-on = Rögzített szabályok és helyi MI
setting-local-ai-off = Csak rögzített szabályok, MI nélkül
setting-mail-check-on-request = Csak ha a "Levelek ellenőrzése" gombra kattintok
setting-mail-check-every-6-hours = Megnyitáskor és 6 óránként

send-button = Küldés ide: { $company }
read-all-checkbox = A teljes kérelmet elolvastam.
nothing-sent = Semmi sem lett elküldve.

month-1 = január
month-2 = február
month-3 = március
month-4 = április
month-5 = május
month-6 = június
month-7 = július
month-8 = augusztus
month-9 = szeptember
month-10 = október
month-11 = november
month-12 = december
month-name-1 = január
month-name-2 = február
month-name-3 = március
month-name-4 = április
month-name-5 = május
month-name-6 = június
month-name-7 = július
month-name-8 = augusztus
month-name-9 = szeptember
month-name-10 = október
month-name-11 = november
month-name-12 = december
month-short-1 = jan.
month-short-2 = febr.
month-short-3 = márc.
month-short-4 = ápr.
month-short-5 = máj.
month-short-6 = jún.
month-short-7 = júl.
month-short-8 = aug.
month-short-9 = szept.
month-short-10 = okt.
month-short-11 = nov.
month-short-12 = dec.
weekday-1 = hétfő
weekday-2 = kedd
weekday-3 = szerda
weekday-4 = csütörtök
weekday-5 = péntek
weekday-6 = szombat
weekday-7 = vasárnap
date-short = { $month } { $day }.
date-medium = { $year }. { $month } { $day }.
date-long = { $year }. { $month } { $day }., { $weekday }

nav-overview = Áttekintés
nav-new = Új kérelem
nav-companies = Vállalatok
nav-details = Az Ön adatai
nav-settings = Beállítások
check-mail = Levelek ellenőrzése
checked-at = A levelek utoljára ellenőrizve: { $time }
checked-never = A levelek még nem lettek ellenőrizve
check-mail-done = { $count ->
    [0] Nincs új válasz.
    [one] 1 új válasz.
   *[other] { $count } új válasz.
}

overview-title = { $count ->
    [0] Ma semmi sem vár Önre
    [one] Ma egy dolog vár Önre
   *[other] Ma { $count } dolog vár Önre
}
todo-reply = { $company } válaszolt.
todo-reply-suggest = { $company } válaszolt. A helyi MI ezt javasolja: "{ $label }".
todo-reply-when = A válasz kelte: { $date }
todo-reply-action = A válasz elolvasása
todo-overdue = { $company }: a határidő { $date } napján lejárt.
todo-overdue-when = Utolsó válasz: { $label }, { $date }
todo-overdue-when-none = Eddig nem érkezett válasz
todo-overdue-action = Emlékeztető megírása
todo-answer-action = A válasz megfogalmazása
todo-draft = Az Ön levele { $company } részére nincs elküldve.
todo-draft-when = Piszkozat kelte: { $date }
todo-draft-action = Ellenőrzés és küldés
home-action-view = Megnyitás
your-requests = Az Ön kérelmei
count-open-done = Nyitott: { $open }   Kész: { $done }
column-company = Vállalat
column-status = Állapot
today-marker = ma
sub-sent = { $kind }, elküldve: { $date }
sub-draft = { $kind }, piszkozat ({ $date })
lane-not-sent = még nincs elküldve
deadline-on = Határidő: { $date }
status-reply-waits = A válasz Önre vár
status-not-sent = Nincs elküldve
status-answered-on = { $date }, { $who }
legend-running = A határidő fut
waiting-for-answer = Az Ön válaszára vár
legend-overdue = A határidő lejárt
legend-reply-confirmed = Válasz, Ön megerősítette
legend-reply-waiting = Válasz, Önre vár
no-requests = Még nincs kérelem. Készítsen egyet az "Új kérelem" alatt.

reply-title = { $company } válasza
reply-meta-from = Feladó
reply-meta-on = Dátum
reply-meta-subject = Tárgy
label-heading = Címke
ai-suggests = A helyi MI ezt javasolja
suggestion-basis = A megjelölt mondat alapján. Addig nem számít, amíg Ön el nem fogadja.
accept-suggestion = Igen, { $label }
classify-otherwise = Másik címke választása
confirm-label = Megerősítés: { $label }
set-label = Címke beállítása
marked-note = A címke a megjelölt mondaton alapul.
quote-outside = Az idézet nem szerepel a fenti szövegben; a tárgyból vagy egy fejlécből származik: { $quote }
quote-removed-note = Az Ön saját levele, amelyet a válasz alatt idéznek, el van rejtve.
hidden-text-note = Ez az e-mail olyan szöveget rejt, amelyet egy levelezőprogram nem jelenítene meg. Nem lett elolvasva. Ezt írja:
no-suggestion-note = A rögzített szabályok nem találtak egyértelmű mondatot. Kérjük, olvassa el a választ, és válasszon.
labels-fixed-note = Csak a megerősített címkék tolják el a határidőt, vagy zárnak le egy kérelmet. A címkék rögzített listát alkotnak; a Setaright nem ad tanácsot arról, mi legyen a következő lépés.
label-saved = Címke mentve.
back-to-overview = Áttekintés

letter-not-sent = Még nincs elküldve
letter-sent-on = Elküldve: { $date }
field-to = Címzett
field-from = Feladó
field-subject = Tárgy
field-address-from = Feladó címe
field-text = Levélszöveg
letter-whole = A fenti szöveg a teljes üzenet. A levélszövegbe csak az Ön neve, címe, a vállalat, a dátumok és az Ön által bejelölt adatok kerültek; a Setaright nem ír és nem módosít mondatokat.
letter-details-title = Ezek az adatok kerülnek a levélbe
letter-details-always = Az Ön neve és jelenlegi címe mindig szerepel benne.
letter-details-minimal = Csak annyi, amennyi ahhoz kell, hogy a vállalat megtalálja Önt. Amit nem jelöl be, azt nem tudja meg.
letter-details-none = Nincs további mentett adat. Az “Az Ön adatai” alatt régi e-mail-címeket és korábbi lakcímeket adhat hozzá.
letter-details-sender = az a cím, ahonnan ezt a levelet küldik
letter-details-updated = A levél megváltozott. Kérjük, olvassa el újra teljes egészében.
goes-via = Kimenő postafiók: { $account } ({ $host }).
goes-by-post = Ennek a cégnek nincs e-mail-címe a jegyzékben, ezért a levél postán megy. A Setaright PDF-ként menti: nyomtassa ki, írja alá és adja postára.
pdf-button = Mentés PDF-be nyomtatáshoz
pdf-saved = Mentve: { $file }. Nyomtassa ki, írja alá és adja postára, majd jegyezze fel a feladás napját.
posted-title = Feladta?
posted-intro = Az egyhónapos határidő a levél feladásának napjától számít.
posted-label = Feladva:
posted-button = Feladottként rögzítés
posted-done = Rögzítve: feladva { $date }. A határidő ettől a naptól számít.
posted-date-bad = Adja meg a levél feladásának napját: ne a jövőben, és ne a levél kelte előtt.
by-post-short = postán (kinyomtatandó levél)
by-post-note = Nincs e-mail-cím a jegyzékben: a levél postán megy. A Setaright nyomtatható PDF-et készít belőle.
keep-draft = Megtartás piszkozatként
must-tick = Előbb jelölje be a négyzetet: addig semmi sem megy el, amíg el nem olvasta a teljes levelet.
letter-changed = Nem lett elküldve: a levél megváltozott, miután ez a képernyő megnyílt. Olvassa el újra.
letter-sent = Elküldve. Az üzenet a kérelemmel együtt rögzítve van.

country-at = Ausztria
country-be = Belgium
country-bg = Bulgária
country-cy = Ciprus
country-cz = Csehország
country-de = Németország
country-dk = Dánia
country-ee = Észtország
country-es = Spanyolország
country-fi = Finnország
country-fr = Franciaország
country-gr = Görögország
country-hr = Horvátország
country-hu = Magyarország
country-ie = Írország
country-it = Olaszország
country-lt = Litvánia
country-lu = Luxemburg
country-lv = Lettország
country-mt = Málta
country-nl = Hollandia
country-pl = Lengyelország
country-pt = Portugália
country-ro = Románia
country-se = Svédország
country-si = Szlovénia
country-sk = Szlovákia
country-is = Izland
country-li = Liechtenstein
country-no = Norvégia
country-ch = Svájc
country-gb = Egyesült Királyság

setup-welcome = Üdvözli a Setaright
setup-intro = Segítségével megkérdezheti a vállalatoktól, milyen adatokat tárolnak Önről, és kérheti azok törlését. Minden ezen a számítógépen marad.
setup-step-countries = Országok
setup-step-mailboxes = Postafiókok
setup-step-details = Az Ön adatai
setup-step-ai = Helyi MI
setup-step-found = Vállalatok keresése (nem kötelező)
language-menu = Nyelv
language-machine-short = gépi fordítás
language-machine-note = Ezt a nyelvet gép fordította, és anyanyelvi beszélő még nem ellenőrizte.
countries-title = Hol van fiókja vagy szerződése?
countries-intro = Először az az ország, ahol él, majd minden ország, ahol vásárol, fiókja van, vagy korábban lakott.
country-add = Ország hozzáadása …
country-home = lakóhely
directory-title = Vállalati jegyzék
directory-none = Még nincs letöltve. A Datenanfragen.de mintegy 3000 vállalat adatvédelmi kérelmekhez használható címét teszi közzé, szabadon felhasználható (CC0), kb. 2 MB. A későbbi keresés semmit sem közöl egyetlen szerverrel sem.
directory-have-undated = { $count } vállalat az Ön országaihoz (összesen { $total }).
directory-download = A jegyzék letöltése
directory-have = { $count } vállalat az Ön országaihoz (összesen { $total }), állapot: { $date }.
directory-local-note = A jegyzék ezen a számítógépen marad. A keresés nem közli egyetlen szerverrel sem, mely vállalatokat nézi.
mailboxes-title = Az Ön postafiókjai
mailboxes-intro = Adja hozzá az összes postafiókot, amelyet megadott vállalatoknak, a régieket is. A válaszok oda érkeznek, ahonnan írt.
mailboxes-reads-only = A Setaright csak a kérelmeire érkező válaszokat olvassa, és semmit sem módosít: semmit nem töröl, nem helyez át és nem jelöl olvasottnak.
mailbox-add = Postafiók hozzáadása
mailbox-email = E-mail-cím
mailbox-password = Jelszó vagy alkalmazásjelszó
mailbox-password-note = Ennek a számítógépnek a jelszótárolójában tárolódik, soha nem fájlban.
mailbox-connect = Csatlakozás és ellenőrzés
mailbox-hand-only = Nincs kapcsolat: a leveleket a saját levelezőprogramomból küldöm
mailbox-checked = Csatlakozva. Az olvasás és a küldés működik; a postafiókban semmi sem változott.
mailbox-remove = Eltávolítás
mailbox-none = Még nincs postafiók.
mailbox-not-email = “{ $email }” nem e-mail-cím.
mailbox-email-first = Először írja be fent a postafiók e-mail-címét, majd kattintson újra.
mailbox-exists = { $email } már szerepel.
mailbox-needs-name = Először adja meg a nevét az “Az Ön adatai” alatt; ez minden levél feladója.
how-password = jelszó
how-browser = böngészős bejelentkezés
how-hand-only = nincs kapcsolat: a leveleket átadjuk a levelezőprogramnak
details-title = Mi alapján ismerhetik fel Önt a vállalatok?
details-intro = A vállalatok ezekkel az adatokkal keresnek az adataik között. Egy elfelejtett régi e-mail-cím egy egész ügyfélfiók kulcsa lehet. Csak itt tárolódik; a levél csak azt tartalmazza, amit Ön kiválaszt.
kind-name = Nevek
kind-email = E-mail-címek
kind-address = Postai címek
kind-phone = Telefonszámok
kind-birthdate = Születési dátum
detail-add = Hozzáadás
detail-note = Megjegyzés (nem kötelező)
detail-remove = Eltávolítás
ai-title = Hogyan legyenek címkézve a válaszok?
ai-on-desc = A rögzített szabályok felismerik az egyértelmű mondatokat. A többinél egy ezen a számítógépen futó nyelvi modell elolvassa a választ, és címkét javasol, megjelölve azt a mondatot, amelyre épül. A modell (3–5 GB) ezen a számítógépen marad, és csak a válasz olvasása közben fut; semmi sem hagyja el a számítógépet.
ai-off-desc = Az egyértelmű mondatokat felismerjük; minden mást Ön olvas el és címkéz. Nincs mit letölteni.
setup-back = Vissza
setup-next = Tovább
setup-finish = A beállítás befejezése
setup-later = Mindent módosíthat később a Beállításoknál.

new-title = Új kérelem
new-intro = Kinek szeretne írni?
search-company = Vállalat vagy márka keresése
search-none = Nem található cég. Próbáljon másik nevet, vagy mutassa más országok cégeit is.
search-hint = A keresés csak az ezen a számítógépen lévő jegyzékben történik, az Ön országaira.
want-title = Mit szeretne?
want-access = Mondják meg, mi van Önöknél
want-access-desc = Milyen adatokat tárolnak rólam, honnan és mire? (GDPR 15. cikk)
want-erasure = Töröljék az adataimat
want-erasure-desc = Töröljék az adataimat. (GDPR 17. cikk)
draft-button = Kérelem megírása
no-email-in-record = Ennek a cégnek sem e-mail-címe, sem postacíme nincs a jegyzékben; a Setaright nem tud írni neki.
need-mailbox = Előbb adjon hozzá egy postafiókot (Beállítások), hogy a levélnek legyen feladója.
send-from = Feladó postafiók
send-from-note = A levél ebből a postafiókból megy ki, és a válasz is ide érkezik. A legjobb az a postafiók, amelynek címe alapján a vállalat ismeri Önt.

history-title = Előzmények
history-sent = { $kind } elküldve
history-reply = Válasz: { $label }
history-due = Határidő
history-today = Ma
how-computed = Hogyan számoltuk ki

companies-title = Vállalatok
companies-count = Az ezen a számítógépen lévő jegyzékben { $count } vállalat található.
update-check = Új verzió keresése
update-current = Önnél a legfrissebb verzió van. Semmi sem lett letöltve.
update-new = Új verzió ({ $date }): { $added } új, { $changed } módosított, { $removed } eltávolított.
update-apply = Az új verzió átvétele
update-applied = A jegyzék frissítve. Az Ön saját javításai megmaradtak.

found-title = Vállalatok keresése a postafiókjaiban
found-intro = A Setaright megkeresheti, hogy a jegyzék mely vállalatai írtak Önnek. Csak a beérkezett levelek feladója és dátuma kerül beolvasásra: tárgy, szöveg és melléklet nem. Semmi sem módosul, és az eredmény ezen a számítógépen marad, amíg Ön nem törli.
found-scan = Feladók és dátumok beolvasása
found-scan-again = Újraolvasás
found-scanning = Feladók beolvasása …
found-summary = { $date } napján { $mailboxes ->
        [one] egy postafiókban
       *[other] { $mailboxes } postafiókban
    } { $messages ->
        [one] egy üzenet feladója és dátuma
       *[other] { $messages } üzenet feladója és dátuma
    } beolvasásra került. { $companies ->
        [0] A jegyzékből egy vállalat sincs közöttük.
        [one] Köztük egy a jegyzékben szereplő vállalat van.
       *[other] Köztük { $companies } a jegyzékben szereplő vállalat van.
    }
found-col-company = Vállalat
found-col-wrote-to = Ide írt
found-col-last = Utolsó levél
found-already = Van már kérelem
found-no-email = Nincs ismert e-mail-cím
found-more = … továbbiak megjelenítése
found-not-preticked = Semmi sincs előre bejelölve: Ön dönti el, melyik vállalat kap kérelmet.
found-nothing-sent-title = Itt semmi sem megy el.
found-nothing-sent = Még semmi nem megy el. Minden kérelmet ellenőriz küldés előtt.
found-draft-button = Piszkozatok létrehozása
found-none-ticked = Kérjük, jelöljön be legalább egy vállalatot.
found-not-in-result = “{ $slug }” nincs az eredményben.
found-drafted = { $count ->
        [0] Nem készült piszkozat.
        [one] Egy piszkozat készült.
       *[other] { $count } piszkozat készült.
    } Semmi sem lett elküldve; a piszkozatok az áttekintésben vannak.
found-skipped-no-email = Sem e-mail-, sem postacím a jegyzékben, ezért nincs piszkozat: { $names }
found-skipped-already = Már megkérdezett, ezért nincs piszkozat: { $names }
found-clear = Eredmény törlése
found-cleared = Az eredmény törölve.
found-empty = A jegyzékből nem található vállalat.
found-need-mailbox = Ehhez kapcsolattal rendelkező postafiók kell. A Setaright kapcsolat nélkül nem tud postafiókot olvasni.
found-need-directory = Előbb töltse be a vállalati jegyzéket (az “Országok” lépésnél, vagy a “Vállalatok” alatt).

settings-title = Beállítások
settings-language = Nyelv
settings-countries = Országok
settings-ai = Válaszok címkézése
settings-mail-check = Új levelek
settings-updates = Frissítések
update-this-version = Ez a Setaright { $version }.
update-check-now = Ellenőrzés most
setting-update-check-on-request = Csak ha az „Ellenőrzés most” gombra kattintok
setting-update-check-weekly = Hetente egyszer, az alkalmazás megnyitásakor
update-privacy = A Setaright csak a legújabb verzió számát kérdezi le a GitHub oldalról. Önről és kérelmeiről semmi sem kerül elküldésre, és semmi sem töltődik le vagy települ magától.
update-newest = Önnél a legújabb verzió van ({ $version }).
update-available = Megjelent a(z) { $version } verzió (Önnél: { $current }). Töltse le a GitHub oldalról, és telepítse ennek a helyére; kérelmei és beállításai ezen a számítógépen maradnak.
update-open-page = Letöltési oldal megnyitása
update-failed = A GitHub nem érhető el. Ellenőrizze az internetkapcsolatot, és próbálja újra.
settings-saved = Mentve.

rule-one_month_from_receipt = Egy hónap a kérelem beérkezésének napjától (GDPR 12. cikk (3) bekezdés).
rule-moved_to_next_working_day = Az utolsó nap hétvégére vagy ünnepnapra esett, ezért a következő munkanapra tolódik.
rule-unconfirmed_replies_ignored = Az Ön által meg nem erősített válaszokat nem vesszük figyelembe.
rule-acknowledgement_does_not_move_the_date = Az átvétel visszaigazolása nem tolja el a határidőt.
rule-closed_by_reply = Az Ön által megerősített válasz lezárja a kérelmet.
rule-overdue = Az utolsó nap eltelt anélkül, hogy a kérelmet lezáró válasz érkezett volna.
rule-extension_notice_within_first_month_three_months_total = A vállalat az első hónapon belül hosszabb határidőt igényelt: összesen három hónap.
rule-extension_notice_after_first_month_not_applied = A vállalat az első hónap letelte után igényelt hosszabb határidőt; ezt nem alkalmazzuk.
rule-extension_reasons_not_checked = Nem vizsgáljuk, hogy a hosszabb határidő indokai megállnak-e.
rule-id_requested_period_not_running = A vállalat személyazonosság-igazolást kért; addig nem számolunk határidőt, amíg Ön azt meg nem adja.
rule-id_requested_new_month_from_proof = Teljes új hónap számít attól a naptól, amikor Ön megadta a személyazonosság-igazolást.
rule-id_request_effect_on_period_is_unsettled = Hogy a személyazonosság-igazolás kérése hogyan hat a határidőre, jogilag nem rendezett; a Setaright az óvatos értelmezést követi.
rule-clarification_waiting_for_your_answer = A cég az Ön válaszára vár. A megjelenített határidő abból indul ki, hogy a határidő tovább fut; a jog nem rendezi, hogy egy visszakérdés megállítja-e.
rule-clarification_date_shown_both_ways = A jog nem rendezi, hogy egy visszakérdés megállította-e a határidő futását, ezért mindkét dátum látható: az első, ha a határidő tovább futott, a második, ha az Ön válaszáig szünetelt. A kérelem csak a későbbi dátum után számít lejártnak.
history-due-paused = Határidő, ha szünetelt
rule-clarification_requested_effect_on_period_not_modelled = A visszakérdezés hathat a határidőre; a Setaright ezt nem számolja.

note-webform = A jegyzék szerint a vállalat a kérelmeket webes űrlapon fogadja.
note-webform-at = A jegyzék szerint a vállalat a kérelmeket webes űrlapon fogadja: { $url }
note-other-medium = A jegyzék szerint a vállalat a kérelmeket nem e-mailben, hanem ezen a módon kéri: { $medium }.
medium-letter = postai levél
medium-fax = fax
note-id-document = A jegyzék szerint ez a vállalat minden kérelemhez személyazonosító okmányt kér.
note-wants = A jegyzék felsorolja, mire van szüksége a vállalatnak az Ön azonosításához: { $list }.
note-optional = { $item } (nem kötelező)
note-special-text = A jegyzék a Datenanfragen.de projekt egy különleges kérelemszövegét említi ({ $names }). A Setaright nem rendelkezik ezzel a szöveggel; a levél az általános, a GDPR-ra hivatkozó változat.
note-comment = Megjegyzés a jegyzékben: { $comment }
note-scraped = Adatminőség: gép gyűjtötte, ember nem ellenőrizte.
note-imported = Adatminőség: másik adatkészletből átvéve.
note-from-list = A listából: { $source }. A Setaright nem ellenőrizte.

address-from-directory = vállalati jegyzék, “{ $slug }” bejegyzés
address-from-directory-source = vállalati jegyzék, “{ $slug }” bejegyzés ({ $source })
address-from-typed = Ön írta be
address-from-request = az a cím, ahová a kérelmet küldték
address-from-reply = a(z) { $number }. válasz feladója

text-built-in = Beépített szöveg, { $kind }, { $language }
text-own = Az Ön saját szövege, { $kind }, { $language }
text-edited = { $name }, Ön módosította
letter-language-de = német
letter-language-en = angol
letter-language-cs = cseh
letter-language-el = görög
letter-language-es = spanyol
letter-language-fr = francia
letter-language-hr = horvát
letter-language-it = olasz
letter-language-nl = holland
letter-language-pt = portugál
letter-language-ro = román
letter-language-sv = svéd

mail-problem-unreachable = A szerver nem érhető el. Helyes a szerver neve és a port, és online van a számítógép?
mail-problem-tls = A titkosított kapcsolatot nem sikerült létrehozni.
mail-problem-login = A szolgáltató elutasította a bejelentkezést: hibás jelszó, kikapcsolt IMAP, vagy alkalmazásjelszóra van szükség.
mail-problem-sending = Az olvasás működik, de a küldéshez használt szerver elutasította a bejelentkezést.
mail-problem-no-password = Ehhez a postafiókhoz nincs jelszó a jelszótárolóban. Távolítsa el a postafiókot, és adja hozzá újra.
mail-problem-no-store = Ezen a számítógépen nincs elérhető jelszótároló (Linuxon például GNOME Keyring vagy KWallet). Enélkül a Setaright sem jelszót, sem bejelentkezési kulcsot nem tud megőrizni vagy olvasni.
mail-problem-other = A postafiók ellenőrzése nem sikerült.
mail-problem-detail = Technikai részlet: { $detail }
provider-unknown = A Setaright nem ismeri ennek a szolgáltatónak a szervernevét. Adja meg őket az “IMAP / SMTP” alatt.

provider-hint-gmx = Előbb kapcsolja be a POP3/IMAP-hozzáférést a GMX beállításaiban. A GMX hosszú használaton kívüliség után újra kikapcsolja.
provider-hint-webde = Előbb kapcsolja be a POP3/IMAP-hozzáférést a WEB.DE beállításaiban. A WEB.DE hosszú használaton kívüliség után újra kikapcsolja.
provider-hint-gmail = Az IMAP mindig be van kapcsolva. A jelszavas bejelentkezéshez kétlépcsős azonosítás és alkalmazásjelszó kell; a Google szerint az alkalmazásjelszavak használata nem ajánlott.
provider-hint-icloud = Hozzon létre alkalmazásspecifikus jelszót az Apple-fiókjához, és használja itt.
provider-hint-t-online = A levelezőprogramoknak a külön “Passwort für E-Mail-Programme” jelszó kell, amelyet a Telekom ügyfélközpontjában állíthat be.
provider-hint-mailbox = A felhasználónév a fő cím. Kétfaktoros bejelentkezésnél alkalmazásjelszó kell.
provider-hint-posteo = A felhasználónév a teljes Posteo-cím. Hozzon létre alkalmazásjelszót, és használja mindkét szerverhez.
provider-hint-microsoft = A Microsoft 2024. szeptember 16. óta nem fogad el jelszót levelezőprogramoktól. Használja a “Bejelentkezés a böngészőben” lehetőséget: a Microsoft saját oldalán jelentkezik be. Előbb az Outlook.com-ban kapcsolja be: Beállítások, Levelezés, Továbbítás és IMAP, “Eszközök és alkalmazások IMAP-használatának engedélyezése”.
provider-hint-yahoo = Hozzon létre alkalmazásjelszót a Yahoo- vagy AOL-fiókja biztonsági beállításaiban, és használja itt.
provider-hint-orange = Állítólag: kapcsolja be a POP/IMAP-hozzáférést a fiók biztonsági beállításaiban (lehet, hogy az otthoni Livebox-hálózat kell hozzá), és hozza létre a jelszót harmadik fél levelezőprogramjaihoz.
provider-hint-libero = Kétlépcsős bejelentkezésnél a Libero alkalmazásspecifikus jelszót kér (“Password Sicura specifica per app”). Állítólag az IMAP ingyenes fiókokon korlátozott lehet.
provider-hint-wp = Állítólag: kapcsolja be az IMAP-ot az Opcje > IMAP/POP alatt; kétlépcsős bejelentkezésnél használja a levelezőprogramokhoz való jelszót.
provider-hint-onet = Állítólag: kapcsolja be az IMAP-ot az Ustawienia > Konto alatt; kétlépcsős bejelentkezésnél használjon alkalmazásjelszót.
provider-hint-interia = Állítólag: állítsa a “korzystam z programu pocztowego” beállítást TAK-ra. A kétlépcsős bejelentkezés állítólag teljesen kizárja a levelezőprogramokat.
provider-hint-seznam = Kétlépcsős bejelentkezésnél a Seznam külön hozzáférési jelszót kér a levelezőprogramokhoz. A Seznamnál van böngészős bejelentkezés, de a Setaright még nem támogatja.
provider-hint-tuta = A Tuta egyetlen levelezőprogramot sem enged a postafiókba. Válassza a “Nincs kapcsolat” lehetőséget: a Setaright előkészíti a leveleket, Ön a Tutából küldi el őket.
provider-hint-proton = A Proton csak a fizetős csomagokban, a Proton Bridge-en át enged be levelezőprogramokat. Enélkül válassza a “Nincs kapcsolat” lehetőséget.

problem-other = Ez nem sikerült.
problem-detail-not-yours = Ez az adat nem az Öné, vagy úgyis minden levélben szerepel.
problem-already-sent = Ez a levél már el lett küldve, és nem módosítható.
problem-saved-for-mail-program = Ez a levél el lett mentve a levelezőprogramjának, és már nem módosítható. Készítsen új piszkozatot.
problem-details-requests-only = Adatokat csak hozzáférési és törlési kérelemhez lehet kiválasztani.
problem-draft-edited = Ez a levél már nem egyezik a szövegével: szerkesztették, vagy azóta a szöveg vagy az Ön adatai változtak. Az adatok kiválasztásához készítsen új piszkozatot.
problem-answer-gap = A levélben még benne van a megjelölt üres hely. Előbb írja oda a válaszát; utána elküldhető.
problem-no-details-place = Az Ön saját levélszövegében nincs hely további adatoknak. Írja a { "{{details}}" } jelölőt külön sorba oda, ahová az adatoknak kerülniük kell.
problem-letter-needs-name = A levélhez szükség van az Ön nevére. Adja meg az “Az Ön adatai” alatt.
problem-letter-needs-address = A levélhez szükség van az Ön postai címére. Adja meg az “Az Ön adatai” alatt.
problem-letter-needs-company = A levélhez szükség van a vállalat nevére.
problem-empty = Kérjük, előbb írjon be valamit.
problem-detail-kind = A Setaright nem ismeri ezt az adattípust.
problem-not-email = “{ $value }” nem e-mail-cím.
problem-detail-exists = “{ $value }” már szerepel.
problem-directory-empty = A vállalati jegyzék üres. Töltse be a “Vállalatok” alatt.
problem-record-no-email = A jegyzékben nincs sem e-mail-, sem postacím ehhez: { $company }; a Setaright nem tud írni neki. Nem készült semmi.
problem-publisher-http = A Datenanfragen.de HTTP { $code } hibával válaszolt. Semmi sem változott.
problem-directory-shrank = Az új verzióban csak { $new } vállalat van a jelenlegi { $now } helyett. Ez hibásnak tűnik, ezért semmi sem változott.
problem-directory-unreadable = A közzétett jegyzéket nem sikerült beolvasni. Semmi sem változott.
problem-not-overdue = Ez a kérelem még nem járt le. Emlékeztetőt a határidő lejárta után kínálunk fel.
problem-no-connection = A(z) { $account } postafióknak nincs kapcsolata; a Setaright nem tud belőle küldeni. Küldje el a levelet a saját levelezőprogramjából.
directory-problem = A jegyzéket nem sikerült betölteni. Online van a számítógép?

ai-read = { $count ->
        [one] A helyi MI elolvasott egy választ, amelyet a rögzített szabályok nyitva hagytak.
       *[other] A helyi MI { $count } választ olvasott el, amelyet a rögzített szabályok nyitva hagytak.
    } Javaslatai csak akkor számítanak, ha Ön elfogadja őket.
ai-no-model = A helyi MI be van kapcsolva, de nincs beállítva modell (Beállítások). Amit a rögzített szabályok nyitva hagytak, javaslat nélkül vár Önre.
ai-not-started = A helyi MI nem indítható el. Amit a rögzített szabályok nyitva hagytak, javaslat nélkül vár Önre.
ai-model-ready = Modell: { $file } ({ $size } GB), ezen a számítógépen. Csak akkor indul el, amikor egy válaszhoz szükség van rá, utána leáll.
ai-model-missing = Még nincs beállítva modell. Töltsön le egyet egy kattintással, vagy adja meg egy modellfájl (.gguf) elérési útját.
ai-no-runner = A llama.cpp program (“llama-server”) nem található ezen a számítógépen.
ai-engine-packed = MI-program: llama.cpp { $version }, az alkalmazásba építve.
ai-engine-other = MI-program: llama.cpp { $version }, innen: { $path }.
ai-model-no-file = A(z) { $path } helyen nincs fájl.
ai-model-path = Modellfájl (.gguf)
ai-model-save = Mentés

letter-record-notes = Mit mond a vállalati jegyzék
letter-record-notes-hint = Csak tájékoztatásul: a Setaright emiatt semmit sem változtat a levélben.

mailbox-checked-ispdb = Csatlakozva. Az olvasás és a küldés működik; a postafiókban semmi sem változott. A szerverbeállítások a Thunderbird adatbázisából származnak ({ $provider }); a mostani bejelentkezés megerősítette őket.
mailbox-ispdb-unchecked = A szerverbeállítások a Thunderbird adatbázisából származnak ({ $provider }), és a Setaright nem ellenőrizte őket. Másokat is megadhat az “IMAP / SMTP” alatt.

signin-button = Bejelentkezés a böngészőben
signin-microsoft = Bejelentkezés Outlook.com / Hotmail fiókkal
signin-google = Bejelentkezés Gmail-fiókkal
signin-no-address = A szolgáltató nem közölte, melyik címmel jelentkezett be. Semmi sem lett mentve. Írja be fent a címet, és jelentkezzen be újra.
signin-other-address = { $signed } címmel jelentkezett be, de fent { $typed } szerepel. Semmi sem lett mentve. Ürítse ki a mezőt, vagy írja be azt a címet, amellyel bejelentkezett.
signin-waiting = Várakozás a böngészős bejelentkezésre …
signin-note = Az Outlook.com, Hotmail, Live és Gmail esetén: a szolgáltató saját oldalán jelentkezik be. A Setaright soha nem látja a jelszavát; a jelszótároló csak egy bejelentkezési kulcsot tárol, amelyet a szolgáltatónál bármikor visszavonhat.
signin-not-offered = A Setaright nem kínál böngészős bejelentkezést ehhez: { $email }. Használjon jelszót vagy alkalmazásjelszót.
signin-not-registered = A(z) { $provider } általi bejelentkezés akkor lesz elérhető, ha a Setaright alkalmazásként be lesz jegyezve náluk. Addig válassza a “Nincs kapcsolat” lehetőséget, és a leveleket küldje saját levelezőprogramjából.
signin-failed = A böngészős bejelentkezés nem sikerült. Semmi sem lett tárolva.
signin-no-refresh = A szolgáltató nem adott tartós bejelentkezési kulcsot. Semmi sem lett tárolva.
mailbox-signed-in = Bejelentkezve ({ $provider }). Az olvasás és a küldés működik; a postafiókban semmi sem változott. A Setaright soha nem látta a jelszavát.
problem-signin-timeout = A böngészős bejelentkezés nem fejeződött be 5 percen belül. Semmi sem lett tárolva.
problem-signin-mismatch = A böngészőből érkezett válasz nem ehhez a bejelentkezéshez tartozott. Semmi sem lett tárolva.
problem-signin-refused = A szolgáltató elutasította a bejelentkezést ({ $code }). Semmi sem lett tárolva.

ai-download = Modell letöltése: { $name } ({ $size } GB)
ai-download-licence = Gemma 4 a Google DeepMindtól, Apache License 2.0. Csak kattintásra töltődik le, közvetlenül a Hugging Face-ről, és használat előtt ellenőrzésre kerül. A Hugging Face csak ennek a számítógépnek a címét látja.
ai-download-progress = { $done } / { $total } GB letöltve
ai-download-cancel = Leállítás
ai-download-cancelled = Leállítva. A következő kattintás ott folytatja, ahol abbamaradt.
ai-download-done = A modell letöltve és ellenőrizve. A helyi MI készen áll.
ai-download-failed = A modellt nem sikerült letölteni.
ai-download-running = Egy modell letöltése már folyamatban van.
ai-model-delete = A modellfájl törlése ({ $size } GB)
ai-model-deleted = A modellfájl törölve.

letter-edit = Szöveg módosítása
letter-edit-save = Módosítások mentése
letter-edit-cancel = Mégse
letter-edit-note = Csak ezt az egy levelet módosítja; a beépített szöveg változatlan marad. Utána újra végig kell olvasnia a teljes levelet, mielőtt elküldhető.
letter-edit-subject = Tárgy
letter-edited = A levél módosítva. Kérjük, olvassa el újra az egészet.
problem-subject-empty = A levélnek tárgy kell.
problem-body-empty = A levélnek szöveg kell a tárgy alatt.
problem-placeholder = A levél még tartalmaz helyőrzőket, amelyek {"{{"} jellel kezdődnek. Írja ki az adatokat.
problem-too-long = A levél túl hosszú.

settings-letter-texts = Levélszövegek
own-texts-intro = Minden beépített levélszöveget lecserélhet a sajátjára. Ezt használja minden új, ilyen fajtájú levél; a már elkészített piszkozatok változatlanok maradnak. A helyőrzőket a Setaright tölti ki, amikor levelet készít.
own-text-tag = saját szöveg
built-in-text-tag = beépített
own-text-edit = Szerkesztés
own-text-placeholders = Helyőrzők, amelyeket ez a levél kitölthet:
own-text-save = Mentés saját szövegként
own-text-reset-button = A beépített szöveg használata újra
own-text-saved = A saját szöveg mentve. Az ilyen fajtájú új levelek ezt használják.
own-text-reset = A beépített szöveg újra használatban van.
own-text-note-name = Megjegyzés: a szöveg nem használja a {"{{name}}"} helyőrzőt, ezért nem mondja meg, ki Ön.
own-text-note-details = Megjegyzés: a szöveg nem használja a {"{{details}}"} helyőrzőt; a levélhez kiválasztott adatok (például egy régi e-mail-cím) nem kerülhetnek bele.
own-text-note-request-date = Megjegyzés: az emlékeztető nem használja a {"{{request_date}}"} helyőrzőt, ezért nem mondja meg, melyik kérelemre vonatkozik.
problem-unclosed = A szövegben van egy {"{{"} záró {"}}"} nélkül.
problem-unknown-placeholder = A(z) { $name } nem olyan helyőrző, amelyet ez a levél kitölthet.
check-mail-running = A postafiókok olvasása éppen folyamatban van. Próbálja újra egy pillanat múlva.

recovery-title = Az Ön helyreállítási kulcsa
recovery-intro = Az Ön adatai a Setarightban titkosítva vannak. A kulcsot ennek a számítógépnek a jelszótárolója őrzi; semmit sem kell begépelnie. Írja fel ezt a 24 szót papírra, és őrizze biztonságban: csak ezekkel nyithatók meg újra az adatai, ha a jelszótároló elvész, vagy másik számítógépre költözik.
recovery-warning = A jelszótároló és ezek a szavak nélkül az adatai többé nem olvashatók. Ezt senki sem tudja helyreállítani, mi sem. A leveleinek és a válaszoknak az eredetije a postafiókjában marad.
recovery-confirm-check = Felírtam a 24 szót.
recovery-continue = Folytatás
restore-title = Adatai feloldása
restore-intro = Az adatai titkosítva vannak, de a kulcsuk nincs a számítógép jelszótárolójában, például másik számítógépre költözés után. Adja meg a 24 szót, szóközzel elválasztva.
restore-button = Feloldás
restore-done = Feloldva. A kulcs újra a számítógép jelszótárolójában van.
problem-recovery-invalid = Ez nem 24 érvényes helyreállítási szó. Kérjük, ellenőrizze az egyes szavakat.
problem-recovery-wrong = Ezek a szavak nem nyitják meg ezeket az adatokat. Egy másik beállításhoz tartoznak?

reply-delete = A válasz törlése
reply-delete-confirm = Törli? A Setaright elfelejti ezt a választ és a címkéjét. Az eredeti a postafiókjában marad.
reply-delete-yes = Igen, törlés
reply-delete-no = Mégse
reply-deleted = A válasz törölve. Az eredeti még a postafiókjában van.
settings-stored-replies = Tárolt válaszok
replies-delete-all = Az összes tárolt válasz törlése
replies-delete-all-confirm = Mindet törli? A Setaright elfelejti az összes választ és címkéjüket; a kérelmei, levelei és határidői megmaradnak. Az eredetik a postafiókjaiban maradnak.
replies-deleted-all = { $count ->
        [0] Nem volt tárolt válasz.
        [one] Egy válasz törölve.
       *[other] { $count } válasz törölve.
    } Az eredetik még a postafiókjaiban vannak.
replies-keep-note = A Setaright magától semmit sem töröl. A válaszok addig tárolva maradnak, amíg Ön nem törli őket.
search-all-countries = A más országokbeli vállalatokat is mutassa

label-undeliverable = Nem kézbesítve
label-undeliverable-desc = Egy levelezőszerver jelzi, hogy a kérelmet nem lehetett kézbesíteni. Lehet, hogy a vállalat sosem kapta meg.
label-portal_requested = Űrlapra vagy portálra mutat
label-portal_requested-desc = A vállalat azt kéri, hogy a kérelmet webes űrlapon, portálon vagy más csatornán keresztül nyújtsák be.
rule-undeliverable_period_not_running = A kérelem nem lett kézbesítve: addig nem fut határidő, amíg Ön újra el nem küldi.
rule-portal_requested_does_not_move_the_date = Az űrlapra vagy portálra mutatás nem változtat a határidőn.
status-undeliverable = Nem kézbesítve
extra-title = További cégjegyzékek
extra-intro = Adatvédelmi kapcsolattartók listái más országokra, nyilvános forrásokból. A lista csak az Ön kattintására töltődik le, közvetlenül onnan, ahol közzétették, és ezen a számítógépen marad. A Setaright nem ellenőrizte a bejegyzéseit; ha a fő jegyzékben szerepel a cég, annak bejegyzése érvényes.
extra-cnil-name = Franciaország: adatvédelmi tisztviselővel rendelkező szervezetek (CNIL)
extra-cnil-about = Körülbelül 34 MB. Csak egy funkció címei maradnak meg, például a dpo@; a személyt megnevező lehetséges címek és a telefonszámok kimaradnak.
extra-mddr-name = Hollandia: My Data Done Right
extra-mddr-about = Körülbelül 2 MB, kis részletekben letöltve. Részben elavult.
extra-load = Letöltés
extra-reload = Letöltés újra
extra-remove = Eltávolítás
extra-loading = Letöltés … ez egy percig is eltarthat.
extra-have = Szervezetek: { $count }. Forrás: { $source }
extra-loaded = Kész. Átvett szervezetek: { $count }.
extra-removed = A listát eltávolítottuk erről a számítógépről.
notices-title = Nyílt forráskódú közlemények
notices-intro = A Setaright nyílt forráskódú szoftverekkel készült, és nyílt adatokat használ. Itt találja nevüket és licencüket.
notices-show = Megjelenítés
rule-three_months_dsg_ekd = Három hónap a kérelem beérkezésének napjától (DSG-EKD 16. § (3) bekezdés, egyházi adatvédelmi törvény).
rule-extension_not_applied_dsg_ekd = Az egyházi törvény szerinti hosszabbítás nincs kiszámítva: a dátum változatlan marad.
extra-maybe-newer = A data.gouv.fr minden hónapban frissíti ezt a listát; lehet, hogy van újabb változat. Töltse le újra.
about-title = A Setarightról
about-free = A Setaright ingyenes és nyílt forráskódú. Ha segít Önnek, támogathatja a fejlesztését.
about-support = A projekt támogatása

## Redesigned screens.
nav-home = Kezdőlap
ask-company = + Cég megkérdezése
ask-by-name = Cég keresése név szerint
ask-title = Cég megkérdezése
ask-intro = Keressen név szerint, vagy
back-home = ← Kezdőlap
choose-address = Cím kiválasztása
connect-title = Mely cégeknél vannak az adatai?
connect-intro = Kapcsolja össze azt a postafiókot, amelyet vásárláshoz és fiókokhoz használ. A Setaright megmutatja a cégeket, amelyek írnak Önnek. Ön dönti el, ki kap kérelmet.
connect-privacy = Csak minden üzenet feladója és dátuma kerül beolvasásra, a szöveg soha. Minden ezen a számítógépen marad. Outlook.comnál és Gmailnél a saját oldalukon jelentkezik be; a Setaright soha nem látja a jelszavát.
connect-skip = Kihagyás: név szerint választok cégeket
country-home-question = Hol lakik?
country-others = Más országok, ahol vásárol vagy fiókja van
find-in-mailbox = válasszon a postafiókjában lévő cégek közül
found-heading = Önnek író cégek: { $count }
found-scanning-note = Csak feladók és dátumok. Körülbelül egy percig tart.
found-show-all = Még { $count } mutatása
found-tick = Jelölje be, kiket kérdezne meg. Még semmi nem megy el.
found-wrote = utoljára { $date } · üzenetek: { $count }
goes-to = Címzett: { $address }
helper-title = Válaszsegéd
helper-use = Válaszsegéd használata
helper-settings-intro = A válaszsegéd ezen a számítógépen olvassa a cégek válaszait, és javasolja, mit jelentenek. Mindig Ön erősít meg. Egyetlen e-mail sem hagyja el a számítógépet.
helper-offer-title = Megérkezett az első válasza
helper-offer-text = A válaszsegéd elolvassa a cégek válaszait, és megmondja, mit jelentenek. Ezen a számítógépen fut, így egyetlen e-mail sem hagyja el. Egyszeri, kb. 3 GB-os letöltés.
helper-by-hand = Magam rendezem
helper-download = Válaszsegéd letöltése
helper-downloading = A válaszsegéd letöltése folyamatban …
home-empty-title = Még nincs kérelem
home-empty-intro = Keresse meg a cégeket, amelyek írnak Önnek, vagy kérdezzen meg egyet név szerint.
home-tab-all = Összes
home-tab-needs = Önre vár
home-tab-wait = Várakozik
home-tab-done = Kész
later = Később
letter-included = Mi kerül bele
looks-like = Ez úgy néz ki, mint
something-else = Nem, ez más
what-does-it-say = Mit mond ez a válasz?
mailbox-other = Más postafiók (Freemail, Citromail …)
no-email-has-post = Nincs ismert e-mail-cím. Írjon be egyet, vagy küldjön levelet postán.
no-reply-warning = Ez no-reply címnek tűnik. Lehet, hogy senki sem olvassa el, amit oda küld.
prepare-requests = Kérelmek előkészítése: { $count }
privacy-policy-tip = Tipp: a cég adatvédelmi tájékoztatója általában megadja a helyes címet.
request-kept = Piszkozatként megtartva. A kezdőlapon találja.
request-n-of = { $n }. kérelem / { $total }
request-skip = Kihagyás
search-label = A cég neve
sender-choice = { $address } · üzenetek: { $count }
senders-found = A postafiókjában találtuk. Válasszon egyet:
settings-more = Egyéb
setup-step-of = { $step }. lépés / { $steps }
typed-example = pl. adatvedelem@ceg.example
typed-label = Kérelem küldése erre az e-mail-címre
welcome-title = Szerezze vissza az adatait
welcome-intro = A Setaright megkérdezi a cégeket, mit tudnak Önről, vagy kéri a törlést, és követi a válaszaikat. Csak ezen a számítógépen fut.
who-title = Ki kérdez?
who-intro = A cégeknek szükségük van a nevére és címére, hogy megtalálják. Egyszer írja be; ezen a számítógépen marad.
who-name = Teljes név
who-street = Utca és házszám
who-postcode = Irányítószám
who-town = Település
who-needed = Töltse ki a nevet, az utcát és a települést.
who-continue = Kérelmek mutatása
who-optional = Nem kötelező: segítsen a cégeknek megtalálni
who-optional-note = Ezek minden új kérelembe bekerülnek, hogy a cég a régebbi adatokat is megtalálja. Bármelyik kérelemnél kiveheti a jelölést.
who-former = Korábbi cím
who-former-example = pl. Régi utca 5, 1011 Budapest
who-former-note = korábbi cím
who-other = Egy másik e-mail-cím, amelyet használt
who-other-example = pl. anna1987@freemail.hu
write-by-post = Inkább levél postán
write-to-address = Kérelem írása erre a címre
who-now = Neve és jelenlegi címe
who-save = Mentés és a kérelmek ellenőrzése
who-missing = Kérjük, töltse ki.
who-email-bad = Ez nem e-mail-cím.
who-remove = Eltávolítás
who-other-addresses = Korábbi címek
who-add-address = Korábbi cím hozzáadása
who-other-emails = Más használt e-mail-címek
who-add-email = E-mail-cím hozzáadása
home-find-button = Cégek keresése a postafiókomban
draft-delete = A kérelem törlése
draft-delete-confirm = Kattintson újra a törléshez
draft-delete-note = Sosem lett elküldve, így a cég semmit sem tud meg.
draft-deleted = Kérelem törölve.
draft-delete-sent = Az elküldött kérelem megmarad, és nem törölhető.
address-from-directory-short = A(z) { $source } jegyzékből
request-next-running = A cégnek { $date }-ig kell válaszolnia. Ha megjön a válasz, a Setaright itt mutatja.
request-next-reply = Megjött egy válasz. Olvassa el, és erősítse meg, mit mond.
request-next-overdue = A határidő teljes válasz nélkül lejárt. A szokásos következő lépés egy emlékeztető.
request-next-waiting = A cégnek a válasz előtt szüksége van valamire Öntől. Olvassa el az utolsó válaszát.
request-next-question = A cég kérdést tett fel Önnek. Fogalmazza meg a választ, írja be a megjelölt helyre, ellenőrizze, és küldje el. Amíg nem válaszol, a Setaright nem tudja megmondani, fut-e a cég határideje.
request-next-closed = Ez a kérelem lezárult. Nincs több teendő.
reply-to-request = A kérelem megnyitása
provider-guide-title = Mielőtt csatlakoztatja: { $provider }
provider-guide-empty = Írja be fent az e-mail-címét, és a Setaright megmutatja, mit kell először bekapcsolni a szolgáltatónál.
provider-steps-gmx =
    Jelentkezzen be számítógépen a(z) gmx.net oldalon. Kattintson a monogramját mutató körre, majd az „E-Mail-Einstellungen” pontra.
    Az „E-Mail empfangen” alatt nyissa meg a „POP3/IMAP” pontot, és kapcsolja be: „POP3- und IMAP-Zugriff erlauben”.
    Kétlépéses belépésnél: az „Account verwalten”, „Login & Sicherheit”, „App-Passwörter” alatt hozzon létre alkalmazásjelszót, és azt írja be lent a(z) GMX-jelszó helyett.
    A(z) GMX hosszú használaton kívüli idő után kikapcsolja ezt a hozzáférést. Ha a Setaright később nem tud csatlakozni, kapcsolja be újra.
provider-steps-webde =
    Jelentkezzen be számítógépen a(z) web.de oldalon. Kattintson a monogramját mutató körre, majd az „E-Mail-Einstellungen” pontra.
    Az „E-Mail empfangen” alatt nyissa meg a „POP3/IMAP” pontot, és kapcsolja be: „POP3- und IMAP-Zugriff erlauben”.
    Kétlépéses belépésnél: az „Account verwalten”, „Login & Sicherheit”, „App-Passwörter” alatt hozzon létre alkalmazásjelszót, és azt írja be lent a(z) WEB.DE-jelszó helyett.
    A(z) WEB.DE hosszú használaton kívüli idő után kikapcsolja ezt a hozzáférést. Ha a Setaright később nem tud csatlakozni, kapcsolja be újra.
provider-steps-gmail =
    A legegyszerűbb: használja a fenti Gmail gombot. Így itt nem kell jelszó.
    Jelszóhoz: kapcsolja be a kétlépcsős azonosítást a Google-fiókjában.
    Hozzon létre alkalmazásjelszót a myaccount.google.com/apppasswords oldalon, és írja be lent.
provider-steps-icloud =
    Jelentkezzen be az account.apple.com oldalon. A kétlépcsős hitelesítésnek bekapcsolva kell lennie.
    A „Sign-In and Security” alatt válassza az „App-Specific Passwords” pontot, és hozzon létre egyet.
    Ezt a jelszót írja be lent, ne az Apple-fiók jelszavát.
provider-steps-mailbox =
    A mailbox.org-ban kattintson a fogaskerékre, majd: „Alle Einstellungen”, „Sicherheit”, „E-Mail-App-Passwörter”.
    Hozzon létre jelszót IMAP-hoz és SMTP-hez, és írja be lent. Kétlépéses belépésnél kötelező, egyébként a szokásos jelszó is működik.
provider-steps-t-online =
    Jelentkezzen be a Telekom Kundencenter oldalára. Nyissa meg: „Profil verwalten”, „Login-Daten”, „Weitere Passwörter”.
    Ott állítsa be a „Passwort für E-Mail-Programme” jelszót. Nem lehet ugyanaz, mint a Telekom-belépési jelszava. Írja be lent.
    Külföldről a Telekom csak a saját Mail alkalmazásában vagy az E-Mail Centerben engedi a levelek küldését és fogadását, ezért a Setaright utazás közben esetleg nem tud csatlakozni.
provider-steps-posteo =
    A Posteo webmailjében nyissa meg a beállításokat, majd: „My account”, „Password and security”.
    Az „App passwords” alatt hozzon létre egyet, és erősítse meg a Posteo-jelszavával. Azonnal másolja ki: a Posteo csak egyszer mutatja meg.
    Írja be lent. Ha be van kapcsolva a „további e-mail-fiókvédelem” (additional email account protection), erre szükség van; egyébként a szokásos Posteo-jelszava is működik.
provider-steps-yahoo =
    Nyissa meg Yahoo-fiókja biztonsági oldalát: login.yahoo.com/account/security.
    Az „External connections” alatt válassza a „Create app password” pontot, adjon nevet, és hozza létre.
    Ezt a jelszót írja be lent.

suggest-button = Válaszjavaslatok
suggest-intro = A számítógépen futó válaszsegéd javaslatokat tehet a cég kérdésére adható válaszra. Ön választ egyet, és még módosíthatja. Semmi nem kerül elküldésre.
suggest-working = A válaszsegéd olvassa a kérdést. Ez eltarthat egy percig.
suggest-pick = A válasz használata
suggest-not-possible = Válaszjavaslat csak egy cég kérdésére adott, még el nem küldött válaszhoz kérhető.
suggest-no-helper = A válaszsegéd nincs bekapcsolva. Kapcsolja be a beállításokban, hogy javasolt válaszokat kapjon, vagy írja meg a választ maga.
suggest-failed = A válaszsegéd ezúttal nem tudott választ javasolni. Kérjük, írja meg maga.
