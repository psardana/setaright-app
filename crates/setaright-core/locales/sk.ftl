# Machine-translated from en.ftl on 12 November 2026; not yet reviewed by a native speaker.

app-name = Setaright

label-auto_reply = Automatická odpoveď
label-auto_reply-desc = Oznámenie o neprítomnosti alebo automatické potvrdenie prijatia.
label-acknowledged = Prijatie potvrdené
label-acknowledged-desc = Firma žiadosť prijala, nič viac.
label-id_requested = Žiadosť o overenie totožnosti
label-id_requested-desc = Firma chce doklad o tom, kto ste.
label-clarification_requested = Doplňujúca otázka
label-clarification_requested-desc = Firma od vás potrebuje spresnenie.
label-extension_claimed = Požadovaná dlhšia lehota
label-extension_claimed-desc = Firma predlžuje lehotu.
label-answered = Zodpovedané
label-answered-desc = Firma poskytla informácie.
label-refused = Odmietnuté
label-refused-desc = Firma žiadosť odmieta.
label-deleted = Vymazané
label-deleted-desc = Firma potvrdzuje vymazanie.
label-unclear = Nejasné
label-unclear-desc = Nehodí sa žiadna z uvedených možností.

kind-access = Žiadosť o prístup
kind-erasure = Žiadosť o vymazanie
kind-reminder = Upomienka
kind-id_reply = Odpoveď na žiadosť o overenie totožnosti
kind-clarification_reply = Odpoveď na otázku firmy

due-on = Termín { $date }
overdue-days = { $days ->
    [one] po termíne o { $days } deň
    [few] po termíne o { $days } dni
    [many] po termíne o { $days } dňa
   *[other] po termíne o { $days } dní
}
days-left = { $days ->
    [one] zostáva { $days } deň
    [few] zostávajú { $days } dni
    [many] zostáva { $days } dňa
   *[other] zostáva { $days } dní
}
waiting-for-proof = Čaká sa na váš doklad totožnosti
closed = Uzavreté
overdue-note = „Po termíne“ hovorí len to, čo ukazuje kalendár, nie že firma porušila zákon.

decided-rules = Pravidlá
decided-model = Lokálna AI
decided-person = Vy
decided-nobody = Nikto
confirmed-by-you = potvrdené vami
not-confirmed = nepotvrdené

setting-local-ai-on = Pevné pravidlá a lokálna AI
setting-local-ai-off = Len pevné pravidlá, bez AI
setting-mail-check-on-request = Len keď kliknem na „Skontrolovať poštu“
setting-mail-check-every-6-hours = Pri otvorení a každých 6 hodín

send-button = Odoslať firme { $company }
read-all-checkbox = Prečítal som celú žiadosť.
nothing-sent = Nič nebolo odoslané.

month-1 = januára
month-2 = februára
month-3 = marca
month-4 = apríla
month-5 = mája
month-6 = júna
month-7 = júla
month-8 = augusta
month-9 = septembra
month-10 = októbra
month-11 = novembra
month-12 = decembra
month-name-1 = január
month-name-2 = február
month-name-3 = marec
month-name-4 = apríl
month-name-5 = máj
month-name-6 = jún
month-name-7 = júl
month-name-8 = august
month-name-9 = september
month-name-10 = október
month-name-11 = november
month-name-12 = december
month-short-1 = jan
month-short-2 = feb
month-short-3 = mar
month-short-4 = apr
month-short-5 = máj
month-short-6 = jún
month-short-7 = júl
month-short-8 = aug
month-short-9 = sep
month-short-10 = okt
month-short-11 = nov
month-short-12 = dec
weekday-1 = pondelok
weekday-2 = utorok
weekday-3 = streda
weekday-4 = štvrtok
weekday-5 = piatok
weekday-6 = sobota
weekday-7 = nedeľa
date-short = { $day }. { $month }
date-medium = { $day }. { $month } { $year }
date-long = { $weekday }, { $day }. { $month } { $year }

nav-overview = Prehľad
nav-new = Nová žiadosť
nav-companies = Firmy
nav-details = Vaše údaje
nav-settings = Nastavenia
check-mail = Skontrolovať poštu
checked-at = Pošta naposledy skontrolovaná o { $time }
checked-never = Pošta ešte nebola skontrolovaná
check-mail-done = { $count ->
    [0] Žiadne nové odpovede.
    [one] 1 nová odpoveď.
    [few] { $count } nové odpovede.
    [many] { $count } novej odpovede.
   *[other] { $count } nových odpovedí.
}

overview-title = { $count ->
    [0] Dnes nič nevyžaduje vašu pozornosť
    [one] Dnes jedna vec vyžaduje vašu pozornosť
    [few] Dnes { $count } veci vyžadujú vašu pozornosť
    [many] Dnes { $count } veci vyžaduje vašu pozornosť
   *[other] Dnes { $count } vecí vyžaduje vašu pozornosť
}
todo-reply = Firma { $company } odpovedala.
todo-reply-suggest = Firma { $company } odpovedala. Lokálna AI navrhuje „{ $label }“.
todo-reply-when = Odpoveď z { $date }
todo-reply-action = Prečítať odpoveď
todo-overdue = Lehota u firmy { $company } uplynula { $date }.
todo-overdue-when = Posledná odpoveď: { $label }, { $date }
todo-overdue-when-none = Zatiaľ žiadna odpoveď
todo-overdue-action = Pripraviť upomienku
todo-answer-action = Napíšte svoju odpoveď
todo-draft = Váš list firme { $company } nebol odoslaný.
todo-draft-when = Koncept z { $date }
todo-draft-action = Skontrolovať a odoslať
home-action-view = Zobraziť
your-requests = Vaše žiadosti
count-open-done = Otvorené { $open }   Hotové { $done }
column-company = Firma
column-status = Stav
today-marker = dnes
sub-sent = { $kind }, odoslané { $date }
sub-draft = { $kind }, koncept z { $date }
lane-not-sent = ešte neodoslané
deadline-on = Termín { $date }
status-reply-waits = Odpoveď čaká na vás
status-not-sent = Neodoslané
status-answered-on = dňa { $date }, { $who }
legend-running = Lehota beží
waiting-for-answer = Čaká na vašu odpoveď
legend-overdue = Lehota uplynula
legend-reply-confirmed = Odpoveď, potvrdená vami
legend-reply-waiting = Odpoveď, čaká na vás
no-requests = Zatiaľ žiadne žiadosti. Pripravte prvú v časti „Nová žiadosť“.

reply-title = Odpoveď od firmy { $company }
reply-meta-from = Od
reply-meta-on = Dňa
reply-meta-subject = Predmet
label-heading = Štítok
ai-suggests = Lokálna AI navrhuje
suggestion-basis = Vychádza z označenej vety. Nič neznamená, kým nesúhlasíte.
accept-suggestion = Áno, { $label }
classify-otherwise = Vybrať iný štítok
confirm-label = Potvrdiť: { $label }
set-label = Nastaviť tento štítok
marked-note = Štítok sa opiera o označenú vetu.
quote-outside = Citát nie je vo vyššie uvedenom texte; pochádza z predmetu alebo hlavičky: { $quote }
quote-removed-note = Váš vlastný list citovaný pod odpoveďou je skrytý.
hidden-text-note = Tento e-mail skrýva text, ktorý by poštový program nezobrazil. Nebol prečítaný. Znie takto:
no-suggestion-note = Pevné pravidlá nenašli žiadnu jasnú vetu. Prečítajte si odpoveď a vyberte štítok.
labels-fixed-note = Len potvrdené štítky posúvajú lehotu alebo uzatvárajú žiadosť. Štítky sú pevný zoznam; Setaright neradí, čo robiť ďalej.
label-saved = Štítok uložený.
back-to-overview = Prehľad

letter-not-sent = Ešte neodoslané
letter-sent-on = Odoslané { $date }
field-to = Komu
field-from = Od
field-subject = Predmet
field-address-from = Adresa odosielateľa
field-text = Text listu
letter-whole = Text vyššie je celá správa. Do textu listu sa doplnilo len vaše meno, vaša adresa, firma, dátumy a údaje, ktoré ste zaškrtli; Setaright nepíše ani nemení vety.
letter-details-title = Tieto údaje pôjdu do listu
letter-details-always = Vaše meno a súčasná adresa sú v ňom vždy.
letter-details-minimal = Len toľko, koľko firma potrebuje, aby vás našla. Čo nezaškrtnete, to sa firma nedozvie.
letter-details-none = Nie sú uložené žiadne ďalšie údaje. V časti „Vaše údaje“ môžete pridať staré e-mailové adresy a predchádzajúce adresy.
letter-details-sender = adresa, z ktorej sa tento list odosiela
letter-details-updated = List sa zmenil. Prečítajte si ho prosím znova celý.
goes-via = Odíde z vašej schránky { $account } ({ $host }).
goes-by-post = Táto firma nemá v adresári e-mailovú adresu, preto list pôjde poštou. Setaright ho uloží ako PDF: vytlačte ho, podpíšte a odošlite.
pdf-button = Uložiť ako PDF na tlač
pdf-saved = Uložené ako { $file }. Vytlačte, podpíšte a odošlite, potom zapíšte deň odoslania.
posted-title = Odoslané?
posted-intro = Mesačná lehota plynie odo dňa, keď list odošlete.
posted-label = Odoslané dňa
posted-button = Zapísať ako odoslané
posted-done = Zapísané: odoslané { $date }. Lehota plynie od tohto dňa.
posted-date-bad = Zadajte deň, keď ste list odoslali: nie v budúcnosti a nie pred dátumom listu.
by-post-short = poštou (list na tlač)
by-post-note = V adresári nie je e-mailová adresa: list pôjde poštou. Setaright z neho urobí PDF na tlač.
keep-draft = Ponechať ako koncept
must-tick = Najprv zaškrtnite políčko: nič sa neodošle, kým ste neprečítali celý list.
letter-changed = Neodoslané: list sa zmenil po otvorení tejto obrazovky. Prečítajte si ho znova.
letter-sent = Odoslané. Správa je uložená pri svojej žiadosti.

country-at = Rakúsko
country-be = Belgicko
country-bg = Bulharsko
country-cy = Cyprus
country-cz = Česko
country-de = Nemecko
country-dk = Dánsko
country-ee = Estónsko
country-es = Španielsko
country-fi = Fínsko
country-fr = Francúzsko
country-gr = Grécko
country-hr = Chorvátsko
country-hu = Maďarsko
country-ie = Írsko
country-it = Taliansko
country-lt = Litva
country-lu = Luxembursko
country-lv = Lotyšsko
country-mt = Malta
country-nl = Holandsko
country-pl = Poľsko
country-pt = Portugalsko
country-ro = Rumunsko
country-se = Švédsko
country-si = Slovinsko
country-sk = Slovensko
country-is = Island
country-li = Lichtenštajnsko
country-no = Nórsko
country-ch = Švajčiarsko
country-gb = Spojené kráľovstvo

setup-welcome = Vitajte v Setaright
setup-intro = Pomocou neho sa pýtate firiem, aké údaje o vás majú, a necháte ich vymazať. Všetko zostáva v tomto počítači.
setup-step-countries = Krajiny
setup-step-mailboxes = Schránky
setup-step-details = Vaše údaje
setup-step-ai = Lokálna AI
setup-step-found = Nájsť firmy (voliteľné)
language-menu = Jazyk
language-machine-short = strojový preklad
language-machine-note = Tento jazyk preložil stroj a ešte ho nekontroloval rodený hovoriaci.
countries-title = Kde máte účty alebo zmluvy?
countries-intro = Najprv krajinu, v ktorej bývate, potom každú krajinu, kde nakupujete, máte účet alebo ste predtým bývali.
country-add = Pridať krajinu …
country-home = domov
directory-title = Adresár firiem
directory-none = Zatiaľ nestiahnutý. Datenanfragen.de zverejňuje adresy asi 3 000 firiem pre žiadosti o ochranu údajov, na voľné použitie (CC0), asi 2 MB. Neskoršie vyhľadávanie neprezradí žiadnemu serveru nič.
directory-have-undated = { $count } firiem pre vaše krajiny (spolu { $total }).
directory-download = Stiahnuť adresár
directory-have = { $count } firiem pre vaše krajiny (spolu { $total }), stav k { $date }.
directory-local-note = Adresár zostáva v tomto počítači. Vyhľadávanie neprezradí žiadnemu serveru, ktoré firmy si prezeráte.
mailboxes-title = Vaše schránky
mailboxes-intro = Pridajte každú schránku, ktorú ste firmám dali, aj staré. Odpovede prichádzajú tam, odkiaľ ste písali.
mailboxes-reads-only = Setaright číta len odpovede na vaše žiadosti a nič nemení: nič sa nemaže, nepresúva ani neoznačuje ako prečítané.
mailbox-add = Pridať schránku
mailbox-email = E-mailová adresa
mailbox-password = Heslo alebo heslo aplikácie
mailbox-password-note = Uložené v úložisku hesiel tohto počítača, nikdy v súbore.
mailbox-connect = Pripojiť a skontrolovať
mailbox-hand-only = Bez pripojenia: listy odosielam zo svojho poštového programu
mailbox-checked = Pripojené. Čítanie aj odosielanie funguje; v schránke sa nič nezmenilo.
mailbox-remove = Odstrániť
mailbox-none = Zatiaľ žiadna schránka.
mailbox-not-email = „{ $email }“ nie je e-mailová adresa.
mailbox-email-first = Najprv vyššie zadajte e-mailovú adresu schránky a potom kliknite znova.
mailbox-exists = { $email } už existuje.
mailbox-needs-name = Najprv zadajte svoje meno v časti „Vaše údaje“; je odosielateľom každého listu.
how-password = heslo
how-browser = prihlásenie v prehliadači
how-hand-only = bez pripojenia: listy sa odovzdávajú vášmu poštovému programu
details-title = Podľa čoho vás môžu firmy poznať?
details-intro = Firmy v týchto údajoch hľadajú svoje dáta. Stará zabudnutá e-mailová adresa môže byť kľúčom k celému zákazníckemu účtu. Uložené len tu; list obsahuje len to, čo vyberiete.
kind-name = Mená
kind-email = E-mailové adresy
kind-address = Poštové adresy
kind-phone = Telefónne čísla
kind-birthdate = Dátum narodenia
detail-add = Pridať
detail-note = Poznámka (voliteľná)
detail-remove = Odstrániť
ai-title = Ako sa majú odpovede označovať?
ai-on-desc = Pevné pravidlá rozpoznajú jasné vety. Pri ostatných jazykový model v tomto počítači prečíta odpoveď a navrhne štítok spolu s vetou, o ktorú sa opiera. Model (3 až 5 GB) zostáva v tomto počítači a beží len počas čítania odpovede; nič neopúšťa počítač.
ai-off-desc = Jasné vety sa rozpoznajú; všetko ostatné príde k vám, aby ste si to prečítali a označili. Nič na stiahnutie.
setup-back = Späť
setup-next = Ďalej
setup-finish = Dokončiť nastavenie
setup-later = Všetko môžete neskôr zmeniť v Nastaveniach.

new-title = Nová žiadosť
new-intro = Komu chcete písať?
search-company = Hľadať firmu alebo značku
search-none = Firma sa nenašla. Skúste iný názov alebo zobrazte aj firmy z iných krajín.
search-hint = Hľadá sa len v adresári v tomto počítači, pre vaše krajiny.
want-title = Čo chcete?
want-access = Povedzte mi, čo máte
want-access-desc = Aké údaje o mne máte, odkiaľ a načo? (čl. 15 GDPR)
want-erasure = Vymažte moje údaje
want-erasure-desc = Vymažte moje údaje. (čl. 17 GDPR)
draft-button = Napísať žiadosť
no-email-in-record = Táto firma nemá v adresári ani e-mailovú, ani poštovú adresu; Setaright jej nemôže napísať.
need-mailbox = Najprv pridajte schránku (Nastavenia), aby list mal odosielateľa.
send-from = Odoslať z
send-from-note = List odíde z tejto schránky a odpoveď sa vráti tam. Najlepšia je schránka s adresou, pod ktorou vás firma pozná.

history-title = História
history-sent = Odoslané: { $kind }
history-reply = Odpoveď: { $label }
history-due = Termín
history-today = Dnes
how-computed = Ako sa to vypočítalo

companies-title = Firmy
companies-count = { $count } firiem v adresári v tomto počítači.
update-check = Hľadať novú verziu
update-current = Máte aktuálnu verziu. Nič sa nestiahlo.
update-new = Nová verzia z { $date }: { $added } nových, { $changed } zmenených, { $removed } odstránených.
update-apply = Prevziať novú verziu
update-applied = Adresár aktualizovaný. Vaše vlastné opravy zostali zachované.

found-title = Nájsť firmy vo vašich schránkach
found-intro = Setaright môže vyhľadať, ktoré firmy z adresára vám písali. Číta sa len odosielateľ a dátum každej správy v doručenej pošte: žiadny predmet, žiadny text, žiadne prílohy. Nič sa nemení a výsledok zostáva v tomto počítači, kým ho nevymažete.
found-scan = Prečítať odosielateľov a dátumy
found-scan-again = Prečítať znova
found-scanning = Čítajú sa odosielatelia …
found-summary = Dňa { $date } sa prečítal odosielateľ a dátum { $messages ->
        [one] jednej správy
        [few] { $messages } správ
        [many] { $messages } správy
       *[other] { $messages } správ
    } v { $mailboxes ->
        [one] jednej schránke
        [few] { $mailboxes } schránkach
        [many] { $mailboxes } schránky
       *[other] { $mailboxes } schránkach
    }. { $companies ->
        [0] Medzi nimi nie je žiadna firma z adresára.
        [one] Medzi nimi je jedna firma z adresára.
        [few] Medzi nimi sú { $companies } firmy z adresára.
        [many] Medzi nimi je { $companies } firmy z adresára.
       *[other] Medzi nimi je { $companies } firiem z adresára.
    }
found-col-company = Firma
found-col-wrote-to = Písala na
found-col-last = Posledný e-mail
found-already = Žiadosť existuje
found-no-email = Žiadna uložená e-mailová adresa
found-more = … zobraziť ďalšie
found-not-preticked = Vopred nie je nič zaškrtnuté: rozhodujete vy, ktorá firma dostane žiadosť.
found-nothing-sent-title = Nič sa tu neodosiela.
found-nothing-sent = Zatiaľ sa nič neodosiela. Každú žiadosť pred odoslaním skontrolujete.
found-draft-button = Vytvoriť koncepty
found-none-ticked = Zaškrtnite prosím aspoň jednu firmu.
found-not-in-result = „{ $slug }“ nie je vo výsledku.
found-drafted = { $count ->
        [0] Nevytvorený žiadny koncept.
        [one] Vytvorený jeden koncept.
        [few] Vytvorené { $count } koncepty.
        [many] Vytvorených { $count } konceptu.
       *[other] Vytvorených { $count } konceptov.
    } Nič nebolo odoslané; koncepty sú v prehľade.
found-skipped-no-email = V adresári chýba e-mailová aj poštová adresa, preto žiadny koncept: { $names }
found-skipped-already = Už ste sa pýtali, preto žiadny koncept: { $names }
found-clear = Vymazať výsledok
found-cleared = Výsledok vymazaný.
found-empty = Nenašla sa žiadna firma z adresára.
found-need-mailbox = Vyžaduje to schránku s pripojením. Setaright bez neho schránky čítať nemôže.
found-need-directory = Najprv načítajte adresár firiem (krok „Krajiny“ alebo v časti „Firmy“).

settings-title = Nastavenia
settings-language = Jazyk
settings-countries = Krajiny
settings-ai = Označovanie odpovedí
settings-mail-check = Nová pošta
settings-updates = Aktualizácie
update-this-version = Toto je Setaright { $version }.
update-check-now = Skontrolovať teraz
setting-update-check-on-request = Len keď kliknem na „Skontrolovať teraz“
setting-update-check-weekly = Raz týždenne pri otvorení aplikácie
update-privacy = Setaright sa na GitHub pýta len na číslo najnovšej verzie. Nič o vás ani o vašich žiadostiach sa neposiela a nič sa samo nesťahuje ani neinštaluje.
update-newest = Máte najnovšiu verziu ({ $version }).
update-available = Vyšla verzia { $version } (máte { $current }). Stiahnite si ju zo GitHub a nainštalujte namiesto tejto; vaše žiadosti a nastavenia zostanú v tomto počítači.
update-open-page = Otvoriť stránku na stiahnutie
update-failed = GitHub nie je dostupný. Skontrolujte pripojenie na internet a skúste to znova.
settings-saved = Uložené.

rule-one_month_from_receipt = Jeden mesiac odo dňa, keď žiadosť došla (čl. 12 ods. 3 GDPR).
rule-moved_to_next_working_day = Posledný deň pripadol na víkend alebo sviatok, preto sa posúva na ďalší pracovný deň.
rule-unconfirmed_replies_ignored = Odpovede, ktoré ste nepotvrdili, sa nerátajú.
rule-acknowledgement_does_not_move_the_date = Potvrdenie prijatia dátum neposúva.
rule-closed_by_reply = Odpoveď, ktorú ste potvrdili, žiadosť uzatvára.
rule-overdue = Posledný deň uplynul bez odpovede, ktorá by žiadosť uzavrela.
rule-extension_notice_within_first_month_three_months_total = Firma požadovala dlhšiu lehotu počas prvého mesiaca: spolu tri mesiace.
rule-extension_notice_after_first_month_not_applied = Firma požadovala dlhšiu lehotu až po skončení prvého mesiaca; to sa neuplatní.
rule-extension_reasons_not_checked = Či sú dôvody na dlhšiu lehotu opodstatnené, sa nekontroluje.
rule-id_requested_period_not_running = Firma požiadala o doklad totožnosti; žiadny dátum sa nerátá, kým ho nedodáte.
rule-id_requested_new_month_from_proof = Celý nový mesiac sa počíta odo dňa, keď ste dodali doklad totožnosti.
rule-id_request_effect_on_period_is_unsettled = Ako žiadosť o doklad totožnosti ovplyvňuje lehotu, nie je právne ustálené; Setaright vychádza z opatrnejšieho výkladu.
rule-clarification_waiting_for_your_answer = Firma čaká na vašu odpoveď. Zobrazený termín predpokladá, že čas beží ďalej; či ho spätná otázka pozastavuje, nie je ustálené.
rule-clarification_date_shown_both_ways = Nie je právne ustálené, či spätná otázka pozastavila plynutie lehoty, preto sa zobrazujú oba dátumy: prvý, ak lehota bežala ďalej, druhý, ak bola pozastavená do vašej odpovede. Žiadosť sa považuje za po lehote až po neskoršom z nich.
history-due-paused = Termín, ak bol čas pozastavený
rule-clarification_requested_effect_on_period_not_modelled = Doplňujúca otázka môže lehotu ovplyvniť; Setaright to nezapočítava.

note-webform = Záznam uvádza, že firma prijíma žiadosti cez svoj webový formulár.
note-webform-at = Záznam uvádza, že firma prijíma žiadosti cez svoj webový formulár: { $url }
note-other-medium = Záznam uvádza, že firma chce žiadosti formou: { $medium }, nie e-mailom.
medium-letter = list
medium-fax = fax
note-id-document = Záznam uvádza, že táto firma pri každej žiadosti vyžaduje doklad totožnosti.
note-wants = Záznam uvádza, čo firma potrebuje na vašu identifikáciu: { $list }.
note-optional = { $item } (voliteľné)
note-special-text = Záznam uvádza osobitný text žiadosti projektu Datenanfragen.de ({ $names }). Setaright tento text nemá; list je všeobecný a odkazuje na GDPR.
note-comment = Komentár v zázname: { $comment }
note-scraped = Kvalita záznamu: zozbierané strojovo, nekontrolované človekom.
note-imported = Kvalita záznamu: prevzaté z iného súboru dát.
note-from-list = Zo zoznamu: { $source }. Setaright to nekontroloval.

address-from-directory = adresár firiem, záznam „{ $slug }“
address-from-directory-source = adresár firiem, záznam „{ $slug }“ ({ $source })
address-from-typed = zadané vami
address-from-request = adresa, na ktorú bola žiadosť odoslaná
address-from-reply = odosielateľ odpovede č. { $number }

text-built-in = Vstavaný text, { $kind }, { $language }
text-own = Váš vlastný text, { $kind }, { $language }
text-edited = { $name }, zmenené vami
letter-language-de = nemecky
letter-language-en = anglicky
letter-language-cs = česky
letter-language-el = grécky
letter-language-es = španielsky
letter-language-fr = francúzsky
letter-language-hr = chorvátsky
letter-language-it = taliansky
letter-language-nl = holandsky
letter-language-pt = portugalsky
letter-language-ro = rumunsky
letter-language-sv = švédsky

mail-problem-unreachable = Server sa nepodarilo zastihnúť. Je správny názov servera a port a je počítač online?
mail-problem-tls = Šifrované spojenie sa nepodarilo nadviazať.
mail-problem-login = Poskytovateľ odmietol prihlásenie: nesprávne heslo, vypnuté IMAP alebo je potrebné heslo aplikácie.
mail-problem-sending = Čítanie funguje, ale server na odosielanie odmietol prihlásenie.
mail-problem-no-password = V úložisku hesiel nie je pre túto schránku žiadne heslo. Odstráňte schránku a pridajte ju znova.
mail-problem-no-store = V tomto počítači nie je dostupné úložisko hesiel (v systéme Linux napríklad GNOME Keyring alebo KWallet). Bez neho Setaright nemôže heslo ani prihlasovací kľúč uložiť ani prečítať.
mail-problem-other = Kontrola schránky zlyhala.
mail-problem-detail = Technický detail: { $detail }
provider-unknown = Setaright nepozná názvy serverov tohto poskytovateľa. Zadajte ich v časti „IMAP / SMTP“.

provider-hint-gmx = Najprv v nastaveniach GMX zapnite prístup POP3/IMAP. GMX ho po dlhom nepoužívaní opäť vypne.
provider-hint-webde = Najprv v nastaveniach WEB.DE zapnite prístup POP3/IMAP. WEB.DE ho po dlhom nepoužívaní opäť vypne.
provider-hint-gmail = IMAP je vždy zapnuté. Prihlásenie heslom vyžaduje dvojstupňové overenie a heslo aplikácie; Google heslá aplikácií neodporúča.
provider-hint-icloud = Vytvorte pre svoj účet Apple heslo pre konkrétnu aplikáciu a použite ho tu.
provider-hint-t-online = Poštové programy potrebujú samostatné „Passwort für E-Mail-Programme“, ktoré sa nastavuje v zákazníckom centre Telekom.
provider-hint-mailbox = Používateľské meno je hlavná adresa. Pri dvojfaktorovom prihlásení je potrebné heslo aplikácie.
provider-hint-posteo = Používateľské meno je celá adresa Posteo. Vytvorte heslo aplikácie a použite ho pre oba servery.
provider-hint-microsoft = Microsoft už od poštových programov heslá neprijíma (od 16. septembra 2024). Použite „Prihlásiť sa v prehliadači“: prihlásite sa na stránke samotného Microsoftu. Najprv v Outlook.com zapnite Nastavenia, Pošta, Preposielanie a IMAP, „Povoliť zariadeniam a aplikáciám používať IMAP“.
provider-hint-yahoo = Vytvorte heslo aplikácie v nastaveniach zabezpečenia účtu Yahoo alebo AOL a použite ho tu.
provider-hint-orange = Údajne: zapnite prístup POP/IMAP v nastaveniach zabezpečenia účtu (môže byť potrebná domáca sieť Livebox) a vytvorte heslo pre poštové programy tretích strán.
provider-hint-libero = Pri dvojstupňovom prihlásení Libero potrebuje heslo pre konkrétnu aplikáciu („Password Sicura specifica per app“). Údajne môže byť IMAP pri bezplatných účtoch obmedzené.
provider-hint-wp = Údajne: zapnite IMAP v Opcje > IMAP/POP; pri dvojstupňovom prihlásení použite heslo pre poštové programy.
provider-hint-onet = Údajne: zapnite IMAP v Ustawienia > Konto; pri dvojstupňovom prihlásení použite heslo aplikácie.
provider-hint-interia = Údajne: nastavte „korzystam z programu pocztowego“ na TAK. Dvojstupňové prihlásenie údajne poštové programy úplne blokuje.
provider-hint-seznam = Pri dvojstupňovom prihlásení Seznam potrebuje samostatné prístupové heslo pre poštové programy. Prihlásenie v prehliadači u Seznamu existuje, ale v Setaright zatiaľ nie je.
provider-hint-tuta = Tuta žiadny poštový program do schránky nepustí. Zvoľte „Bez pripojenia“: Setaright každý list pripraví a vy ho odošlete z Tuty.
provider-hint-proton = Proton púšťa poštové programy len cez Proton Bridge v platených tarifách. Bez neho zvoľte „Bez pripojenia“.

problem-other = To sa nepodarilo.
problem-detail-not-yours = Tento údaj nie je jedným z vašich, alebo je v každom liste tak či tak.
problem-already-sent = Tento list už bol odoslaný a nemožno ho zmeniť.
problem-saved-for-mail-program = Tento list bol uložený pre váš poštový program a už ho nemožno zmeniť. Vytvorte nový koncept.
problem-details-requests-only = Údaje možno vyberať len pri žiadostiach o prístup a o vymazanie.
problem-draft-edited = Tento list už nezodpovedá svojmu textu: bol upravený, alebo sa odvtedy zmenil text či vaše údaje. Vytvorte nový koncept, aby ste mohli vybrať údaje.
problem-answer-gap = V liste je stále označené prázdne miesto. Najprv tam napíšte svoju odpoveď; potom sa dá odoslať.
problem-no-details-place = Váš vlastný text listu nemá miesto pre ďalšie údaje. Vložte { "{{details}}" } na samostatný riadok tam, kam patria.
problem-letter-needs-name = List potrebuje vaše meno. Pridajte ho v časti „Vaše údaje“.
problem-letter-needs-address = List potrebuje vašu poštovú adresu. Pridajte ju v časti „Vaše údaje“.
problem-letter-needs-company = List potrebuje názov firmy.
problem-empty = Najprv prosím niečo napíšte.
problem-detail-kind = Setaright tento druh údaja nepozná.
problem-not-email = „{ $value }“ nie je e-mailová adresa.
problem-detail-exists = „{ $value }“ už existuje.
problem-directory-empty = Adresár firiem je prázdny. Načítajte ho v časti „Firmy“.
problem-record-no-email = Adresár nemá pre { $company } ani e-mailovú, ani poštovú adresu; Setaright jej nemôže napísať. Nič sa nepripravilo.
problem-publisher-http = Datenanfragen.de odpovedalo chybou HTTP { $code }. Nič sa nezmenilo.
problem-directory-shrank = Nová verzia má len { $new } firiem oproti terajším { $now }. To vyzerá chybne, preto sa nič nezmenilo.
problem-directory-unreadable = Zverejnený adresár sa nepodarilo prečítať. Nič sa nezmenilo.
problem-not-overdue = Táto žiadosť ešte nie je po termíne. Upomienka sa ponúka, až keď lehota uplynie.
problem-no-connection = Schránka { $account } nemá pripojenie; Setaright z nej nemôže odosielať. Odošlite list zo svojho poštového programu.
directory-problem = Adresár sa nepodarilo načítať. Je počítač online?

ai-read = { $count ->
        [one] Lokálna AI prečítala jednu odpoveď, ktorú pevné pravidlá nechali otvorenú.
        [few] Lokálna AI prečítala { $count } odpovede, ktoré pevné pravidlá nechali otvorené.
        [many] Lokálna AI prečítala { $count } odpovede, ktoré pevné pravidlá nechali otvorené.
       *[other] Lokálna AI prečítala { $count } odpovedí, ktoré pevné pravidlá nechali otvorené.
    } Jej návrhy sa počítajú, až keď ich prijmete.
ai-no-model = Lokálna AI je zapnutá, ale nie je nastavený žiadny model (Nastavenia). Čo pevné pravidlá nechali otvorené, čaká na vás bez návrhu.
ai-not-started = Lokálnu AI sa nepodarilo spustiť. Čo pevné pravidlá nechali otvorené, čaká na vás bez návrhu.
ai-model-ready = Model: { $file } ({ $size } GB), v tomto počítači. Spúšťa sa len vtedy, keď ho odpoveď potrebuje, a potom sa zastaví.
ai-model-missing = Zatiaľ nie je nastavený žiadny model. Stiahnite ho jedným kliknutím, alebo zadajte cestu k súboru modelu (.gguf).
ai-no-runner = Program llama.cpp („llama-server“) sa v tomto počítači nenašiel.
ai-engine-packed = Program AI: llama.cpp { $version }, súčasť aplikácie.
ai-engine-other = Program AI: llama.cpp { $version }, z { $path }.
ai-model-no-file = Na ceste { $path } nie je žiadny súbor.
ai-model-path = Súbor modelu (.gguf)
ai-model-save = Uložiť

letter-record-notes = Čo hovorí adresár firiem
letter-record-notes-hint = Len pre vašu informáciu: Setaright kvôli tomu v liste nič nemení.

mailbox-checked-ispdb = Pripojené. Čítanie aj odosielanie funguje; v schránke sa nič nezmenilo. Nastavenia servera pochádzajú z databázy Thunderbirdu ({ $provider }); práve vykonané prihlásenie ich potvrdilo.
mailbox-ispdb-unchecked = Nastavenia servera pochádzajú z databázy Thunderbirdu ({ $provider }) a Setaright ich nekontroloval. Iné môžete zadať v časti „IMAP / SMTP“.

signin-button = Prihlásiť sa v prehliadači
signin-microsoft = Prihlásiť cez Outlook.com / Hotmail
signin-google = Prihlásiť cez Gmail
signin-no-address = Poskytovateľ neuviedol, akou adresou ste sa prihlásili. Nič sa neuložilo. Zadajte adresu vyššie a prihláste sa znova.
signin-other-address = Prihlásili ste sa ako { $signed }, ale vyššie je zadané { $typed }. Nič sa neuložilo. Vyprázdnite pole alebo zadajte adresu, ktorou ste sa prihlásili.
signin-waiting = Čaká sa na prihlásenie v prehliadači …
signin-note = Pre Outlook.com, Hotmail, Live a Gmail: prihlasujete sa na stránke samotného poskytovateľa. Setaright nikdy nevidí vaše heslo; úložisko hesiel uchováva len prihlasovací kľúč, ktorý môžete u poskytovateľa kedykoľvek odvolať.
signin-not-offered = Setaright nemá pre { $email } prihlásenie v prehliadači. Použite heslo alebo heslo aplikácie.
signin-not-registered = Prihlásenie cez { $provider } príde, keď bude Setaright tam zaregistrovaný ako aplikácia. Dovtedy zvoľte „Bez pripojenia“ a odosielajte listy zo svojho poštového programu.
signin-failed = Prihlásenie v prehliadači sa nepodarilo. Nič sa neuložilo.
signin-no-refresh = Poskytovateľ nevydal trvalý prihlasovací kľúč. Nič sa neuložilo.
mailbox-signed-in = Prihlásené ({ $provider }). Čítanie aj odosielanie funguje; v schránke sa nič nezmenilo. Setaright vaše heslo nikdy nevidel.
problem-signin-timeout = Prihlásenie v prehliadači nebolo dokončené do 5 minút. Nič sa neuložilo.
problem-signin-mismatch = Odpoveď z prehliadača nepatrila k tomuto prihláseniu. Nič sa neuložilo.
problem-signin-refused = Poskytovateľ prihlásenie odmietol ({ $code }). Nič sa neuložilo.

ai-download = Stiahnuť model: { $name } ({ $size } GB)
ai-download-licence = Gemma 4 od Google DeepMind, licencia Apache 2.0. Sťahuje sa len po kliknutí, priamo z Hugging Face, a pred použitím sa skontroluje. Hugging Face vidí len adresu tohto počítača.
ai-download-progress = Stiahnuté { $done } z { $total } GB
ai-download-cancel = Zastaviť
ai-download-cancelled = Zastavené. Ďalšie kliknutie pokračuje tam, kde sa prestalo.
ai-download-done = Model stiahnutý a skontrolovaný. Lokálna AI je pripravená.
ai-download-failed = Model sa nepodarilo stiahnuť.
ai-download-running = Model sa už sťahuje.
ai-model-delete = Vymazať súbor modelu ({ $size } GB)
ai-model-deleted = Súbor modelu vymazaný.

letter-edit = Zmeniť text
letter-edit-save = Uložiť zmeny
letter-edit-cancel = Zrušiť
letter-edit-note = Meníte len tento jeden list; vstavaný text zostáva, aký je. Potom si pred odoslaním prečítate celý list znova.
letter-edit-subject = Predmet
letter-edited = List zmenený. Prečítajte si ho prosím znova celý.
problem-subject-empty = List potrebuje predmet.
problem-body-empty = List potrebuje text pod predmetom.
problem-placeholder = List ešte obsahuje zástupné symboly s {"{{"}. Vypíšte údaje priamo.
problem-too-long = List je príliš dlhý.

settings-letter-texts = Texty listov
own-texts-intro = Každý vstavaný text listu môžete nahradiť vlastným. Použije sa pre všetky nové listy daného druhu; už pripravené listy zostanú, aké sú. Setaright zástupné symboly doplní pri príprave listu.
own-text-tag = vlastný text
built-in-text-tag = vstavaný
own-text-edit = Upraviť
own-text-placeholders = Zástupné symboly, ktoré tento list môže doplniť:
own-text-save = Uložiť ako môj vlastný text
own-text-reset-button = Znova použiť vstavaný text
own-text-saved = Vlastný text uložený. Nové listy tohto druhu ho používajú.
own-text-reset = Znova sa používa vstavaný text.
own-text-note-name = Poznámka: text nepoužíva {"{{name}}"}, takže nehovorí, kto ste.
own-text-note-details = Poznámka: text nepoužíva {"{{details}}"}; údaje, ktoré pre list vyberiete (napríklad starú e-mailovú adresu), sa don nedostanú.
own-text-note-request-date = Poznámka: upomienka nepoužíva {"{{request_date}}"}, takže nehovorí, ktorú žiadosť má na mysli.
problem-unclosed = Text obsahuje {"{{"} bez uzatvárajúceho {"}}"}.
problem-unknown-placeholder = { $name } nie je zástupný symbol, ktorý tento list môže doplniť.
check-mail-running = Schránky sa práve čítajú. Skúste to o chvíľu znova.

recovery-title = Váš obnovovací kľúč
recovery-intro = Vaše dáta v Setaright sú šifrované. Kľúč je uložený v úložisku hesiel tohto počítača; nič sa nemusí zadávať. Zapíšte si týchto 24 slov na papier a dobre ich uschovajte: len s nimi možno dáta znova otvoriť, ak sa úložisko hesiel stratí alebo prejdete na iný počítač.
recovery-warning = Bez úložiska hesiel a bez týchto slov už vaše dáta nemožno prečítať. Nikto ich potom nemôže obnoviť, ani my. Originály vašich listov a odpovedí zostávajú vo vašej schránke.
recovery-confirm-check = Zapísal(a) som si týchto 24 slov.
recovery-continue = Pokračovať
restore-title = Odomknúť vaše dáta
restore-intro = Vaše dáta sú šifrované, ale ich kľúč nie je v úložisku hesiel tohto počítača, napríklad po prechode na iný počítač. Zadajte svojich 24 slov oddelených medzerami.
restore-button = Odomknúť
restore-done = Odomknuté. Kľúč je opäť v úložisku hesiel tohto počítača.
problem-recovery-invalid = Nie je to 24 platných obnovovacích slov. Skontrolujte prosím každé slovo.
problem-recovery-wrong = Tieto slová tieto dáta neotvoria. Patria k inému nastaveniu?

reply-delete = Vymazať túto odpoveď
reply-delete-confirm = Vymazať? Setaright zabudne túto odpoveď aj jej štítok. Originál zostáva vo vašej schránke.
reply-delete-yes = Áno, vymazať
reply-delete-no = Zrušiť
reply-deleted = Odpoveď vymazaná. Originál je stále vo vašej schránke.
settings-stored-replies = Uložené odpovede
replies-delete-all = Vymazať všetky uložené odpovede
replies-delete-all-confirm = Vymazať všetky? Setaright zabudne každú odpoveď aj jej štítok; vaše žiadosti, listy a lehoty zostanú. Originály zostávajú vo vašich schránkach.
replies-deleted-all = { $count ->
        [0] Neboli uložené žiadne odpovede.
        [one] Jedna odpoveď vymazaná.
        [few] { $count } odpovede vymazané.
        [many] { $count } odpovede vymazané.
       *[other] { $count } odpovedí vymazaných.
    } Originály sú stále vo vašich schránkach.
replies-keep-note = Setaright sám nič nemaže. Odpovede zostávajú uložené, kým ich nevymažete.
search-all-countries = Zobraziť aj firmy z iných krajín

label-undeliverable = Nedoručené
label-undeliverable-desc = Poštový server hlási, že žiadosť nebolo možné doručiť. Firma ju možno nikdy nedostala.
label-portal_requested = Odkazuje na formulár alebo portál
label-portal_requested-desc = Firma žiada, aby sa žiadosť podala cez webový formulár, portál alebo iný kanál.
rule-undeliverable_period_not_running = Žiadosť nebola doručená: žiadna lehota nebeží, kým ju znova neodošlete.
rule-portal_requested_does_not_move_the_date = Odkaz na formulár alebo portál lehotu nemení.
status-undeliverable = Nedoručené
extra-title = Ďalšie zoznamy firiem
extra-intro = Zoznamy kontaktov pre ochranu údajov pre iné krajiny z verejných zdrojov. Zoznam sa stiahne až po vašom kliknutí, priamo z miesta, kde je zverejnený, a uloží sa do tohto počítača. Setaright jeho záznamy nekontrolovala; ak hlavný adresár obsahuje firmu, použije sa jeho záznam.
extra-cnil-name = Francúzsko: organizácie so zodpovednou osobou pre ochranu údajov (CNIL)
extra-cnil-about = Asi 34 MB. Uchovávajú sa len adresy funkcie, napríklad dpo@; adresy, ktoré môžu uvádzať osobu, a telefónne čísla sa vynechávajú.
extra-mddr-name = Holandsko: My Data Done Right
extra-mddr-about = Asi 2 MB, sťahuje sa po malých častiach. Čiastočne zastarané.
extra-load = Stiahnuť
extra-reload = Stiahnuť znova
extra-remove = Odstrániť
extra-loading = Sťahuje sa … môže to trvať minútu.
extra-have = Organizácie: { $count }. Zdroj: { $source }
extra-loaded = Hotovo. Prevzaté organizácie: { $count }.
extra-removed = Zoznam bol z tohto počítača odstránený.
notices-title = Oznámenia o open-source softvéri
notices-intro = Setaright je vytvorený s open-source softvérom a používa otvorené údaje. Tu sú ich názvy a licencie.
notices-show = Zobraziť
rule-three_months_dsg_ekd = Tri mesiace odo dňa doručenia žiadosti (§ 16 ods. 3 DSG-EKD, cirkevný zákon o ochrane údajov).
rule-extension_not_applied_dsg_ekd = Predĺženie podľa cirkevného zákona sa nepočíta: dátum zostáva nezmenený.
extra-maybe-newer = data.gouv.fr aktualizuje tento zoznam každý mesiac; môže existovať novšia verzia. Stiahnite ho znova.
about-title = O aplikácii Setaright
about-free = Setaright je zadarmo a má otvorený zdrojový kód. Ak vám pomáha, môžete podporiť jeho vývoj.
about-support = Podporiť projekt

## Redesigned screens.
nav-home = Domov
ask-company = + Opýtať sa firmy
ask-by-name = Hľadať firmu podľa názvu
ask-title = Opýtať sa firmy
ask-intro = Hľadajte podľa názvu, alebo
back-home = ← Domov
choose-address = Vybrať adresu
connect-title = Ktoré firmy majú vaše údaje?
connect-intro = Pripojte schránku, ktorú používate na nákupy a účty. Setaright ukáže firmy, ktoré vám píšu. Vy rozhodnete, kto dostane žiadosť.
connect-privacy = Číta sa len odosielateľ a dátum každej správy, nikdy text. Všetko zostáva na tomto počítači. Pri Outlook.com a Gmaile sa prihlasujete na ich vlastnej stránke; Setaright vaše heslo nikdy nevidí.
connect-skip = Preskočiť: firmy vyberiem podľa názvu
country-home-question = Kde bývate?
country-others = Ďalšie krajiny, kde nakupujete alebo máte účty
find-in-mailbox = vyberte z firiem vo svojej schránke
found-heading = Firmy, ktoré vám píšu: { $count }
found-scanning-note = Len odosielatelia a dátumy. Trvá to asi minútu.
found-show-all = Zobraziť ďalšie: { $count }
found-tick = Zaškrtnite, koho sa chcete opýtať. Zatiaľ sa nič neodosiela.
found-wrote = naposledy { $date } · správ: { $count }
goes-to = Ide na { $address }
helper-title = Pomocník s odpoveďami
helper-use = Používať pomocníka s odpoveďami
helper-settings-intro = Pomocník číta odpovede firiem na tomto počítači a navrhne, čo znamenajú. Vždy potvrdzujete vy. Žiadny e-mail neopustí tento počítač.
helper-offer-title = Prišla vaša prvá odpoveď
helper-offer-text = Pomocník vie čítať odpovede firiem a povedať, čo znamenajú. Beží na tomto počítači, takže žiadny e-mail ho neopustí. Jednorazové stiahnutie asi 3 GB.
helper-by-hand = Roztriedim sám
helper-download = Stiahnuť pomocníka
helper-downloading = Sťahuje sa pomocník s odpoveďami …
home-empty-title = Zatiaľ žiadne žiadosti
home-empty-intro = Nájdite firmy, ktoré vám píšu, alebo sa niektorej opýtajte podľa názvu.
home-tab-all = Všetko
home-tab-needs = Čaká na vás
home-tab-wait = Čaká sa
home-tab-done = Hotovo
later = Neskôr
letter-included = Čo je priložené
looks-like = Vyzerá to ako
something-else = Nie, je to niečo iné
what-does-it-say = Čo hovorí táto odpoveď?
mailbox-other = Iná schránka (Azet, Zoznam …)
no-email-has-post = Nie je uložená žiadna e-mailová adresa. Zadajte ju, alebo pošlite list poštou.
no-reply-warning = Vyzerá to ako adresa no-reply. Možno nikto neprečíta, čo tam pošlete.
prepare-requests = Pripraviť žiadosti: { $count }
privacy-policy-tip = Tip: zásady ochrany súkromia firmy zvyčajne uvádzajú správnu adresu.
request-kept = Uložené ako koncept. Nájdete ho na úvodnej stránke.
request-n-of = Žiadosť { $n } z { $total }
request-skip = Preskočiť
search-label = Názov firmy
sender-choice = { $address } · správ: { $count }
senders-found = Nájdené vo vašej schránke. Vyberte jednu:
settings-more = Ďalšie
setup-step-of = Krok { $step } z { $steps }
typed-example = napr. gdpr@firma.example
typed-label = Poslať žiadosť na túto e-mailovú adresu
welcome-title = Získajte svoje údaje späť
welcome-intro = Setaright sa pýta firiem, čo o vás vedia, alebo ich žiada o vymazanie, a sleduje ich odpovede. Beží len na tomto počítači.
who-title = Kto sa pýta?
who-intro = Firmy potrebujú vaše meno a adresu, aby vás našli. Zadáte ich raz; zostanú na tomto počítači.
who-name = Celé meno
who-street = Ulica a číslo
who-postcode = PSČ
who-town = Obec
who-needed = Vyplňte meno, ulicu a obec.
who-continue = Zobraziť žiadosti
who-optional = Voliteľné: pomôžte firmám vás nájsť
who-optional-note = Tieto údaje sa vložia do každej novej žiadosti, aby firma našla aj staršie záznamy. Pri každej žiadosti ich môžete odškrtnúť.
who-former = Predchádzajúca adresa
who-former-example = napr. Stará 5, 811 01 Bratislava
who-former-note = predchádzajúca adresa
who-other = Iná e-mailová adresa, ktorú ste používali
who-other-example = napr. jana1987@azet.sk
write-by-post = Radšej poslať list poštou
write-to-address = Napísať žiadosť na túto adresu
who-now = Vaše meno a súčasná adresa
who-save = Uložiť a skontrolovať žiadosti
who-missing = Vyplňte, prosím.
who-email-bad = Toto nie je e-mailová adresa.
who-remove = Odstrániť
who-other-addresses = Predchádzajúce adresy
who-add-address = Pridať predchádzajúcu adresu
who-other-emails = Ďalšie e-mailové adresy, ktoré ste používali
who-add-email = Pridať e-mailovú adresu
home-find-button = Nájsť firmy v mojej schránke
draft-delete = Vymazať túto žiadosť
draft-delete-confirm = Kliknite znova na vymazanie
draft-delete-note = Nikdy nebola odoslaná, firma sa teda nič nedozvie.
draft-deleted = Žiadosť vymazaná.
draft-delete-sent = Odoslaná žiadosť zostáva zaznamenaná a nedá sa vymazať.
address-from-directory-short = Z adresára { $source }
request-next-running = Firma má na odpoveď čas do { $date }. Keď odpoveď príde, Setaright ju ukáže tu.
request-next-reply = Prišla odpoveď. Prečítajte si ju a potvrďte, čo hovorí.
request-next-overdue = Lehota uplynula bez úplnej odpovede. Obvyklým ďalším krokom je pripomienka.
request-next-waiting = Firma od vás pred odpoveďou niečo potrebuje. Prečítajte si jej poslednú odpoveď.
request-next-question = Firma vám položila otázku. Napíšte odpoveď, vpíšte ju na označené miesto, skontrolujte ju a odošlite. Kým neodpoviete, Setaright nemôže zistiť, či lehota firmy beží.
request-next-closed = Táto žiadosť je uzavretá. Už nie je čo robiť.
reply-to-request = Zobraziť žiadosť
provider-guide-title = Skôr ako pripojíte { $provider }
provider-guide-empty = Napíšte hore svoju e-mailovú adresu a Setaright ukáže, čo treba u poskytovateľa najprv zapnúť.
provider-steps-gmx =
    Prihláste sa na počítači na gmx.net. Kliknite na krúžok so svojimi iniciálami a potom na „E-Mail-Einstellungen“.
    V časti „E-Mail empfangen“ otvorte „POP3/IMAP“ a zapnite „POP3- und IMAP-Zugriff erlauben“.
    S dvojfázovým prihlásením: v „Account verwalten“, „Login & Sicherheit“, „App-Passwörter“ vytvorte heslo aplikácie a napíšte ho nižšie namiesto hesla GMX.
    GMX tento prístup po dlhom nepoužívaní vypne. Ak sa Setaright neskôr nepripojí, zapnite ho znova.
provider-steps-webde =
    Prihláste sa na počítači na web.de. Kliknite na krúžok so svojimi iniciálami a potom na „E-Mail-Einstellungen“.
    V časti „E-Mail empfangen“ otvorte „POP3/IMAP“ a zapnite „POP3- und IMAP-Zugriff erlauben“.
    S dvojfázovým prihlásením: v „Account verwalten“, „Login & Sicherheit“, „App-Passwörter“ vytvorte heslo aplikácie a napíšte ho nižšie namiesto hesla WEB.DE.
    WEB.DE tento prístup po dlhom nepoužívaní vypne. Ak sa Setaright neskôr nepripojí, zapnite ho znova.
provider-steps-gmail =
    Najjednoduchšie: použite tlačidlo Gmail hore. Potom tu heslo nepotrebujete.
    Ak chcete heslo: zapnite v účte Google overenie v dvoch krokoch.
    Vytvorte heslo aplikácie na myaccount.google.com/apppasswords a napíšte ho nižšie.
provider-steps-icloud =
    Prihláste sa na account.apple.com. Dvojfaktorová autentifikácia musí byť zapnutá.
    V „Sign-In and Security“ zvoľte „App-Specific Passwords“ a jedno vytvorte.
    Napíšte toto heslo nižšie, nie heslo k účtu Apple.
provider-steps-mailbox =
    V mailbox.org kliknite na ozubené koliesko, potom „Alle Einstellungen“, „Sicherheit“, „E-Mail-App-Passwörter“.
    Vytvorte heslo pre IMAP a SMTP a napíšte ho nižšie. S dvojfázovým prihlásením je nutné, inak funguje aj bežné heslo.
provider-steps-t-online =
    Prihláste sa do Telekom Kundencenter. Otvorte „Profil verwalten“, „Login-Daten“, „Weitere Passwörter“.
    Nastavte tam „Passwort für E-Mail-Programme“. Nemalo by byť rovnaké ako vaše prihlasovacie heslo Telekom. Napíšte ho nižšie.
    Zo zahraničia vám Telekom umožňuje posielať a prijímať poštu len vo vlastnej aplikácii Mail alebo v E-Mail Center, takže sa Setaright počas cestovania nemusí pripojiť.
provider-steps-posteo =
    Vo webmaile Posteo otvorte nastavenia a potom „My account“, „Password and security“.
    V „App passwords“ vytvorte jedno a potvrďte ho heslom Posteo. Hneď ho skopírujte: Posteo ho zobrazí iba raz.
    Napíšte ho nižšie. Ak je zapnutá „dodatočná ochrana e-mailového účtu“ („additional email account protection“), potrebujete ho; inak funguje aj bežné heslo Posteo.
provider-steps-yahoo =
    Otvorte stránku zabezpečenia účtu Yahoo: login.yahoo.com/account/security.
    V „External connections“ zvoľte „Create app password“, pomenujte ho a vygenerujte.
    Napíšte toto heslo nižšie.

suggest-button = Navrhnúť odpovede
suggest-intro = Pomocník s odpoveďami v tomto počítači vie navrhnúť odpovede na otázku firmy. Jednu si vyberiete a stále ju môžete upraviť. Nič sa neodosiela.
suggest-working = Pomocník číta otázku. Môže to trvať minútu.
suggest-pick = Použiť túto odpoveď
suggest-not-possible = Odpovede možno navrhnúť len pre neodoslanú odpoveď na otázku firmy.
suggest-no-helper = Pomocník s odpoveďami nie je zapnutý. Zapnite ho v nastaveniach, aby ste dostali navrhované odpovede, alebo odpoveď napíšte sami.
suggest-failed = Pomocník tentoraz nedokázal navrhnúť odpoveď. Napíšte ju, prosím, sami.
