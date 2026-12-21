# Machine-translated from en.ftl on 12 November 2026; not yet reviewed by a native speaker.
# Setaright, Lithuanian. Message IDs are shared by all languages.

app-name = Setaright

## The nine fixed labels for a company's reply, with one line each.
label-auto_reply = Automatinis atsakymas
label-auto_reply-desc = Pranešimas apie nebuvimą arba automatinis gavimo patvirtinimas.
label-acknowledged = Gavimas patvirtintas
label-acknowledged-desc = Įmonė gavo prašymą, daugiau nieko.
label-id_requested = Prašoma tapatybės įrodymo
label-id_requested-desc = Įmonė nori įrodymo, kas Jūs esate.
label-clarification_requested = Klausimas atgal
label-clarification_requested-desc = Įmonei iš Jūsų reikia kokios nors informacijos.
label-extension_claimed = Reikalaujama daugiau laiko
label-extension_claimed-desc = Įmonė pratęsia terminą.
label-answered = Atsakyta
label-answered-desc = Įmonė pateikė informaciją.
label-refused = Atsisakyta
label-refused-desc = Įmonė atsisako vykdyti prašymą.
label-deleted = Ištrinta
label-deleted-desc = Įmonė patvirtina ištrynimą.
label-unclear = Neaišku
label-unclear-desc = Netinka nė vienam iš pirmiau išvardytų.

## Kinds of letter.
kind-access = Prieigos prašymas
kind-erasure = Ištrynimo prašymas
kind-reminder = Priminimas
kind-id_reply = Atsakymas į tapatybės prašymą
kind-clarification_reply = Atsakymas į įmonės klausimą

## Where a request stands.
due-on = Terminas: { $date }
overdue-days = { $days ->
    [one] terminas praleistas { $days } dieną
    [few] terminas praleistas { $days } dienas
    [many] terminas praleistas { $days } dienos
   *[other] terminas praleistas { $days } dienų
}
days-left = { $days ->
    [one] liko { $days } diena
    [few] liko { $days } dienos
    [many] liko { $days } dienos
   *[other] liko { $days } dienų
}
waiting-for-proof = Laukiame Jūsų tapatybės įrodymo
closed = Uždaryta
overdue-note = „Praleista“ nurodo, ką sako kalendorius, o ne tai, kad įmonė pažeidė įstatymą.

## Who decided a label.
decided-rules = Taisyklės
decided-model = Vietinis DI
decided-person = Jūs
decided-nobody = Niekas
confirmed-by-you = Jūsų patvirtinta
not-confirmed = nepatvirtinta

## Settings.
setting-local-ai-on = Fiksuotos taisyklės ir vietinis DI
setting-local-ai-off = Tik fiksuotos taisyklės, be DI
setting-mail-check-on-request = Tik kai spustelėju „Tikrinti paštą“
setting-mail-check-every-6-hours = Atidarius ir kas 6 valandas

## Sending.
send-button = Siųsti: { $company }
read-all-checkbox = Perskaičiau visą prašymą.
nothing-sent = Nieko neišsiųsta.

## Dates. Months and weekdays by number (1 = January, 1 = Monday).
month-1 = sausio
month-2 = vasario
month-3 = kovo
month-4 = balandžio
month-5 = gegužės
month-6 = birželio
month-7 = liepos
month-8 = rugpjūčio
month-9 = rugsėjo
month-10 = spalio
month-11 = lapkričio
month-12 = gruodžio
month-name-1 = sausis
month-name-2 = vasaris
month-name-3 = kovas
month-name-4 = balandis
month-name-5 = gegužė
month-name-6 = birželis
month-name-7 = liepa
month-name-8 = rugpjūtis
month-name-9 = rugsėjis
month-name-10 = spalis
month-name-11 = lapkritis
month-name-12 = gruodis
month-short-1 = saus.
month-short-2 = vas.
month-short-3 = kov.
month-short-4 = bal.
month-short-5 = geg.
month-short-6 = birž.
month-short-7 = liep.
month-short-8 = rugp.
month-short-9 = rugs.
month-short-10 = spal.
month-short-11 = lapkr.
month-short-12 = gruod.
weekday-1 = pirmadienis
weekday-2 = antradienis
weekday-3 = trečiadienis
weekday-4 = ketvirtadienis
weekday-5 = penktadienis
weekday-6 = šeštadienis
weekday-7 = sekmadienis
date-short = { $month } { $day } d.
date-medium = { $year } m. { $month } { $day } d.
date-long = { $weekday }, { $year } m. { $month } { $day } d.

## Navigation and the top bar.
nav-overview = Apžvalga
nav-new = Naujas prašymas
nav-companies = Įmonės
nav-details = Jūsų duomenys
nav-settings = Nustatymai
check-mail = Tikrinti paštą
checked-at = Paštas paskutinį kartą tikrintas { $time }
checked-never = Paštas dar netikrintas
check-mail-done = { $count ->
    [0] Naujų atsakymų nėra.
    [one] { $count } naujas atsakymas.
    [few] { $count } nauji atsakymai.
    [many] { $count } naujo atsakymo.
   *[other] { $count } naujų atsakymų.
}

## Overview.
overview-title = { $count ->
    [0] Šiandien niekas nereikalauja Jūsų dėmesio
    [one] Šiandien { $count } dalykas reikalauja Jūsų dėmesio
    [few] Šiandien { $count } dalykai reikalauja Jūsų dėmesio
    [many] Šiandien { $count } dalyko reikalauja Jūsų dėmesio
   *[other] Šiandien { $count } dalykų reikalauja Jūsų dėmesio
}
todo-reply = { $company } atsakė.
todo-reply-suggest = { $company } atsakė. Vietinis DI siūlo: „{ $label }“.
todo-reply-when = Atsakymas iš { $date }
todo-reply-action = Skaityti atsakymą
todo-overdue = Įmonės { $company } terminas baigėsi { $date }.
todo-overdue-when = Paskutinis atsakymas: { $label }, { $date }
todo-overdue-when-none = Kol kas atsakymo nėra
todo-overdue-action = Parengti priminimą
todo-answer-action = Parašykite savo atsakymą
todo-draft = Jūsų laiškas įmonei { $company } neišsiųstas.
todo-draft-when = Juodraštis iš { $date }
todo-draft-action = Peržiūrėti ir siųsti
home-action-view = Peržiūrėti
your-requests = Jūsų prašymai
count-open-done = Atvira { $open }   Baigta { $done }
column-company = Įmonė
column-status = Būsena
today-marker = šiandien
sub-sent = { $kind }, išsiųsta { $date }
sub-draft = { $kind }, juodraštis iš { $date }
lane-not-sent = dar neišsiųsta
deadline-on = Terminas { $date }
status-reply-waits = Atsakymas laukia Jūsų
status-not-sent = Neišsiųsta
status-answered-on = { $date }, { $who }
legend-running = Terminas eina
waiting-for-answer = Laukia jūsų atsakymo
legend-overdue = Terminas praleistas
legend-reply-confirmed = Atsakymas, Jūsų patvirtintas
legend-reply-waiting = Atsakymas, laukia Jūsų
no-requests = Prašymų dar nėra. Parenkite vieną skyriuje „Naujas prašymas“.

## Reply review.
reply-title = Įmonės { $company } atsakymas
reply-meta-from = Nuo
reply-meta-on = Data
reply-meta-subject = Tema
label-heading = Žyma
ai-suggests = Vietinis DI siūlo
suggestion-basis = Remiasi pažymėtu sakiniu. Tai nieko nereiškia, kol nesutinkate.
accept-suggestion = Taip, { $label }
classify-otherwise = Pasirinkti kitą žymą
confirm-label = Patvirtinti: { $label }
set-label = Nustatyti šią žymą
marked-note = Pažymėtas sakinys yra tai, kuo remiasi žyma.
quote-outside = Citatos pirmiau pateiktame tekste nėra; ji paimta iš temos arba antraštės: { $quote }
quote-removed-note = Jūsų pačių laiškas, cituojamas po atsakymu, paslėptas.
hidden-text-note = Šiame el. laiške paslėptas tekstas, kurio pašto programa nerodytų. Jis neskaitytas. Jame parašyta:
no-suggestion-note = Fiksuotos taisyklės nerado aiškaus sakinio. Perskaitykite atsakymą ir pasirinkite.
labels-fixed-note = Tik patvirtintos žymos perkelia terminą arba uždaro prašymą. Žymos yra fiksuotas sąrašas; Setaright nepataria, ką daryti toliau.
label-saved = Žyma išsaugota.
back-to-overview = Apžvalga

## Letter.
letter-not-sent = Dar neišsiųsta
letter-sent-on = Išsiųsta { $date }
field-to = Kam
field-from = Nuo
field-subject = Tema
field-address-from = Siuntėjo adresas
field-text = Laiško tekstas
letter-whole = Pirmiau pateiktas tekstas yra visas pranešimas. Į laiško tekstą įrašyti tik Jūsų vardas, adresas, įmonė, datos ir Jūsų pažymėti duomenys; Setaright nerašo ir nekeičia sakinių.
letter-details-title = Šie duomenys įtraukiami į laišką
letter-details-always = Jūsų vardas ir dabartinis adresas yra visada.
letter-details-minimal = Tik tiek, kiek įmonei reikia Jums rasti. Ko nepažymėsite, to įmonė nesužinos.
letter-details-none = Kitų duomenų neišsaugota. Skyriuje „Jūsų duomenys“ galite pridėti senus el. pašto adresus ir buvusius adresus.
letter-details-sender = adresas, iš kurio šis laiškas siunčiamas
letter-details-updated = Laiškas pasikeitė. Perskaitykite jį dar kartą visą.
goes-via = Jis siunčiamas iš Jūsų pašto dėžutės { $account } ({ $host }).
goes-by-post = Ši įmonė kataloge neturi el. pašto adreso, todėl laiškas siunčiamas paštu. Setaright jį išsaugo kaip PDF: atsispausdinkite, pasirašykite ir išsiųskite.
pdf-button = Išsaugoti kaip PDF spausdinimui
pdf-saved = Išsaugota kaip { $file }. Atsispausdinkite, pasirašykite ir išsiųskite, tada pažymėkite išsiuntimo dieną.
posted-title = Išsiųsta?
posted-intro = Vieno mėnesio terminas skaičiuojamas nuo dienos, kai išsiunčiate laišką.
posted-label = Išsiųsta
posted-button = Pažymėti kaip išsiųstą
posted-done = Pažymėta: išsiųsta { $date }. Terminas skaičiuojamas nuo tos dienos.
posted-date-bad = Nurodykite dieną, kai išsiuntėte laišką: ne ateityje ir ne anksčiau nei laiško data.
by-post-short = paštu (laiškas spausdinimui)
by-post-note = Kataloge nėra el. pašto adreso: laiškas siunčiamas paštu. Setaright iš jo padaro PDF spausdinimui.
keep-draft = Palikti kaip juodraštį
must-tick = Pirmiausia pažymėkite langelį: nieko nesiunčiama, jei neperskaitėte viso laiško.
letter-changed = Neišsiųsta: laiškas pasikeitė atidarius šį ekraną. Perskaitykite jį dar kartą.
letter-sent = Išsiųsta. Pranešimas įrašytas kartu su savo prašymu.

## Countries (ISO codes as the company directory uses them).
country-at = Austrija
country-be = Belgija
country-bg = Bulgarija
country-cy = Kipras
country-cz = Čekija
country-de = Vokietija
country-dk = Danija
country-ee = Estija
country-es = Ispanija
country-fi = Suomija
country-fr = Prancūzija
country-gr = Graikija
country-hr = Kroatija
country-hu = Vengrija
country-ie = Airija
country-it = Italija
country-lt = Lietuva
country-lu = Liuksemburgas
country-lv = Latvija
country-mt = Malta
country-nl = Nyderlandai
country-pl = Lenkija
country-pt = Portugalija
country-ro = Rumunija
country-se = Švedija
country-si = Slovėnija
country-sk = Slovakija
country-is = Islandija
country-li = Lichtenšteinas
country-no = Norvegija
country-ch = Šveicarija
country-gb = Jungtinė Karalystė

## Set-up.
setup-welcome = Sveiki atvykę į Setaright
setup-intro = Su juo klausiate įmones, kokius duomenis jos apie Jus laiko, ir prašote juos ištrinti. Viskas lieka šiame kompiuteryje.
setup-step-countries = Šalys
setup-step-mailboxes = Pašto dėžutės
setup-step-details = Jūsų duomenys
setup-step-ai = Vietinis DI
setup-step-found = Rasti įmones (neprivaloma)
language-menu = Kalba
language-machine-short = išversta mašina
language-machine-note = Ši kalba išversta mašina, o gimtakalbis jos dar nepatikrino.
countries-title = Kur turite paskyrų ar sutarčių?
countries-intro = Pirmiausia šalis, kurioje gyvenate, tada kiekviena šalis, kurioje perkate, turite paskyrą arba anksčiau gyvenote.
country-add = Pridėti šalį …
country-home = namai
directory-title = Įmonių katalogas
directory-none = Dar neatsisiųstas. Datenanfragen.de skelbia maždaug 3000 įmonių adresus duomenų apsaugos prašymams, laisvai naudotinus pakartotinai (CC0), apie 2 MB. Vėlesnė paieška jame jokiam serveriui nieko nepasako.
directory-have-undated = { $count } įmonių Jūsų šalims (iš viso { $total }).
directory-download = Atsisiųsti katalogą
directory-have = { $count } įmonių Jūsų šalims (iš viso { $total }), būklė { $date }.
directory-local-note = Katalogas lieka šiame kompiuteryje. Paieška jame jokiam serveriui nepasako, kurias įmones žiūrite.
mailboxes-title = Jūsų pašto dėžutės
mailboxes-intro = Pridėkite kiekvieną pašto dėžutę, kurią davėte įmonėms, ir senąsias. Atsakymai ateina ten, iš kur rašėte.
mailboxes-reads-only = Setaright skaito tik atsakymus į Jūsų prašymus ir nieko nekeičia: niekas netrinama, neperkeliama ir nepažymima kaip perskaityta.
mailbox-add = Pridėti pašto dėžutę
mailbox-email = El. pašto adresas
mailbox-password = Slaptažodis arba programos slaptažodis
mailbox-password-note = Saugomas šio kompiuterio slaptažodžių saugykloje, niekada faile.
mailbox-connect = Prisijungti ir patikrinti
mailbox-hand-only = Be ryšio: laiškus siunčiu iš savo pašto programos
mailbox-checked = Prisijungta. Skaitymas ir siuntimas veikia; pašto dėžutėje nieko nepakeista.
mailbox-remove = Pašalinti
mailbox-none = Pašto dėžutės dar nėra.
mailbox-not-email = „{ $email }“ nėra el. pašto adresas.
mailbox-email-first = Pirmiausia viršuje įveskite pašto dėžutės el. pašto adresą, tada spustelėkite dar kartą.
mailbox-exists = { $email } jau yra.
mailbox-needs-name = Pirmiausia įveskite savo vardą skyriuje „Jūsų duomenys“; tai kiekvieno laiško siuntėjas.
how-password = slaptažodis
how-browser = prisijungimas naršyklėje
how-hand-only = be ryšio: laiškai perduodami Jūsų pašto programai
details-title = Pagal ką įmonės gali Jus atpažinti?
details-intro = Įmonės ieško savo duomenyse pagal šiuos duomenis. Pamirštas senas el. pašto adresas gali būti raktas į visą kliento paskyrą. Saugoma tik čia; laiške yra tik tai, ką pasirenkate.
kind-name = Vardai
kind-email = El. pašto adresai
kind-address = Pašto adresai
kind-phone = Telefono numeriai
kind-birthdate = Gimimo data
detail-add = Pridėti
detail-note = Pastaba (neprivaloma)
detail-remove = Pašalinti
ai-title = Kaip žymėti atsakymus?
ai-on-desc = Fiksuotos taisyklės atpažįsta aiškius sakinius. Likusius skaito kalbos modelis šiame kompiuteryje ir siūlo žymą kartu su sakiniu, kuriuo ji remiasi. Modelis (3–5 GB) lieka šiame kompiuteryje ir veikia tik skaitydamas atsakymą; niekas nepalieka kompiuterio.
ai-off-desc = Aiškūs sakiniai atpažįstami; viskas kita ateina Jums perskaityti ir pažymėti. Nieko nereikia atsisiųsti.
setup-back = Atgal
setup-next = Toliau
setup-finish = Baigti sąranką
setup-later = Viską galite pakeisti vėliau skyriuje Nustatymai.

## New request.
new-title = Naujas prašymas
new-intro = Kam norite rašyti?
search-company = Ieškoti įmonės ar prekių ženklo
search-none = Įmonė nerasta. Bandykite kitą pavadinimą arba rodykite ir kitų šalių įmones.
search-hint = Ieškoma tik šio kompiuterio kataloge, Jūsų šalims.
want-title = Ko norite?
want-access = Pasakykite, ką turite
want-access-desc = Kokius mano duomenis laikote, iš kur jie gauti ir kokiu tikslu? (BDAR 15 straipsnis)
want-erasure = Ištrinkite mano duomenis
want-erasure-desc = Ištrinkite mano duomenis. (BDAR 17 straipsnis)
draft-button = Rašyti prašymą
no-email-in-record = Ši įmonė kataloge neturi nei el. pašto, nei pašto adreso; Setaright negali jai parašyti.
need-mailbox = Pirmiausia pridėkite pašto dėžutę (Nustatymai), kad laiškas turėtų siuntėją.
send-from = Siųsti iš
send-from-note = Laiškas siunčiamas iš šios pašto dėžutės, ir atsakymas grįžta ten pat. Geriausia pasirinkti dėžutę su adresu, pagal kurį įmonė Jus pažįsta.

## One request.
history-title = Istorija
history-sent = { $kind } išsiųsta
history-reply = Atsakymas: { $label }
history-due = Terminas
history-today = Šiandien
how-computed = Kaip tai apskaičiuota

## Companies.
companies-title = Įmonės
companies-count = { $count } įmonių kataloge šiame kompiuteryje.
update-check = Ieškoti naujos versijos
update-current = Turite naujausią versiją. Nieko neatsisiųsta.
update-new = Nauja versija iš { $date }: { $added } naujų, { $changed } pakeistų, { $removed } pašalintų.
update-apply = Naudoti naują versiją
update-applied = Katalogas atnaujintas. Jūsų pačių pataisymai išsaugoti.

## Finding companies in your mailboxes (optional).
found-title = Rasti įmones savo pašto dėžutėse
found-intro = Setaright gali sužinoti, kurios kataloge esančios įmonės Jums yra rašiusios. Skaitomas tik kiekvieno gauto laiško siuntėjas ir data: ne tema, ne tekstas, ne priedai. Nieko nekeičiama, o rezultatas lieka šiame kompiuteryje, kol jį ištrinsite.
found-scan = Skaityti siuntėjus ir datas
found-scan-again = Skaityti iš naujo
found-scanning = Skaitomi siuntėjai …
found-summary = { $date } perskaityti { $messages ->
        [one] { $messages } pranešimo
        [few] { $messages } pranešimų
        [many] { $messages } pranešimo
       *[other] { $messages } pranešimų
    } siuntėjas ir data { $mailboxes ->
        [one] { $mailboxes } pašto dėžutėje
        [few] { $mailboxes } pašto dėžutėse
        [many] { $mailboxes } pašto dėžutėse
       *[other] { $mailboxes } pašto dėžučių
    }. { $companies ->
        [0] Tarp jų nėra nė vienos kataloge esančios įmonės.
        [one] Tarp jų yra { $companies } kataloge esanti įmonė.
        [few] Tarp jų yra { $companies } kataloge esančios įmonės.
        [many] Tarp jų yra { $companies } kataloge esančios įmonės.
       *[other] Tarp jų yra { $companies } kataloge esančių įmonių.
    }
found-col-company = Įmonė
found-col-wrote-to = Rašė adresu
found-col-last = Paskutinis laiškas
found-already = Prašymas jau yra
found-no-email = El. pašto adresas nežinomas
found-more = … rodyti daugiau
found-not-preticked = Iš anksto nieko nepažymėta: Jūs sprendžiate, kuriai įmonei siųsti prašymą.
found-nothing-sent-title = Čia nieko nesiunčiama.
found-nothing-sent = Kol kas nieko nesiunčiama. Kiekvieną prašymą patikrinate prieš išsiunčiant.
found-draft-button = Sukurti juodraščius
found-none-ticked = Pažymėkite bent vieną įmonę.
found-not-in-result = „{ $slug }“ nėra rezultate.
found-drafted = { $count ->
        [0] Nė vienas juodraštis nesukurtas.
        [one] Sukurtas { $count } juodraštis.
        [few] Sukurti { $count } juodraščiai.
        [many] Sukurto { $count } juodraščio.
       *[other] Sukurta { $count } juodraščių.
    } Nieko neišsiųsta; juodraščiai yra apžvalgoje.
found-skipped-no-email = Kataloge nėra nei el. pašto, nei pašto adreso, todėl juodraščio nėra: { $names }
found-skipped-already = Jau paprašyta, todėl juodraščio nėra: { $names }
found-clear = Ištrinti rezultatą
found-cleared = Rezultatas ištrintas.
found-empty = Nerasta nė vienos įmonės iš katalogo.
found-need-mailbox = Tam reikia pašto dėžutės su ryšiu. Be jo Setaright negali skaityti pašto dėžučių.
found-need-directory = Pirmiausia įkelkite įmonių katalogą (žingsnis „Šalys“ arba skyrius „Įmonės“).

## Settings.
settings-title = Nustatymai
settings-language = Kalba
settings-countries = Šalys
settings-ai = Atsakymų žymėjimas
settings-mail-check = Naujas paštas
settings-updates = Atnaujinimai
update-this-version = Tai Setaright { $version }.
update-check-now = Tikrinti dabar
setting-update-check-on-request = Tik kai spusteliu „Tikrinti dabar“
setting-update-check-weekly = Kartą per savaitę, atidarant programą
update-privacy = Setaright iš GitHub klausia tik naujausios versijos numerio. Apie jus ar jūsų prašymus nieko nesiunčiama, ir niekas savaime neatsisiunčiama ir neįdiegiama.
update-newest = Turite naujausią versiją ({ $version }).
update-available = Išleista versija { $version } (jūs turite { $current }). Atsisiųskite ją iš GitHub ir įdiekite vietoj šios; jūsų prašymai ir nustatymai lieka šiame kompiuteryje.
update-open-page = Atidaryti atsisiuntimo puslapį
update-failed = Nepavyko pasiekti GitHub. Patikrinkite interneto ryšį ir bandykite dar kartą.
settings-saved = Išsaugota.

## How a deadline was worked out, by rule.
rule-one_month_from_receipt = Vienas mėnuo nuo prašymo gavimo dienos (BDAR 12 straipsnio 3 dalis).
rule-moved_to_next_working_day = Paskutinė diena papuolė į savaitgalį ar šventę, todėl perkeliama į kitą darbo dieną.
rule-unconfirmed_replies_ignored = Atsakymai, kurių nepatvirtinote, neskaičiuojami.
rule-acknowledgement_does_not_move_the_date = Gavimo patvirtinimas datos nekeičia.
rule-closed_by_reply = Jūsų patvirtintas atsakymas uždaro prašymą.
rule-overdue = Paskutinė diena praėjo be atsakymo, kuris uždarytų prašymą.
rule-extension_notice_within_first_month_three_months_total = Įmonė pareikalavo daugiau laiko per pirmąjį mėnesį: iš viso trys mėnesiai.
rule-extension_notice_after_first_month_not_applied = Įmonė pareikalavo daugiau laiko pasibaigus pirmajam mėnesiui; to netaikoma.
rule-extension_reasons_not_checked = Netikrinama, ar papildomo laiko priežastys pagrįstos.
rule-id_requested_period_not_running = Įmonė paprašė tapatybės įrodymo; jokia data neskaičiuojama, kol jo nepateiksite.
rule-id_requested_new_month_from_proof = Visas naujas mėnuo skaičiuojamas nuo dienos, kai pateikėte tapatybės įrodymą.
rule-id_request_effect_on_period_is_unsettled = Įstatyme neaišku, kaip tapatybės prašymas veikia terminą; Setaright taiko atsargų aiškinimą.
rule-clarification_waiting_for_your_answer = Įmonė laukia jūsų atsakymo. Rodomas terminas apskaičiuotas darant prielaidą, kad laikas teka toliau; ar atsakomasis klausimas jį sustabdo, nėra nustatyta.
rule-clarification_date_shown_both_ways = Teisėje nenustatyta, ar atsakomasis klausimas sustabdė terminą, todėl rodomos abi datos: pirmoji, jei terminas ėjo toliau, antroji, jei jis buvo sustabdytas iki jūsų atsakymo. Prašymas laikomas pavėluotu tik po vėlesniosios datos.
history-due-paused = Terminas, jei laikas sustabdytas
rule-clarification_requested_effect_on_period_not_modelled = Klausimas atgal gali paveikti terminą; Setaright to neskaičiuoja.

## Texts the engine reports as fixed kinds (A0c)

note-webform = Įraše nurodyta, kad įmonė prašymus priima per savo interneto formą.
note-webform-at = Įraše nurodyta, kad įmonė prašymus priima per savo interneto formą: { $url }
note-other-medium = Įraše nurodyta, kad įmonė prašymus nori gauti per { $medium }, o ne el. paštu.
medium-letter = laišką
medium-fax = faksą
note-id-document = Įraše nurodyta, kad ši įmonė su kiekvienu prašymu prašo asmens tapatybės dokumento.
note-wants = Įraše išvardyta, ko įmonei reikia Jums atpažinti: { $list }.
note-optional = { $item } (neprivaloma)
note-special-text = Įraše nurodytas ypatingas projekto Datenanfragen.de prašymo tekstas ({ $names }). Setaright šio teksto neturi; laiškas yra bendrasis, nurodantis BDAR.
note-comment = Įrašo komentaras: { $comment }
note-scraped = Įrašo kokybė: surinktas mašina, žmogaus netikrintas.
note-imported = Įrašo kokybė: paimtas iš kito duomenų rinkinio.
note-from-list = Iš sąrašo: { $source }. Setaright netikrino.

address-from-directory = įmonių katalogas, įrašas „{ $slug }“
address-from-directory-source = įmonių katalogas, įrašas „{ $slug }“ ({ $source })
address-from-typed = Jūsų įvestas
address-from-request = adresas, kuriuo išsiųstas prašymas
address-from-reply = atsakymo Nr. { $number } siuntėjas

text-built-in = Integruotas tekstas, { $kind }, { $language }
text-own = Jūsų pačių tekstas, { $kind }, { $language }
text-edited = { $name }, Jūsų pakeistas
letter-language-de = vokiečių
letter-language-en = anglų
letter-language-cs = čekų
letter-language-el = graikų
letter-language-es = ispanų
letter-language-fr = prancūzų
letter-language-hr = kroatų
letter-language-it = italų
letter-language-nl = olandų
letter-language-pt = portugalų
letter-language-ro = rumunų
letter-language-sv = švedų

mail-problem-unreachable = Serverio pasiekti nepavyko. Ar serverio pavadinimas ir prievadas teisingi ir ar kompiuteris prisijungęs prie interneto?
mail-problem-tls = Nepavyko užmegzti šifruoto ryšio.
mail-problem-login = Paslaugų teikėjas atmetė prisijungimą: neteisingas slaptažodis, išjungtas IMAP arba reikia programos slaptažodžio.
mail-problem-sending = Skaitymas veikia, bet siuntimo serveris atmetė prisijungimą.
mail-problem-no-password = Šiai pašto dėžutei slaptažodžių saugykloje slaptažodžio nėra. Pašalinkite pašto dėžutę ir pridėkite ją iš naujo.
mail-problem-no-store = Šiame kompiuteryje nėra slaptažodžių saugyklos (Linux sistemoje, pavyzdžiui, GNOME Keyring arba KWallet). Be jos Setaright negali nei išsaugoti, nei nuskaityti slaptažodžio ar prisijungimo rakto.
mail-problem-other = Pašto dėžutės patikra nepavyko.
mail-problem-detail = Techninė informacija: { $detail }
provider-unknown = Setaright nežino šio paslaugų teikėjo serverių pavadinimų. Įveskite juos skyriuje „IMAP / SMTP“.

provider-hint-gmx = Pirmiausia GMX nustatymuose įjunkite POP3/IMAP prieigą. GMX ją vėl išjungia po ilgo nenaudojimo.
provider-hint-webde = Pirmiausia WEB.DE nustatymuose įjunkite POP3/IMAP prieigą. WEB.DE ją vėl išjungia po ilgo nenaudojimo.
provider-hint-gmail = IMAP visada įjungtas. Prisijungimui slaptažodžiu reikia dviejų žingsnių patvirtinimo ir programos slaptažodžio; Google teigia, kad programų slaptažodžiai nerekomenduojami.
provider-hint-icloud = Sukurkite savo Apple paskyrai konkrečiai programai skirtą slaptažodį ir naudokite jį čia.
provider-hint-t-online = Pašto programoms reikia atskiro „Passwort für E-Mail-Programme“, nustatomo Telekom klientų centre.
provider-hint-mailbox = Naudotojo vardas yra pagrindinis adresas. Su dviejų veiksnių prisijungimu reikia programos slaptažodžio.
provider-hint-posteo = Naudotojo vardas yra visas Posteo adresas. Sukurkite programos slaptažodį ir naudokite jį abiem serveriams.
provider-hint-microsoft = Microsoft nebepriima slaptažodžių iš pašto programų (nuo 2024 m. rugsėjo 16 d.). Naudokite „Prisijungti naršyklėje“: prisijungiate pačios Microsoft puslapyje. Pirmiausia Outlook.com įjunkite Nustatymai, Paštas, Persiuntimas ir IMAP, „Leisti įrenginiams ir programoms naudoti IMAP“.
provider-hint-yahoo = Sukurkite programos slaptažodį savo Yahoo arba AOL paskyros saugos nustatymuose ir naudokite jį čia.
provider-hint-orange = Pranešama: įjunkite POP/IMAP prieigą paskyros saugos nustatymuose (gali reikėti namų Livebox tinklo) ir sukurkite slaptažodį trečiųjų šalių pašto programoms.
provider-hint-libero = Su dviejų žingsnių prisijungimu Libero reikia konkrečiai programai skirto slaptažodžio („Password Sicura specifica per app“). Pranešama, kad nemokamose paskyrose IMAP gali būti apribotas.
provider-hint-wp = Pranešama: įjunkite IMAP skyriuje Opcje > IMAP/POP; su dviejų žingsnių prisijungimu naudokite pašto programų slaptažodį.
provider-hint-onet = Pranešama: įjunkite IMAP skyriuje Ustawienia > Konto; su dviejų žingsnių prisijungimu naudokite programos slaptažodį.
provider-hint-interia = Pranešama: nustatykite „korzystam z programu pocztowego“ į TAK. Dviejų žingsnių prisijungimas, pranešama, visiškai blokuoja pašto programas.
provider-hint-seznam = Su dviejų žingsnių prisijungimu Seznam reikia atskiro prieigos slaptažodžio pašto programoms. Prisijungimas naršyklėje Seznam yra, bet Setaright dar nėra.
provider-hint-tuta = Tuta neįleidžia jokios pašto programos į pašto dėžutę. Pasirinkite „Be ryšio“: Setaright parengia kiekvieną laišką, o Jūs jį išsiunčiate iš Tuta.
provider-hint-proton = Proton pašto programas įleidžia tik per Proton Bridge mokamuose planuose. Be jo pasirinkite „Be ryšio“.

## What the engine refuses, in your words (A0c).
problem-other = Nepavyko.
problem-detail-not-yours = Šie duomenys nėra Jūsų arba jie bet kuriuo atveju yra kiekviename laiške.
problem-already-sent = Šis laiškas jau išsiųstas ir jo pakeisti negalima.
problem-saved-for-mail-program = Šis laiškas išsaugotas Jūsų pašto programai ir jo daugiau pakeisti negalima. Sukurkite naują juodraštį.
problem-details-requests-only = Duomenis galima pasirinkti tik prieigos ir ištrynimo prašymams.
problem-draft-edited = Šis laiškas nebeatitinka savo teksto: jis redaguotas arba tekstas ar Jūsų duomenys nuo to laiko pasikeitė. Norėdami pasirinkti duomenis, sukurkite naują juodraštį.
problem-answer-gap = Laiške vis dar yra pažymėta tuščia vieta. Pirmiausia įrašykite ten savo atsakymą; tada jį bus galima išsiųsti.
problem-no-details-place = Jūsų pačių laiško tekste nėra vietos papildomiems duomenims. Įrašykite { "{{details}}" } atskiroje eilutėje ten, kur jie turi būti.
problem-letter-needs-name = Laiškui reikia Jūsų vardo. Pridėkite jį skyriuje „Jūsų duomenys“.
problem-letter-needs-address = Laiškui reikia Jūsų pašto adreso. Pridėkite jį skyriuje „Jūsų duomenys“.
problem-letter-needs-company = Laiškui reikia įmonės pavadinimo.
problem-empty = Pirmiausia ką nors įveskite.
problem-detail-kind = Setaright nežino šios rūšies duomenų.
problem-not-email = „{ $value }“ nėra el. pašto adresas.
problem-detail-exists = „{ $value }“ jau yra.
problem-directory-empty = Įmonių katalogas tuščias. Įkelkite jį skyriuje „Įmonės“.
problem-record-no-email = Kataloge nėra nei el. pašto, nei pašto adreso įmonei { $company }; Setaright negali jai parašyti. Nieko neparengta.
problem-publisher-http = Datenanfragen.de atsakė klaida HTTP { $code }. Nieko nepakeista.
problem-directory-shrank = Naujoje versijoje yra tik { $new } įmonių, o dabar { $now }. Tai atrodo sugadinta, todėl nieko nepakeista.
problem-directory-unreadable = Paskelbto katalogo nepavyko nuskaityti. Nieko nepakeista.
problem-not-overdue = Šio prašymo terminas dar nepraleistas. Priminimas siūlomas, kai terminas praeina.
problem-no-connection = Pašto dėžutė { $account } neturi ryšio; Setaright negali iš jos siųsti. Išsiųskite laišką iš savo pašto programos.
directory-problem = Katalogo nepavyko įkelti. Ar kompiuteris prisijungęs prie interneto?

## Local AI in the app (A6).
ai-read = { $count ->
        [one] Vietinis DI perskaitė { $count } atsakymą, kurį fiksuotos taisyklės paliko neišspręstą.
        [few] Vietinis DI perskaitė { $count } atsakymus, kuriuos fiksuotos taisyklės paliko neišspręstus.
        [many] Vietinis DI perskaitė { $count } atsakymo, kurį fiksuotos taisyklės paliko neišspręstą.
       *[other] Vietinis DI perskaitė { $count } atsakymų, kuriuos fiksuotos taisyklės paliko neišspręstus.
    } Jo siūlymai skaičiuojami tik tada, kai juos priimate.
ai-no-model = Vietinis DI įjungtas, bet modelis nenustatytas (Nustatymai). Tai, ką fiksuotos taisyklės paliko neišspręstą, laukia Jūsų be siūlymo.
ai-not-started = Vietinio DI paleisti nepavyko. Tai, ką fiksuotos taisyklės paliko neišspręstą, laukia Jūsų be siūlymo.
ai-model-ready = Modelis: { $file } ({ $size } GB), šiame kompiuteryje. Jis paleidžiamas tik tada, kai jo reikia atsakymui, ir vėliau sustabdomas.
ai-model-missing = Modelis dar nenustatytas. Atsisiųskite vieną vienu spustelėjimu arba įveskite kelią į modelio failą (.gguf).
ai-no-runner = Programa llama.cpp („llama-server“) šiame kompiuteryje nerasta.
ai-engine-packed = DI programa: llama.cpp { $version }, įdiegta programėlėje.
ai-engine-other = DI programa: llama.cpp { $version }, iš { $path }.
ai-model-no-file = Ties { $path } failo nėra.
ai-model-path = Modelio failas (.gguf)
ai-model-save = Išsaugoti

## Record notes next to a letter (A9).
letter-record-notes = Ką sako įmonių katalogas
letter-record-notes-hint = Tik jūsų žiniai: Setaright dėl to laiške nieko nekeičia.

## Server settings from Thunderbird's database (M6).
mailbox-checked-ispdb = Prisijungta. Skaitymas ir siuntimas veikia; pašto dėžutėje nieko nepakeista. Serverio nustatymai paimti iš Thunderbird duomenų bazės ({ $provider }); ką tik atliktas prisijungimas juos patvirtino.
mailbox-ispdb-unchecked = Serverio nustatymai paimti iš Thunderbird duomenų bazės ({ $provider }), ir Setaright jų netikrino. Kitus galite įvesti skyriuje „IMAP / SMTP“.

## Browser sign-in in the app (M1).
signin-button = Prisijungti naršyklėje
signin-microsoft = Prisijungti su Outlook.com / Hotmail
signin-google = Prisijungti su Gmail
signin-no-address = Paslaugų teikėjas nenurodė, kokiu adresu prisijungėte. Niekas neišsaugota. Įveskite adresą viršuje ir prisijunkite dar kartą.
signin-other-address = Prisijungėte kaip { $signed }, bet viršuje įvedėte { $typed }. Niekas neišsaugota. Išvalykite lauką arba įveskite adresą, kuriuo prisijungėte.
signin-waiting = Laukiama prisijungimo naršyklėje …
signin-note = Outlook.com, Hotmail, Live ir Gmail atveju: prisijungiate paties paslaugų teikėjo puslapyje. Setaright niekada nemato Jūsų slaptažodžio; slaptažodžių saugykloje laikomas tik prisijungimo raktas, kurį bet kada galite atšaukti pas paslaugų teikėją.
signin-not-offered = Setaright neturi prisijungimo naršyklėje adresui { $email }. Naudokite slaptažodį arba programos slaptažodį.
signin-not-registered = Prisijungimas per { $provider } atsiras, kai Setaright bus ten užregistruotas kaip programa. Iki tol pasirinkite „Be ryšio“ ir siųskite laiškus iš savo pašto programos.
signin-failed = Prisijungimas naršyklėje nepavyko. Nieko neišsaugota.
signin-no-refresh = Paslaugų teikėjas nedavė ilgalaikio prisijungimo rakto. Nieko neišsaugota.
mailbox-signed-in = Prisijungta ({ $provider }). Skaitymas ir siuntimas veikia; pašto dėžutėje nieko nepakeista. Setaright niekada nematė Jūsų slaptažodžio.
problem-signin-timeout = Prisijungimas naršyklėje nebuvo baigtas per 5 minutes. Nieko neišsaugota.
problem-signin-mismatch = Naršyklės atsakymas nepriklausė šiam prisijungimui. Nieko neišsaugota.
problem-signin-refused = Paslaugų teikėjas atmetė prisijungimą ({ $code }). Nieko neišsaugota.

## Downloading the model, only on a click (A6).
ai-download = Atsisiųsti modelį: { $name } ({ $size } GB)
ai-download-licence = Gemma 4, Google DeepMind, Apache License 2.0. Jis atsisiunčiamas tik Jums spustelėjus, tiesiai iš Hugging Face, ir prieš naudojimą patikrinamas. Hugging Face mato tik šio kompiuterio adresą.
ai-download-progress = Atsisiųsta { $done } iš { $total } GB
ai-download-cancel = Sustabdyti
ai-download-cancelled = Sustabdyta. Kitas spustelėjimas tęsia nuo ten, kur sustota.
ai-download-done = Modelis atsisiųstas ir patikrintas. Vietinis DI paruoštas.
ai-download-failed = Modelio atsisiųsti nepavyko.
ai-download-running = Modelis jau siunčiamas.
ai-model-delete = Ištrinti modelio failą ({ $size } GB)
ai-model-deleted = Modelio failas ištrintas.

## Changing a letter yourself.
letter-edit = Keisti tekstą
letter-edit-save = Išsaugoti pakeitimus
letter-edit-cancel = Atšaukti
letter-edit-note = Keičiate tik šį vieną laišką; integruotas tekstas lieka toks, koks yra. Po to dar kartą perskaitote visą laišką, prieš jį galint išsiųsti.
letter-edit-subject = Tema
letter-edited = Laiškas pakeistas. Perskaitykite jį dar kartą visą.
problem-subject-empty = Laiškui reikia temos.
problem-body-empty = Laiškui po tema reikia teksto.
problem-placeholder = Laiške vis dar yra vietos žymeklių su {"{{"}. Įrašykite duomenis tiesiogiai.
problem-too-long = Laiškas per ilgas.

## Your own letter texts.
settings-letter-texts = Laiškų tekstai
own-texts-intro = Kiekvieną integruotą laiško tekstą galite pakeisti savo. Jis naudojamas visiems naujiems tokios rūšies laiškams; jau parengti laiškai lieka tokie, kokie buvo. Setaright užpildo vietos žymeklius, kai rengia laišką.
own-text-tag = savas tekstas
built-in-text-tag = integruotas
own-text-edit = Redaguoti
own-text-placeholders = Vietos žymekliai, kuriuos šis laiškas gali užpildyti:
own-text-save = Išsaugoti kaip savo tekstą
own-text-reset-button = Vėl naudoti integruotą tekstą
own-text-saved = Savas tekstas išsaugotas. Nauji tokios rūšies laiškai jį naudoja.
own-text-reset = Vėl naudojamas integruotas tekstas.
own-text-note-name = Pastaba: tekstas nenaudoja {"{{name}}"}, todėl jame nepasakyta, kas Jūs esate.
own-text-note-details = Pastaba: tekstas nenaudoja {"{{details}}"}; duomenų, kuriuos pasirenkate laiškui (pavyzdžiui, seno el. pašto adreso), į jį įrašyti negalima.
own-text-note-request-date = Pastaba: priminimas nenaudoja {"{{request_date}}"}, todėl jame nepasakyta, kurį prašymą jis turi omenyje.
problem-unclosed = Tekste yra {"{{"} be uždarančio {"}}"}.
problem-unknown-placeholder = { $name } nėra vietos žymeklis, kurį šis laiškas gali užpildyti.
check-mail-running = Pašto dėžutės skaitomos dabar. Pabandykite dar kartą po akimirkos.

## Encryption and recovery key.
recovery-title = Jūsų atkūrimo raktas
recovery-intro = Jūsų duomenys Setaright užšifruoti. Raktas laikomas šio kompiuterio slaptažodžių saugykloje; nieko nereikia įvesti. Užsirašykite šiuos 24 žodžius ant popieriaus ir saugokite: tik su jais Jūsų duomenis bus galima vėl atidaryti, jei slaptažodžių saugykla bus prarasta arba persikelsite į kitą kompiuterį.
recovery-warning = Be slaptažodžių saugyklos ir be šių žodžių Jūsų duomenų nebeįmanoma perskaityti. Niekas jų tada negali atkurti, net ir mes. Jūsų laiškų ir atsakymų originalai lieka Jūsų pašto dėžutėje.
recovery-confirm-check = Užsirašiau 24 žodžius.
recovery-continue = Tęsti
restore-title = Atrakinti savo duomenis
restore-intro = Jūsų duomenys užšifruoti, bet jų rakto nėra šio kompiuterio slaptažodžių saugykloje, pavyzdžiui, persikėlus į kitą kompiuterį. Įveskite savo 24 žodžius, atskirtus tarpais.
restore-button = Atrakinti
restore-done = Atrakinta. Raktas vėl yra šio kompiuterio slaptažodžių saugykloje.
problem-recovery-invalid = Tai nėra 24 galiojantys atkūrimo žodžiai. Patikrinkite kiekvieną žodį.
problem-recovery-wrong = Šie žodžiai neatidaro šių duomenų. Ar jie priklauso kitai sąrankai?

## Deleting stored replies.
reply-delete = Ištrinti šį atsakymą
reply-delete-confirm = Ištrinti? Setaright pamiršta šį atsakymą ir jo žymą. Originalas lieka Jūsų pašto dėžutėje.
reply-delete-yes = Taip, ištrinti
reply-delete-no = Atšaukti
reply-deleted = Atsakymas ištrintas. Originalas vis dar yra Jūsų pašto dėžutėje.
settings-stored-replies = Išsaugoti atsakymai
replies-delete-all = Ištrinti visus išsaugotus atsakymus
replies-delete-all-confirm = Ištrinti visus? Setaright pamiršta kiekvieną atsakymą ir jo žymą; Jūsų prašymai, laiškai ir terminai lieka. Originalai lieka Jūsų pašto dėžutėse.
replies-deleted-all = { $count ->
        [0] Išsaugotų atsakymų nebuvo.
        [one] Ištrintas { $count } atsakymas.
        [few] Ištrinti { $count } atsakymai.
        [many] Ištrinto { $count } atsakymo.
       *[other] Ištrinta { $count } atsakymų.
    } Originalai vis dar yra Jūsų pašto dėžutėse.
replies-keep-note = Setaright pats nieko netrina. Atsakymai lieka išsaugoti, kol juos ištrinate.
search-all-countries = Rodyti ir kitų šalių įmones

## Two more fixed labels (L3, 12 Nov 2026).
label-undeliverable = Nepristatyta
label-undeliverable-desc = Pašto serveris praneša, kad prašymo pristatyti nepavyko. Įmonė jo galėjo niekada negauti.
label-portal_requested = Nukreipia į formą ar portalą
label-portal_requested-desc = Įmonė prašo prašymą pateikti per interneto formą, portalą ar kitą kanalą.
rule-undeliverable_period_not_running = Prašymas nepristatytas: joks terminas neeina, kol jo neišsiųsite iš naujo.
rule-portal_requested_does_not_move_the_date = Nukreipimas į formą ar portalą termino nekeičia.
status-undeliverable = Nepristatyta
extra-title = Daugiau įmonių sąrašų
extra-intro = Kitų šalių duomenų apsaugos kontaktų sąrašai iš viešų šaltinių. Sąrašas atsisiunčiamas tik jums spustelėjus, tiesiai iš ten, kur jis paskelbtas, ir lieka šiame kompiuteryje. Setaright jo įrašų netikrino; jei pagrindiniame kataloge įmonė yra, naudojamas to katalogo įrašas.
extra-cnil-name = Prancūzija: organizacijos su duomenų apsaugos pareigūnu (CNIL)
extra-cnil-about = Apie 34 MB. Saugomi tik funkcijos adresai, pvz., dpo@; adresai, kuriuose gali būti nurodytas asmuo, ir telefono numeriai praleidžiami.
extra-mddr-name = Nyderlandai: My Data Done Right
extra-mddr-about = Apie 2 MB, gaunama mažomis dalimis. Iš dalies pasenęs.
extra-load = Atsisiųsti
extra-reload = Atsisiųsti iš naujo
extra-remove = Pašalinti
extra-loading = Atsisiunčiama … tai gali užtrukti minutę.
extra-have = Organizacijų: { $count }. Šaltinis: { $source }
extra-loaded = Atlikta. Perimta organizacijų: { $count }.
extra-removed = Sąrašas pašalintas iš šio kompiuterio.
notices-title = Atvirojo kodo pranešimai
notices-intro = Setaright sukurta naudojant atvirojo kodo programinę įrangą ir naudoja atviruosius duomenis. Čia pateikiami jų pavadinimai ir licencijos.
notices-show = Rodyti
rule-three_months_dsg_ekd = Trys mėnesiai nuo prašymo gavimo dienos (DSG-EKD 16 § 3 d., bažnyčios duomenų apsaugos įstatymas).
rule-extension_not_applied_dsg_ekd = Pratęsimas pagal bažnyčios įstatymą neskaičiuojamas: data nesikeičia.
extra-maybe-newer = data.gouv.fr šį sąrašą atnaujina kas mėnesį; gali būti naujesnė versija. Atsisiųskite jį dar kartą.
about-title = Apie Setaright
about-free = Setaright yra nemokama ir atvirojo kodo programa. Jei ji jums padeda, galite paremti jos kūrimą.
about-support = Paremti projektą

## Redesigned screens.
nav-home = Pradžia
ask-company = + Klausti įmonės
ask-by-name = Ieškoti įmonės pagal pavadinimą
ask-title = Klausti įmonės
ask-intro = Ieškokite pagal pavadinimą arba
back-home = ← Pradžia
choose-address = Pasirinkti adresą
connect-title = Kurios įmonės turi jūsų duomenis?
connect-intro = Prijunkite pašto dėžutę, kurią naudojate pirkiniams ir paskyroms. Setaright parodo įmones, kurios jums rašo. Jūs renkatės, kas gaus prašymą.
connect-privacy = Skaitomas tik kiekvieno laiško siuntėjas ir data, niekada tekstas. Viskas lieka šiame kompiuteryje. Su Outlook.com ir Gmail prisijungiate jų puslapyje; Setaright niekada nemato jūsų slaptažodžio.
connect-skip = Praleisti: įmones rinksiuosi pagal pavadinimą
country-home-question = Kur gyvenate?
country-others = Kitos šalys, kuriose perkate ar turite paskyrų
find-in-mailbox = rinkitės iš įmonių savo pašto dėžutėje
found-heading = Įmonės, kurios jums rašo: { $count }
found-scanning-note = Tik siuntėjai ir datos. Tai užtrunka apie minutę.
found-show-all = Rodyti dar: { $count }
found-tick = Pažymėkite, ko norite klausti. Kol kas nieko nesiunčiama.
found-wrote = paskutinį kartą { $date } · laiškai: { $count }
goes-to = Siunčiama { $address }
helper-title = Atsakymų pagalbininkas
helper-use = Naudoti atsakymų pagalbininką
helper-settings-intro = Atsakymų pagalbininkas šiame kompiuteryje skaito įmonių atsakymus ir siūlo, ką jie reiškia. Visada patvirtinate jūs. Joks laiškas nepalieka šio kompiuterio.
helper-offer-title = Gavote pirmą atsakymą
helper-offer-text = Pagalbininkas gali skaityti įmonių atsakymus ir pasakyti, ką jie reiškia. Jis veikia šiame kompiuteryje, todėl joks laiškas jo nepalieka. Atsisiuntimas apie 3 GB.
helper-by-hand = Rūšiuosiu pats
helper-download = Atsisiųsti atsakymų pagalbininką
helper-downloading = Atsisiunčiamas atsakymų pagalbininkas …
home-empty-title = Prašymų dar nėra
home-empty-intro = Raskite įmones, kurios jums rašo, arba klauskite kurios nors pagal pavadinimą.
home-tab-all = Visi
home-tab-needs = Laukia jūsų
home-tab-wait = Laukiama
home-tab-done = Atlikta
later = Vėliau
letter-included = Kas įtraukta
looks-like = Panašu į
something-else = Ne, tai kas kita
what-does-it-say = Ką sako šis atsakymas?
mailbox-other = Kita pašto dėžutė (Yahoo, Inbox.lt …)
no-email-has-post = El. pašto adresas nežinomas. Įrašykite jį arba siųskite laišką paštu.
no-reply-warning = Panašu į no-reply adresą. Gali būti, kad niekas neskaitys, ką ten išsiųsite.
prepare-requests = Paruošti prašymus: { $count }
privacy-policy-tip = Patarimas: įmonės privatumo politikoje paprastai nurodytas tinkamas adresas.
request-kept = Išsaugota kaip juodraštis. Rasite jį pradžioje.
request-n-of = Prašymas { $n } iš { $total }
request-skip = Praleisti
search-label = Įmonės pavadinimas
sender-choice = { $address } · laiškai: { $count }
senders-found = Rasta jūsų pašto dėžutėje. Pasirinkite vieną:
settings-more = Daugiau
setup-step-of = { $step } žingsnis iš { $steps }
typed-example = pvz., privacy@imone.example
typed-label = Siųsti prašymą šiuo el. pašto adresu
welcome-title = Susigrąžinkite savo duomenis
welcome-intro = Setaright klausia įmonių, ką jos apie jus žino, arba prašo tai ištrinti, ir seka atsakymus. Veikia tik šiame kompiuteryje.
who-title = Kas klausia?
who-intro = Įmonėms reikia jūsų vardo ir adreso, kad jus rastų. Įrašote vieną kartą; tai lieka šiame kompiuteryje.
who-name = Vardas ir pavardė
who-street = Gatvė ir namo numeris
who-postcode = Pašto kodas
who-town = Miestas
who-needed = Užpildykite vardą, gatvę ir miestą.
who-continue = Rodyti prašymus
who-optional = Neprivaloma: padėkite įmonėms jus rasti
who-optional-note = Šie duomenys įtraukiami į kiekvieną naują prašymą, kad įmonė rastų ir senesnius įrašus. Bet kuriame prašyme galite nuimti žymėjimą.
who-former = Ankstesnis adresas
who-former-example = pvz., Senoji g. 5, LT-01100 Vilnius
who-former-note = ankstesnis adresas
who-other = Kitas el. pašto adresas, kurį naudojote
who-other-example = pvz., ona1987@inbox.lt
write-by-post = Geriau siųsti laišką paštu
write-to-address = Rašyti prašymą šiuo adresu
who-now = Jūsų vardas, pavardė ir dabartinis adresas
who-save = Išsaugoti ir patikrinti prašymus
who-missing = Užpildykite šį lauką.
who-email-bad = Tai ne el. pašto adresas.
who-remove = Pašalinti
who-other-addresses = Ankstesni adresai
who-add-address = Pridėti ankstesnį adresą
who-other-emails = Kiti naudoti el. pašto adresai
who-add-email = Pridėti el. pašto adresą
home-find-button = Rasti įmones mano pašto dėžutėje
draft-delete = Ištrinti šį prašymą
draft-delete-confirm = Spustelėkite dar kartą, kad ištrintumėte
draft-delete-note = Jis niekada nebuvo išsiųstas, todėl įmonė nieko nesužino.
draft-deleted = Prašymas ištrintas.
draft-delete-sent = Išsiųstas prašymas lieka įrašytas ir jo ištrinti negalima.
address-from-directory-short = Iš katalogo { $source }
request-next-running = Įmonė turi atsakyti iki { $date }. Kai atsakymas ateis, Setaright jį parodys čia.
request-next-reply = Atėjo atsakymas. Perskaitykite jį ir patvirtinkite, ką jis sako.
request-next-overdue = Terminas baigėsi be išsamaus atsakymo. Įprastas kitas žingsnis yra priminimas.
request-next-waiting = Prieš atsakydama įmonė kažko iš jūsų reikia. Perskaitykite jos paskutinį atsakymą.
request-next-question = Įmonė uždavė jums klausimą. Parašykite savo atsakymą pažymėtoje vietoje, patikrinkite ir išsiųskite. Kol neatsakysite, Setaright negali pasakyti, ar įmonės terminas teka.
request-next-closed = Šis prašymas uždarytas. Daugiau nieko daryti nereikia.
reply-to-request = Žiūrėti prašymą
provider-guide-title = Prieš prijungdami { $provider }
provider-guide-empty = Viršuje įrašykite savo el. pašto adresą, ir Setaright parodys, ką pirmiausia reikia įjungti pas paslaugų teikėją.
provider-steps-gmx =
    Kompiuteryje prisijunkite prie gmx.net. Spustelėkite apskritimą su savo inicialais, tada „E-Mail-Einstellungen“.
    Skiltyje „E-Mail empfangen“ atidarykite „POP3/IMAP“ ir įjunkite „POP3- und IMAP-Zugriff erlauben“.
    Su dviejų veiksmų prisijungimu: skiltyje „Account verwalten“, „Login & Sicherheit“, „App-Passwörter“ sukurkite programos slaptažodį ir įrašykite jį žemiau vietoj GMX slaptažodžio.
    GMX po ilgo nenaudojimo šią prieigą išjungia. Jei vėliau Setaright negali prisijungti, vėl ją įjunkite.
provider-steps-webde =
    Kompiuteryje prisijunkite prie web.de. Spustelėkite apskritimą su savo inicialais, tada „E-Mail-Einstellungen“.
    Skiltyje „E-Mail empfangen“ atidarykite „POP3/IMAP“ ir įjunkite „POP3- und IMAP-Zugriff erlauben“.
    Su dviejų veiksmų prisijungimu: skiltyje „Account verwalten“, „Login & Sicherheit“, „App-Passwörter“ sukurkite programos slaptažodį ir įrašykite jį žemiau vietoj WEB.DE slaptažodžio.
    WEB.DE po ilgo nenaudojimo šią prieigą išjungia. Jei vėliau Setaright negali prisijungti, vėl ją įjunkite.
provider-steps-gmail =
    Paprasčiausia: naudokite viršuje esantį Gmail mygtuką. Tada slaptažodžio čia nereikia.
    Jei norite slaptažodžio: „Google“ paskyroje įjunkite patvirtinimą dviem veiksmais.
    Sukurkite programos slaptažodį adresu myaccount.google.com/apppasswords ir įrašykite jį žemiau.
provider-steps-icloud =
    Prisijunkite prie account.apple.com. Dviejų veiksnių autentifikavimas turi būti įjungtas.
    Skiltyje „Sign-In and Security“ pasirinkite „App-Specific Passwords“ ir sukurkite slaptažodį.
    Įrašykite šį slaptažodį žemiau, o ne „Apple“ paskyros slaptažodį.
provider-steps-mailbox =
    mailbox.org spustelėkite krumpliaratį, tada „Alle Einstellungen“, „Sicherheit“, „E-Mail-App-Passwörter“.
    Sukurkite slaptažodį IMAP ir SMTP ir įrašykite jį žemiau. Su dviejų veiksmų prisijungimu jis būtinas, kitaip tinka ir įprastas slaptažodis.
provider-steps-t-online =
    Prisijunkite prie Telekom Kundencenter. Atidarykite „Profil verwalten“, „Login-Daten“, „Weitere Passwörter“.
    Ten nustatykite „Passwort für E-Mail-Programme“. Jis neturėtų sutapti su jūsų Telekom prisijungimo slaptažodžiu. Įveskite jį žemiau.
    Užsienyje Telekom leidžia siųsti ir gauti laiškus tik savo Mail programėlėje arba E-Mail Center, todėl kelionės metu Setaright gali neprisijungti.
provider-steps-posteo =
    Posteo žiniatinklio pašte atidarykite nustatymus, tada „My account“, „Password and security“.
    Skiltyje „App passwords“ sukurkite slaptažodį ir patvirtinkite savo Posteo slaptažodžiu. Nukopijuokite jį iškart: Posteo parodo jį tik vieną kartą.
    Įveskite jį žemiau. Jei įjungta „papildoma el. pašto paskyros apsauga“ („additional email account protection“), jo reikia; kitu atveju tinka ir įprastas Posteo slaptažodis.
provider-steps-yahoo =
    Atidarykite „Yahoo“ paskyros saugos puslapį: login.yahoo.com/account/security.
    Skiltyje „External connections“ pasirinkite „Create app password“, suteikite pavadinimą ir sugeneruokite.
    Įrašykite šį slaptažodį žemiau.

suggest-button = Pasiūlyti atsakymus
suggest-intro = Atsakymų pagalbininkas šiame kompiuteryje gali pasiūlyti atsakymus į įmonės klausimą. Jūs pasirenkate vieną ir vis tiek galite jį keisti. Niekas nesiunčiama.
suggest-working = Pagalbininkas skaito klausimą. Tai gali užtrukti minutę.
suggest-pick = Naudoti šį atsakymą
suggest-not-possible = Atsakymus galima siūlyti tik neišsiųstam atsakymui į įmonės klausimą.
suggest-no-helper = Atsakymų pagalbininkas neįjungtas. Įjunkite jį nustatymuose, kad gautumėte siūlomų atsakymų, arba parašykite atsakymą patys.
suggest-failed = Šį kartą pagalbininkas negalėjo pasiūlyti atsakymo. Parašykite jį patys.
