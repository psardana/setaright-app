# Machine-translated from en.ftl on 12 November 2026; not yet reviewed by a native speaker.

app-name = Setaright

label-auto_reply = Răspuns automat
label-auto_reply-desc = Mesaj de absență sau confirmare automată de primire.
label-acknowledged = Primire confirmată
label-acknowledged-desc = Compania a primit cererea, nimic mai mult.
label-id_requested = Act de identitate solicitat
label-id_requested-desc = Compania dorește o dovadă a identității dumneavoastră.
label-clarification_requested = Întrebare de clarificare
label-clarification_requested-desc = Compania are nevoie de un detaliu de la dumneavoastră.
label-extension_claimed = Termen prelungit
label-extension_claimed-desc = Compania prelungește termenul.
label-answered = Răspuns dat
label-answered-desc = Compania a furnizat informațiile.
label-refused = Refuzată
label-refused-desc = Compania refuză cererea.
label-deleted = Ștearsă
label-deleted-desc = Compania confirmă ștergerea.
label-unclear = Neclar
label-unclear-desc = Nu se potrivește cu niciuna dintre cele de mai sus.

kind-access = Cerere de acces
kind-erasure = Cerere de ștergere
kind-reminder = Reamintire
kind-id_reply = Răspuns la solicitarea de identificare
kind-clarification_reply = Răspunsul la întrebarea companiei

due-on = Termen: { $date }
overdue-days = { $days ->
    [one] întârziat cu { $days } zi
    [few] întârziat cu { $days } zile
   *[other] întârziat cu { $days } de zile
}
days-left = { $days ->
    [one] a mai rămas { $days } zi
    [few] au mai rămas { $days } zile
   *[other] au mai rămas { $days } de zile
}
waiting-for-proof = Se așteaptă dovada identității dumneavoastră
closed = Închisă
overdue-note = "Întârziat" arată ce spune calendarul, nu că o companie ar fi încălcat legea.

decided-rules = Reguli
decided-model = IA locală
decided-person = Dumneavoastră
decided-nobody = Nimeni
confirmed-by-you = confirmat de dumneavoastră
not-confirmed = neconfirmat

setting-local-ai-on = Reguli fixe și IA locală
setting-local-ai-off = Doar reguli fixe, fără IA
setting-mail-check-on-request = Doar când apăs pe "Verifică mesajele"
setting-mail-check-every-6-hours = La deschidere și la fiecare 6 ore

send-button = Trimite către { $company }
read-all-checkbox = Am citit toată cererea.
nothing-sent = Nu a fost trimis nimic.

month-1 = ianuarie
month-2 = februarie
month-3 = martie
month-4 = aprilie
month-5 = mai
month-6 = iunie
month-7 = iulie
month-8 = august
month-9 = septembrie
month-10 = octombrie
month-11 = noiembrie
month-12 = decembrie
month-name-1 = ianuarie
month-name-2 = februarie
month-name-3 = martie
month-name-4 = aprilie
month-name-5 = mai
month-name-6 = iunie
month-name-7 = iulie
month-name-8 = august
month-name-9 = septembrie
month-name-10 = octombrie
month-name-11 = noiembrie
month-name-12 = decembrie
month-short-1 = ian
month-short-2 = feb
month-short-3 = mar
month-short-4 = apr
month-short-5 = mai
month-short-6 = iun
month-short-7 = iul
month-short-8 = aug
month-short-9 = sep
month-short-10 = oct
month-short-11 = nov
month-short-12 = dec
weekday-1 = luni
weekday-2 = marți
weekday-3 = miercuri
weekday-4 = joi
weekday-5 = vineri
weekday-6 = sâmbătă
weekday-7 = duminică
date-short = { $day } { $month }
date-medium = { $day } { $month } { $year }
date-long = { $weekday }, { $day } { $month } { $year }

nav-overview = Prezentare generală
nav-new = Cerere nouă
nav-companies = Companii
nav-details = Datele dumneavoastră
nav-settings = Setări
check-mail = Verifică mesajele
checked-at = Mesaje verificate ultima dată la { $time }
checked-never = Mesajele nu au fost încă verificate
check-mail-done = { $count ->
    [0] Niciun răspuns nou.
    [one] 1 răspuns nou.
    [few] { $count } răspunsuri noi.
   *[other] { $count } de răspunsuri noi.
}

overview-title = { $count ->
    [0] Nimic nu vă solicită astăzi
    [one] Un lucru vă solicită astăzi
    [few] { $count } lucruri vă solicită astăzi
   *[other] { $count } de lucruri vă solicită astăzi
}
todo-reply = { $company } a răspuns.
todo-reply-suggest = { $company } a răspuns. IA locală sugerează "{ $label }".
todo-reply-when = Răspuns din { $date }
todo-reply-action = Citiți răspunsul
todo-overdue = Termenul la { $company } a expirat la { $date }.
todo-overdue-when = Ultimul răspuns: { $label }, { $date }
todo-overdue-when-none = Niciun răspuns până acum
todo-overdue-action = Redactați o reamintire
todo-answer-action = Redactați răspunsul
todo-draft = Scrisoarea dumneavoastră către { $company } nu a fost trimisă.
todo-draft-when = Ciornă din { $date }
todo-draft-action = Verificați și trimiteți
home-action-view = Vezi
your-requests = Cererile dumneavoastră
count-open-done = Deschise { $open }   Încheiate { $done }
column-company = Companie
column-status = Stare
today-marker = azi
sub-sent = { $kind }, trimisă la { $date }
sub-draft = { $kind }, ciornă din { $date }
lane-not-sent = netrimisă încă
deadline-on = Termen { $date }
status-reply-waits = Răspunsul vă așteaptă
status-not-sent = Netrimisă
status-answered-on = la { $date }, { $who }
legend-running = Termen în curs
waiting-for-answer = Așteaptă răspunsul dvs.
legend-overdue = Termen depășit
legend-reply-confirmed = Răspuns, confirmat de dumneavoastră
legend-reply-waiting = Răspuns, vă așteaptă
no-requests = Nicio cerere încă. Redactați una la "Cerere nouă".

reply-title = Răspuns de la { $company }
reply-meta-from = De la
reply-meta-on = Data
reply-meta-subject = Subiect
label-heading = Etichetă
ai-suggests = IA locală sugerează
suggestion-basis = Pe baza propoziției marcate. Nu contează nimic până nu sunteți de acord.
accept-suggestion = Da, { $label }
classify-otherwise = Alegeți altă etichetă
confirm-label = Confirmați: { $label }
set-label = Setați această etichetă
marked-note = Propoziția marcată este cea pe care se sprijină eticheta.
quote-outside = Citatul nu se află în textul de mai sus; provine din subiect sau dintr-un antet: { $quote }
quote-removed-note = Propria dumneavoastră scrisoare, citată sub răspuns, este ascunsă.
hidden-text-note = Acest e-mail ascunde text pe care un program de poștă nu l-ar afișa. Nu a fost citit. Textul spune:
no-suggestion-note = Regulile fixe nu au găsit o propoziție clară. Vă rugăm să citiți răspunsul și să alegeți.
labels-fixed-note = Doar etichetele confirmate mută un termen sau închid o cerere. Etichetele formează o listă fixă; Setaright nu oferă sfaturi despre ce să faceți mai departe.
label-saved = Etichetă salvată.
back-to-overview = Prezentare generală

letter-not-sent = Netrimisă încă
letter-sent-on = Trimisă la { $date }
field-to = Către
field-from = De la
field-subject = Subiect
field-address-from = Adresa expeditorului
field-text = Textul scrisorii
letter-whole = Textul de mai sus este întregul mesaj. În textul scrisorii au fost completate doar numele dumneavoastră, adresa, compania, datele și detaliile pe care le-ați bifat; Setaright nu scrie și nu modifică propoziții.
letter-details-title = Aceste detalii intră în scrisoare
letter-details-always = Numele și adresa dumneavoastră actuală sunt întotdeauna incluse.
letter-details-minimal = Doar cât are nevoie compania ca să vă găsească. Ce nu bifați, nu află.
letter-details-none = Nu sunt salvate alte detalii. La “Datele dumneavoastră” puteți adăuga adrese de e-mail vechi și adrese anterioare.
letter-details-sender = adresa de la care se trimite această scrisoare
letter-details-updated = Scrisoarea s-a schimbat. Vă rugăm să o citiți din nou în întregime.
goes-via = Pleacă din căsuța dumneavoastră poștală { $account } ({ $host }).
goes-by-post = Această firmă nu are adresă de e-mail în registru, așa că scrisoarea pleacă prin poștă. Setaright o salvează ca PDF: tipăriți-o, semnați-o și trimiteți-o.
pdf-button = Salvează ca PDF pentru tipărire
pdf-saved = Salvată ca { $file }. Tipăriți-o, semnați-o și trimiteți-o, apoi notați ziua expedierii.
posted-title = Trimisă?
posted-intro = Termenul de o lună curge din ziua în care trimiteți scrisoarea.
posted-label = Trimisă la
posted-button = Notează ca trimisă
posted-done = Notat: trimisă la { $date }. Termenul curge din acea zi.
posted-date-bad = Indicați ziua în care ați trimis scrisoarea: nu în viitor și nu înainte de data scrisorii.
by-post-short = prin poștă (scrisoare de tipărit)
by-post-note = Nicio adresă de e-mail în registru: scrisoarea pleacă prin poștă. Setaright face din ea un PDF de tipărit.
keep-draft = Păstrează ca ciornă
must-tick = Bifați mai întâi căsuța: nu se trimite nimic dacă nu ați citit întreaga scrisoare.
letter-changed = Netrimisă: scrisoarea s-a schimbat după deschiderea acestui ecran. Citiți-o din nou.
letter-sent = Trimisă. Mesajul este înregistrat împreună cu cererea.

country-at = Austria
country-be = Belgia
country-bg = Bulgaria
country-cy = Cipru
country-cz = Cehia
country-de = Germania
country-dk = Danemarca
country-ee = Estonia
country-es = Spania
country-fi = Finlanda
country-fr = Franța
country-gr = Grecia
country-hr = Croația
country-hu = Ungaria
country-ie = Irlanda
country-it = Italia
country-lt = Lituania
country-lu = Luxemburg
country-lv = Letonia
country-mt = Malta
country-nl = Țările de Jos
country-pl = Polonia
country-pt = Portugalia
country-ro = România
country-se = Suedia
country-si = Slovenia
country-sk = Slovacia
country-is = Islanda
country-li = Liechtenstein
country-no = Norvegia
country-ch = Elveția
country-gb = Regatul Unit

setup-welcome = Bun venit la Setaright
setup-intro = Cu ajutorul lui, întrebați companiile ce date dețin despre dumneavoastră și le puteți cere ștergerea. Totul rămâne pe acest calculator.
setup-step-countries = Țări
setup-step-mailboxes = Căsuțe poștale
setup-step-details = Datele dumneavoastră
setup-step-ai = IA locală
setup-step-found = Găsirea companiilor (opțional)
language-menu = Limba
language-machine-short = tradus automat
language-machine-note = Această limbă a fost tradusă automat și nu a fost încă verificată de un vorbitor nativ.
countries-title = Unde aveți conturi sau contracte?
countries-intro = Mai întâi țara în care locuiți, apoi fiecare țară în care cumpărați, aveți un cont sau ați locuit.
country-add = Adăugați o țară …
country-home = acasă
directory-title = Directorul companiilor
directory-none = Încă nedescărcat. Datenanfragen.de publică adresele a circa 3.000 de companii pentru cereri privind protecția datelor, de reutilizat gratuit (CC0), circa 2 MB. Căutarea ulterioară nu spune niciunui server nimic.
directory-have-undated = { $count } companii pentru țările dumneavoastră ({ $total } în total).
directory-download = Descărcați directorul
directory-have = { $count } companii pentru țările dumneavoastră ({ $total } în total), la data de { $date }.
directory-local-note = Directorul rămâne pe acest calculator. Căutarea nu spune niciunui server ce companii vă interesează.
mailboxes-title = Căsuțele dumneavoastră poștale
mailboxes-intro = Adăugați fiecare căsuță pe care ați dat-o companiilor, inclusiv pe cele vechi. Răspunsurile sosesc acolo de unde ați scris.
mailboxes-reads-only = Setaright citește doar răspunsurile la cererile dumneavoastră și nu schimbă nimic: nu se șterge, nu se mută și nu se marchează nimic ca citit.
mailbox-add = Adăugați o căsuță poștală
mailbox-email = Adresă de e-mail
mailbox-password = Parolă sau parolă de aplicație
mailbox-password-note = Păstrată în depozitul de parole al acestui calculator, niciodată într-un fișier.
mailbox-connect = Conectare și verificare
mailbox-hand-only = Fără conexiune: trimit scrisorile din propriul program de poștă
mailbox-checked = Conectat. Citirea și trimiterea funcționează; nimic nu a fost schimbat în căsuța poștală.
mailbox-remove = Eliminați
mailbox-none = Nicio căsuță poștală încă.
mailbox-not-email = “{ $email }” nu este o adresă de e-mail.
mailbox-email-first = Scrieți mai întâi mai sus adresa de e-mail a căsuței, apoi apăsați din nou.
mailbox-exists = { $email } există deja.
mailbox-needs-name = Introduceți mai întâi numele dumneavoastră la “Datele dumneavoastră”; este expeditorul fiecărei scrisori.
how-password = parolă
how-browser = autentificare în browser
how-hand-only = fără conexiune: scrisorile sunt predate programului dumneavoastră de poștă
details-title = După ce vă pot recunoaște companiile?
details-intro = Companiile își caută datele după aceste detalii. O adresă de e-mail veche, pe care ați uitat-o, poate fi cheia unui întreg cont de client. Se păstrează doar aici; o scrisoare conține doar ce alegeți dumneavoastră.
kind-name = Nume
kind-email = Adrese de e-mail
kind-address = Adrese poștale
kind-phone = Numere de telefon
kind-birthdate = Data nașterii
detail-add = Adăugați
detail-note = Notă (opțional)
detail-remove = Eliminați
ai-title = Cum să fie etichetate răspunsurile?
ai-on-desc = Regulile fixe recunosc propoziții clare. Pentru restul, un model de limbaj de pe acest calculator citește răspunsul și sugerează o etichetă, împreună cu propoziția pe care se sprijină. Modelul (3 până la 5 GB) rămâne pe acest calculator și rulează doar cât citește un răspuns; nimic nu părăsește calculatorul.
ai-off-desc = Propozițiile clare sunt recunoscute; tot restul vă revine să citiți și să etichetați. Nu e nimic de descărcat.
setup-back = Înapoi
setup-next = Înainte
setup-finish = Încheiați configurarea
setup-later = Puteți schimba totul mai târziu în Setări.

new-title = Cerere nouă
new-intro = Cui doriți să scrieți?
search-company = Căutați o companie sau o marcă
search-none = Nicio firmă găsită. Încercați alt nume sau arătați și firme din alte țări.
search-hint = Se caută doar în directorul de pe acest calculator, pentru țările dumneavoastră.
want-title = Ce doriți?
want-access = Spuneți-mi ce aveți
want-access-desc = Ce date dețineți despre mine, de unde provin și în ce scop? (art. 15 RGPD)
want-erasure = Ștergeți-mi datele
want-erasure-desc = Ștergeți-mi datele. (art. 17 RGPD)
draft-button = Scrie cererea
no-email-in-record = Această firmă nu are în registru nici adresă de e-mail, nici adresă poștală; Setaright nu îi poate scrie.
need-mailbox = Adăugați mai întâi o căsuță poștală (Setări), ca scrisoarea să aibă un expeditor.
send-from = Trimite din
send-from-note = Scrisoarea pleacă din această căsuță, iar răspunsul revine tot acolo. Cel mai bine este căsuța cu adresa după care vă știe compania.

history-title = Istoric
history-sent = { $kind } trimisă
history-reply = Răspuns: { $label }
history-due = Termen
history-today = Azi
how-computed = Cum s-a calculat

companies-title = Companii
companies-count = { $count } companii în directorul de pe acest calculator.
update-check = Căutați o versiune nouă
update-current = Aveți versiunea curentă. Nu s-a descărcat nimic.
update-new = Versiune nouă din { $date }: { $added } noi, { $changed } modificate, { $removed } eliminate.
update-apply = Preluați versiunea nouă
update-applied = Directorul a fost actualizat. Corecțiile dumneavoastră au fost păstrate.

found-title = Găsirea companiilor în căsuțele dumneavoastră poștale
found-intro = Setaright poate căuta care dintre companiile din director v-au scris. Se citesc doar expeditorul și data fiecărui mesaj din inbox: fără subiect, fără text, fără atașamente. Nu se schimbă nimic, iar rezultatul rămâne pe acest calculator până îl ștergeți.
found-scan = Citiți expeditorii și datele
found-scan-again = Citiți din nou
found-scanning = Se citesc expeditorii …
found-summary = La { $date } au fost citiți expeditorul și data pentru { $messages ->
        [one] un mesaj
        [few] { $messages } mesaje
       *[other] { $messages } de mesaje
    } din { $mailboxes ->
        [one] o căsuță poștală
        [few] { $mailboxes } căsuțe poștale
       *[other] { $mailboxes } de căsuțe poștale
    }. { $companies ->
        [0] Nicio companie din director nu se află printre ele.
        [one] Printre ele se află o companie din director.
        [few] Printre ele se află { $companies } companii din director.
       *[other] Printre ele se află { $companies } de companii din director.
    }
found-col-company = Companie
found-col-wrote-to = A scris către
found-col-last = Ultimul mesaj
found-already = Cerere existentă
found-no-email = Nicio adresă de e-mail înregistrată
found-more = … arată mai multe
found-not-preticked = Nimic nu este bifat dinainte: dumneavoastră decideți ce companie primește o cerere.
found-nothing-sent-title = Aici nu se trimite nimic.
found-nothing-sent = Încă nu se trimite nimic. Verificați fiecare cerere înainte de trimitere.
found-draft-button = Creați ciorne
found-none-ticked = Bifați cel puțin o companie.
found-not-in-result = “{ $slug }” nu se află în rezultat.
found-drafted = { $count ->
        [0] Nicio ciornă creată.
        [one] O ciornă creată.
        [few] { $count } ciorne create.
       *[other] { $count } de ciorne create.
    } Nu s-a trimis nimic; ciornele sunt în prezentarea generală.
found-skipped-no-email = Nici e-mail, nici adresă poștală în registru, deci fără ciornă: { $names }
found-skipped-already = Ați întrebat deja, deci nicio ciornă: { $names }
found-clear = Ștergeți rezultatul
found-cleared = Rezultat șters.
found-empty = Nu a fost găsită nicio companie din director.
found-need-mailbox = Pentru aceasta este nevoie de o căsuță poștală cu conexiune. Setaright nu poate citi căsuțe poștale fără conexiune.
found-need-directory = Încărcați mai întâi directorul companiilor (pasul “Țări” sau la “Companii”).

settings-title = Setări
settings-language = Limba
settings-countries = Țări
settings-ai = Etichetarea răspunsurilor
settings-mail-check = Mesaje noi
settings-updates = Actualizări
update-this-version = Acesta este Setaright { $version }.
update-check-now = Verifică acum
setting-update-check-on-request = Doar când apăs „Verifică acum”
setting-update-check-weekly = O dată pe săptămână, la deschiderea aplicației
update-privacy = Setaright cere de la GitHub doar numărul celei mai noi versiuni. Nu se trimite nimic despre dumneavoastră sau cererile dumneavoastră și nimic nu se descarcă sau se instalează singur.
update-newest = Aveți cea mai nouă versiune ({ $version }).
update-available = A apărut versiunea { $version } (aveți { $current }). Descărcați-o de pe GitHub și instalați-o în locul acesteia; cererile și setările dumneavoastră rămân pe acest calculator.
update-open-page = Deschide pagina de descărcare
update-failed = GitHub nu a putut fi accesat. Verificați conexiunea la internet și încercați din nou.
settings-saved = Salvat.

rule-one_month_from_receipt = O lună de la ziua în care a sosit cererea (art. 12 alin. (3) RGPD).
rule-moved_to_next_working_day = Ultima zi a căzut într-un weekend sau într-o sărbătoare, așa că se mută în următoarea zi lucrătoare.
rule-unconfirmed_replies_ignored = Răspunsurile pe care nu le-ați confirmat nu sunt luate în calcul.
rule-acknowledgement_does_not_move_the_date = O confirmare de primire nu mută data.
rule-closed_by_reply = Un răspuns confirmat de dumneavoastră închide cererea.
rule-overdue = Ultima zi a trecut fără un răspuns care să închidă cererea.
rule-extension_notice_within_first_month_three_months_total = Compania a cerut mai mult timp în prima lună: trei luni în total.
rule-extension_notice_after_first_month_not_applied = Compania a cerut mai mult timp după încheierea primei luni; aceasta nu se aplică.
rule-extension_reasons_not_checked = Nu se verifică dacă motivele pentru mai mult timp sunt întemeiate.
rule-id_requested_period_not_running = Compania a cerut dovada identității; nu se numără nicio dată până o furnizați.
rule-id_requested_new_month_from_proof = O lună nouă întreagă se numără de la ziua în care ați furnizat dovada identității.
rule-id_request_effect_on_period_is_unsettled = Cum influențează solicitarea unui act de identitate termenul nu este stabilit în drept; Setaright adoptă interpretarea prudentă.
rule-clarification_waiting_for_your_answer = Compania așteaptă răspunsul dumneavoastră. Termenul afișat presupune că ceasul continuă să meargă; dacă o întrebare înapoi îl suspendă nu este stabilit.
rule-clarification_date_shown_both_ways = Nu este stabilit în lege dacă o întrebare înapoi a oprit ceasul, de aceea sunt afișate ambele date: prima dacă ceasul a continuat să meargă, a doua dacă a stat pe loc până ați răspuns. Cererea este considerată depășită abia după data mai târzie.
history-due-paused = Termen dacă ceasul s-a oprit
rule-clarification_requested_effect_on_period_not_modelled = O întrebare de clarificare poate influența termenul; Setaright nu ține cont de aceasta.

note-webform = Înregistrarea spune că firma primește cereri prin formularul ei web.
note-webform-at = Înregistrarea spune că firma primește cereri prin formularul ei web: { $url }
note-other-medium = Înregistrarea spune că firma dorește cereri prin { $medium }, nu prin e-mail.
medium-letter = scrisoare
medium-fax = fax
note-id-document = Înregistrarea spune că această companie cere un act de identitate la fiecare cerere.
note-wants = Înregistrarea enumeră ce are nevoie compania pentru a vă identifica: { $list }.
note-optional = { $item } (opțional)
note-special-text = Înregistrarea numește un text special de cerere al proiectului Datenanfragen.de ({ $names }). Setaright nu are acel text; scrisoarea este cea generală, care citează RGPD.
note-comment = Comentariu în înregistrare: { $comment }
note-scraped = Calitatea înregistrării: colectată de o mașină, necontrolată de o persoană.
note-imported = Calitatea înregistrării: preluată dintr-un alt set de date.
note-from-list = Din lista: { $source }. Neverificat de Setaright.

address-from-directory = directorul companiilor, înregistrarea “{ $slug }”
address-from-directory-source = directorul companiilor, înregistrarea “{ $slug }” ({ $source })
address-from-typed = introdusă de dumneavoastră
address-from-request = adresa la care a fost trimisă cererea
address-from-reply = expeditorul răspunsului nr. { $number }

text-built-in = Text încorporat, { $kind }, { $language }
text-own = Textul dumneavoastră, { $kind }, { $language }
text-edited = { $name }, modificat de dumneavoastră
letter-language-de = germană
letter-language-en = engleză
letter-language-cs = cehă
letter-language-el = greacă
letter-language-es = spaniolă
letter-language-fr = franceză
letter-language-hr = croată
letter-language-it = italiană
letter-language-nl = neerlandeză
letter-language-pt = portugheză
letter-language-ro = română
letter-language-sv = suedeză

mail-problem-unreachable = Serverul nu a putut fi contactat. Sunt corecte numele serverului și portul, iar calculatorul este conectat la internet?
mail-problem-tls = Conexiunea criptată nu a putut fi stabilită.
mail-problem-login = Furnizorul a refuzat autentificarea: parolă greșită, IMAP dezactivat sau este necesară o parolă de aplicație.
mail-problem-sending = Citirea funcționează, dar serverul pentru trimitere a refuzat autentificarea.
mail-problem-no-password = Nu există nicio parolă pentru această căsuță în depozitul de parole. Eliminați căsuța poștală și adăugați-o din nou.
mail-problem-no-store = Pe acest calculator nu este disponibil niciun depozit de parole (pe Linux, de exemplu GNOME Keyring sau KWallet). Fără el, Setaright nu poate nici păstra, nici citi o parolă sau o cheie de autentificare.
mail-problem-other = Verificarea căsuței poștale a eșuat.
mail-problem-detail = Detaliu tehnic: { $detail }
provider-unknown = Setaright nu cunoaște numele serverelor acestui furnizor. Introduceți-le la “IMAP / SMTP”.

provider-hint-gmx = Activați mai întâi accesul POP3/IMAP în setările GMX. GMX îl dezactivează din nou după o perioadă lungă de neutilizare.
provider-hint-webde = Activați mai întâi accesul POP3/IMAP în setările WEB.DE. WEB.DE îl dezactivează din nou după o perioadă lungă de neutilizare.
provider-hint-gmail = IMAP este întotdeauna activ. Autentificarea cu parolă necesită verificare în doi pași și o parolă de aplicație; Google spune că parolele de aplicație nu sunt recomandate.
provider-hint-icloud = Creați o parolă specifică aplicației pentru contul Apple și folosiți-o aici.
provider-hint-t-online = Programele de poștă au nevoie de “Passwort für E-Mail-Programme” separată, setată în centrul pentru clienți Telekom.
provider-hint-mailbox = Numele de utilizator este adresa principală. Cu autentificare în doi factori este necesară o parolă de aplicație.
provider-hint-posteo = Numele de utilizator este adresa Posteo completă. Creați o parolă de aplicație și folosiți-o pentru ambele servere.
provider-hint-microsoft = Microsoft nu mai acceptă parole de la programele de poștă (din 16 septembrie 2024). Folosiți “Autentificare în browser”: vă autentificați pe pagina proprie Microsoft. Mai întâi, în Outlook.com, activați Setări, Mail, Redirecționare și IMAP, “Permiteți dispozitivelor și aplicațiilor să utilizeze IMAP”.
provider-hint-yahoo = Creați o parolă de aplicație în setările de securitate ale contului Yahoo sau AOL și folosiți-o aici.
provider-hint-orange = Se pare că: activați accesul POP/IMAP în setările de securitate ale contului (poate fi nevoie de rețeaua Livebox de acasă) și creați parola pentru programele de poștă ale terților.
provider-hint-libero = Cu autentificare în doi pași, Libero necesită o parolă specifică aplicației (“Password Sicura specifica per app”). Se pare că IMAP poate fi limitat la conturile gratuite.
provider-hint-wp = Se pare că: activați IMAP la Opcje > IMAP/POP; cu autentificare în doi pași folosiți parola pentru programele de poștă.
provider-hint-onet = Se pare că: activați IMAP la Ustawienia > Konto; cu autentificare în doi pași folosiți o parolă de aplicație.
provider-hint-interia = Se pare că: setați “korzystam z programu pocztowego” pe TAK. Autentificarea în doi pași blochează, se pare, complet programele de poștă.
provider-hint-seznam = Cu autentificare în doi pași, Seznam necesită o parolă de acces separată pentru programele de poștă. Autentificarea în browser există la Seznam, dar nu este încă în Setaright.
provider-hint-tuta = Tuta nu lasă niciun program de poștă să acceseze căsuța. Alegeți “Fără conexiune”: Setaright pregătește fiecare scrisoare, iar dumneavoastră o trimiteți din Tuta.
provider-hint-proton = Proton permite accesul programelor de poștă doar prin Proton Bridge, în planurile plătite. Fără el, alegeți “Fără conexiune”.

problem-other = Nu a funcționat.
problem-detail-not-yours = Acest detaliu nu vă aparține sau oricum este în fiecare scrisoare.
problem-already-sent = Această scrisoare a fost deja trimisă și nu mai poate fi modificată.
problem-saved-for-mail-program = Această scrisoare a fost salvată pentru programul dumneavoastră de poștă și nu mai poate fi modificată. Faceți o ciornă nouă.
problem-details-requests-only = Detaliile pot fi alese doar pentru cererile de acces și de ștergere.
problem-draft-edited = Această scrisoare nu mai corespunde textului ei: a fost editată sau, între timp, s-au schimbat textul ori datele dumneavoastră. Faceți o ciornă nouă pentru a alege detalii.
problem-answer-gap = Scrisoarea are încă spațiul marcat. Scrieți mai întâi acolo răspunsul dvs.; apoi poate fi trimisă.
problem-no-details-place = Textul scrisorii dumneavoastră nu are loc pentru alte detalii. Puneți { "{{details}}" } pe un rând separat, acolo unde îi este locul.
problem-letter-needs-name = Scrisoarea are nevoie de numele dumneavoastră. Adăugați-l la “Datele dumneavoastră”.
problem-letter-needs-address = Scrisoarea are nevoie de adresa dumneavoastră poștală. Adăugați-o la “Datele dumneavoastră”.
problem-letter-needs-company = Scrisoarea are nevoie de numele companiei.
problem-empty = Vă rugăm să scrieți mai întâi ceva.
problem-detail-kind = Setaright nu cunoaște acest tip de detaliu.
problem-not-email = “{ $value }” nu este o adresă de e-mail.
problem-detail-exists = “{ $value }” există deja.
problem-directory-empty = Directorul companiilor este gol. Încărcați-l la “Companii”.
problem-record-no-email = Registrul nu are nici e-mail, nici adresă poștală pentru { $company }; Setaright nu îi poate scrie. Nu s-a redactat nimic.
problem-publisher-http = Datenanfragen.de a răspuns cu eroarea HTTP { $code }. Nu s-a schimbat nimic.
problem-directory-shrank = Versiunea nouă are doar { $new } companii, față de { $now } acum. Pare defectă, deci nu s-a schimbat nimic.
problem-directory-unreadable = Directorul publicat nu a putut fi citit. Nu s-a schimbat nimic.
problem-not-overdue = Această cerere nu are încă termenul depășit. O reamintire se oferă după expirarea termenului.
problem-no-connection = Căsuța poștală { $account } nu are conexiune; Setaright nu poate trimite din ea. Trimiteți scrisoarea din propriul program de poștă.
directory-problem = Directorul nu a putut fi încărcat. Este calculatorul conectat la internet?

ai-read = { $count ->
        [one] IA locală a citit un răspuns pe care regulile fixe l-au lăsat deschis.
        [few] IA locală a citit { $count } răspunsuri pe care regulile fixe le-au lăsat deschise.
       *[other] IA locală a citit { $count } de răspunsuri pe care regulile fixe le-au lăsat deschise.
    } Sugestiile ei contează doar după ce le acceptați.
ai-no-model = IA locală este activată, dar nu este configurat niciun model (Setări). Ce au lăsat deschis regulile fixe vă așteaptă fără sugestie.
ai-not-started = IA locală nu a putut fi pornită. Ce au lăsat deschis regulile fixe vă așteaptă fără sugestie.
ai-model-ready = Model: { $file } ({ $size } GB), pe acest calculator. Este pornit doar când un răspuns are nevoie de el și oprit după aceea.
ai-model-missing = Niciun model configurat încă. Descărcați unul cu un clic sau introduceți calea către un fișier de model (.gguf).
ai-no-runner = Programul llama.cpp (“llama-server”) nu a fost găsit pe acest calculator.
ai-engine-packed = Program IA: llama.cpp { $version }, inclus în aplicație.
ai-engine-other = Program IA: llama.cpp { $version }, din { $path }.
ai-model-no-file = Nu există niciun fișier la { $path }.
ai-model-path = Fișier model (.gguf)
ai-model-save = Salvați

letter-record-notes = Ce spune directorul companiilor
letter-record-notes-hint = Doar pentru informarea dumneavoastră: Setaright nu schimbă nimic în scrisoare din această cauză.

mailbox-checked-ispdb = Conectat. Citirea și trimiterea funcționează; nimic nu a fost schimbat în căsuța poștală. Setările serverului provin din baza de date Thunderbird ({ $provider }); autentificarea de adineauri le-a confirmat.
mailbox-ispdb-unchecked = Setările serverului provin din baza de date Thunderbird ({ $provider }) și nu au fost verificate de Setaright. Puteți introduce altele la “IMAP / SMTP”.

signin-button = Autentificare în browser
signin-microsoft = Conectare cu Outlook.com / Hotmail
signin-google = Conectare cu Gmail
signin-no-address = Furnizorul nu a spus cu ce adresă v-ați conectat. Nu s-a salvat nimic. Scrieți adresa mai sus și conectați-vă din nou.
signin-other-address = V-ați conectat ca { $signed }, dar mai sus ați scris { $typed }. Nu s-a salvat nimic. Goliți câmpul sau scrieți adresa cu care v-ați conectat.
signin-waiting = Se așteaptă autentificarea în browser …
signin-note = Pentru Outlook.com, Hotmail, Live și Gmail: vă autentificați pe pagina proprie a furnizorului. Setaright nu vă vede niciodată parola; depozitul de parole păstrează doar o cheie de autentificare, pe care o puteți retrage oricând la furnizor.
signin-not-offered = Setaright nu oferă autentificare în browser pentru { $email }. Folosiți o parolă sau o parolă de aplicație.
signin-not-registered = Autentificarea cu { $provider } va fi disponibilă după ce Setaright va fi înregistrat acolo ca aplicație. Până atunci alegeți “Fără conexiune” și trimiteți scrisorile din propriul program de poștă.
signin-failed = Autentificarea în browser nu a funcționat. Nu s-a salvat nimic.
signin-no-refresh = Furnizorul nu a dat o cheie de autentificare durabilă. Nu s-a salvat nimic.
mailbox-signed-in = Autentificat ({ $provider }). Citirea și trimiterea funcționează; nimic nu a fost schimbat în căsuța poștală. Setaright nu v-a văzut niciodată parola.
problem-signin-timeout = Autentificarea în browser nu a fost încheiată în 5 minute. Nu s-a salvat nimic.
problem-signin-mismatch = Răspunsul din browser nu aparținea acestei autentificări. Nu s-a salvat nimic.
problem-signin-refused = Furnizorul a refuzat autentificarea ({ $code }). Nu s-a salvat nimic.

ai-download = Descărcați modelul: { $name } ({ $size } GB)
ai-download-licence = Gemma 4 de la Google DeepMind, Apache License 2.0. Se descarcă doar când faceți clic, direct de la Hugging Face, și este verificat înainte de utilizare. Hugging Face vede doar adresa acestui calculator.
ai-download-progress = { $done } din { $total } GB descărcați
ai-download-cancel = Oprire
ai-download-cancelled = Oprit. Următorul clic continuă de unde s-a oprit.
ai-download-done = Modelul a fost descărcat și verificat. IA locală este gata.
ai-download-failed = Modelul nu a putut fi descărcat.
ai-download-running = Un model este deja în curs de descărcare.
ai-model-delete = Ștergeți fișierul modelului ({ $size } GB)
ai-model-deleted = Fișierul modelului a fost șters.

letter-edit = Modificați textul
letter-edit-save = Salvați modificările
letter-edit-cancel = Anulare
letter-edit-note = Modificați doar această scrisoare; textul încorporat rămâne cum este. După aceea citiți din nou întreaga scrisoare, înainte ca ea să poată fi trimisă.
letter-edit-subject = Subiect
letter-edited = Scrisoarea a fost modificată. Vă rugăm să o citiți din nou în întregime.
problem-subject-empty = Scrisoarea are nevoie de un subiect.
problem-body-empty = Scrisoarea are nevoie de un text sub subiect.
problem-placeholder = Scrisoarea mai conține substituenți cu {"{{"}. Scrieți detaliile.
problem-too-long = Scrisoarea este prea lungă.

settings-letter-texts = Texte de scrisori
own-texts-intro = Puteți înlocui fiecare text de scrisoare încorporat cu al dumneavoastră. Este folosit pentru toate scrisorile noi de acel fel; scrisorile deja redactate rămân cum sunt. Setaright completează substituenții când redactează o scrisoare.
own-text-tag = text propriu
built-in-text-tag = încorporat
own-text-edit = Editați
own-text-placeholders = Substituenți pe care această scrisoare îi poate completa:
own-text-save = Salvați ca text propriu
own-text-reset-button = Folosiți din nou textul încorporat
own-text-saved = Text propriu salvat. Scrisorile noi de acest fel îl folosesc.
own-text-reset = Se folosește din nou textul încorporat.
own-text-note-name = Notă: textul nu folosește {"{{name}}"}, deci nu spune cine sunteți.
own-text-note-details = Notă: textul nu folosește {"{{details}}"}; detaliile alese pentru o scrisoare (de exemplu o adresă de e-mail veche) nu pot fi incluse.
own-text-note-request-date = Notă: reamintirea nu folosește {"{{request_date}}"}, deci nu spune la ce cerere se referă.
problem-unclosed = Textul are un {"{{"} fără {"}}"} de închidere.
problem-unknown-placeholder = { $name } nu este un substituent pe care această scrisoare îl poate completa.
check-mail-running = Căsuțele poștale sunt citite chiar acum. Încercați din nou într-un moment.

recovery-title = Cheia dumneavoastră de recuperare
recovery-intro = Datele dumneavoastră din Setaright sunt criptate. Cheia este păstrată în depozitul de parole al acestui calculator; nu aveți nimic de tastat. Scrieți aceste 24 de cuvinte pe hârtie și păstrați-le în siguranță: doar cu ele pot fi deschise din nou datele dumneavoastră dacă depozitul de parole se pierde sau treceți pe alt calculator.
recovery-warning = Fără depozitul de parole și fără aceste cuvinte, datele dumneavoastră nu mai pot fi citite. Nimeni nu le poate restabili atunci, nici măcar noi. Originalele scrisorilor și răspunsurilor rămân în căsuța dumneavoastră poștală.
recovery-confirm-check = Am notat cele 24 de cuvinte.
recovery-continue = Continuați
restore-title = Deblocați datele dumneavoastră
restore-intro = Datele dumneavoastră sunt criptate, dar cheia lor nu se află în depozitul de parole al acestui calculator, de exemplu după trecerea pe alt calculator. Introduceți cele 24 de cuvinte, separate prin spații.
restore-button = Deblocați
restore-done = Deblocat. Cheia este din nou în depozitul de parole al acestui calculator.
problem-recovery-invalid = Acestea nu sunt 24 de cuvinte de recuperare valide. Verificați fiecare cuvânt.
problem-recovery-wrong = Aceste cuvinte nu deschid aceste date. Aparțin unei alte configurări?

reply-delete = Ștergeți acest răspuns
reply-delete-confirm = Îl ștergeți? Setaright uită acest răspuns și eticheta lui. Originalul rămâne în căsuța dumneavoastră poștală.
reply-delete-yes = Da, ștergeți
reply-delete-no = Anulare
reply-deleted = Răspuns șters. Originalul este încă în căsuța dumneavoastră poștală.
settings-stored-replies = Răspunsuri stocate
replies-delete-all = Ștergeți toate răspunsurile stocate
replies-delete-all-confirm = Le ștergeți pe toate? Setaright uită fiecare răspuns și eticheta lui; cererile, scrisorile și termenele dumneavoastră rămân. Originalele rămân în căsuțele dumneavoastră poștale.
replies-deleted-all = { $count ->
        [0] Nu era stocat niciun răspuns.
        [one] Un răspuns șters.
        [few] { $count } răspunsuri șterse.
       *[other] { $count } de răspunsuri șterse.
    } Originalele sunt încă în căsuțele dumneavoastră poștale.
replies-keep-note = Setaright nu șterge nimic de la sine. Răspunsurile rămân stocate până când le ștergeți.
search-all-countries = Afișați și companiile din alte țări

label-undeliverable = Nelivrat
label-undeliverable-desc = Un server de poștă raportează că cererea nu a putut fi livrată. Este posibil ca compania să nu o fi primit niciodată.
label-portal_requested = Trimite la un formular sau portal
label-portal_requested-desc = Compania cere ca cererea să fie făcută printr-un formular web, un portal sau alt canal.
rule-undeliverable_period_not_running = Cererea nu a fost livrată: niciun termen nu curge până o trimiteți din nou.
rule-portal_requested_does_not_move_the_date = Trimiterea la un formular sau portal nu schimbă termenul.
status-undeliverable = Nelivrat
extra-title = Mai multe liste de companii
extra-intro = Liste de contacte pentru protecția datelor din alte țări, din surse publice. O listă se descarcă numai când faceți clic, direct de acolo unde este publicată, și rămâne pe acest computer. Setaright nu i-a verificat intrările; când directorul principal conține compania, se folosește intrarea lui.
extra-cnil-name = Franța: organizații cu un responsabil cu protecția datelor (CNIL)
extra-cnil-about = Aproximativ 34 MB. Se păstrează doar adresele unei funcții, precum dpo@; adresele care ar putea indica o persoană și numerele de telefon sunt omise.
extra-mddr-name = Țările de Jos: My Data Done Right
extra-mddr-about = Aproximativ 2 MB, preluați în părți mici. Parțial depășit.
extra-load = Descărcați
extra-reload = Descărcați din nou
extra-remove = Eliminați
extra-loading = Se descarcă … poate dura un minut.
extra-have = Organizații: { $count }. Sursa: { $source }
extra-loaded = Gata. Organizații preluate: { $count }.
extra-removed = Lista a fost eliminată de pe acest computer.
notices-title = Note privind sursele deschise
notices-intro = Setaright este construit cu software open source și folosește date deschise. Iată numele și licențele lor.
notices-show = Afișează
rule-three_months_dsg_ekd = Trei luni de la data primirii cererii (§ 16 alin. (3) DSG-EKD, legea bisericească privind protecția datelor).
rule-extension_not_applied_dsg_ekd = Prelungirea conform legii bisericești nu este calculată: data rămâne neschimbată.
extra-maybe-newer = data.gouv.fr actualizează această listă în fiecare lună; poate exista o versiune mai nouă. Descărcați-o din nou pentru a o obține.
about-title = Despre Setaright
about-free = Setaright este gratuit și open source. Dacă vă ajută, puteți susține munca la el.
about-support = Susțineți proiectul

## Redesigned screens.
nav-home = Acasă
ask-company = + Întreabă o firmă
ask-by-name = Caută o firmă după nume
ask-title = Întreabă o firmă
ask-intro = Căutați după nume sau
back-home = ← Acasă
choose-address = Alegeți o adresă
connect-title = Ce firme au datele dumneavoastră?
connect-intro = Conectați căsuța de e-mail pe care o folosiți pentru cumpărături și conturi. Setaright arată firmele care vă scriu. Dumneavoastră alegeți cine primește o cerere.
connect-privacy = Se citesc doar expeditorul și data fiecărui mesaj, niciodată textul. Totul rămâne pe acest calculator. La Outlook.com și Gmail vă conectați pe pagina lor; Setaright nu vă vede niciodată parola.
connect-skip = Omite: aleg firmele după nume
country-home-question = Unde locuiți?
country-others = Alte țări în care cumpărați sau aveți conturi
find-in-mailbox = alegeți dintre firmele din căsuța dumneavoastră
found-heading = Firme care vă scriu: { $count }
found-scanning-note = Doar expeditori și date. Durează cam un minut.
found-show-all = Arată încă: { $count }
found-tick = Bifați firmele pe care vreți să le întrebați. Încă nu se trimite nimic.
found-wrote = ultima dată la { $date } · mesaje: { $count }
goes-to = Merge la { $address }
helper-title = Asistent pentru răspunsuri
helper-use = Folosește asistentul pentru răspunsuri
helper-settings-intro = Asistentul citește răspunsurile firmelor pe acest calculator și sugerează ce înseamnă. Confirmați întotdeauna dumneavoastră. Niciun e-mail nu părăsește acest calculator.
helper-offer-title = A sosit primul răspuns
helper-offer-text = Un asistent poate citi răspunsurile firmelor și vă poate spune ce înseamnă. Rulează pe acest calculator, deci niciun e-mail nu îl părăsește. O descărcare de circa 3 GB.
helper-by-hand = Sortez singur
helper-download = Descarcă asistentul
helper-downloading = Se descarcă asistentul pentru răspunsuri …
home-empty-title = Încă nicio cerere
home-empty-intro = Găsiți firmele care vă scriu sau întrebați una după nume.
home-tab-all = Toate
home-tab-needs = Vă așteaptă
home-tab-wait = În așteptare
home-tab-done = Gata
later = Mai târziu
letter-included = Ce se include
looks-like = Pare să fie
something-else = Nu, e altceva
what-does-it-say = Ce spune acest răspuns?
mailbox-other = Altă căsuță (Yahoo, RDS …)
no-email-has-post = Nu este înregistrată nicio adresă de e-mail. Scrieți una sau trimiteți o scrisoare prin poștă.
no-reply-warning = Pare o adresă no-reply. Poate nimeni nu va citi ce trimiteți acolo.
prepare-requests = Pregătește cereri: { $count }
privacy-policy-tip = Sfat: politica de confidențialitate a firmei indică de obicei adresa corectă.
request-kept = Păstrată ca ciornă. O găsiți la Acasă.
request-n-of = Cererea { $n } din { $total }
request-skip = Omite
search-label = Numele firmei
sender-choice = { $address } · mesaje: { $count }
senders-found = Găsite în căsuța dumneavoastră. Alegeți una:
settings-more = Mai mult
setup-step-of = Pasul { $step } din { $steps }
typed-example = de ex. privacy@firma.example
typed-label = Trimite cererea la această adresă de e-mail
welcome-title = Luați-vă datele înapoi
welcome-intro = Setaright întreabă firmele ce știu despre dumneavoastră sau le cere să șteargă datele, și urmărește răspunsurile. Rulează doar pe acest calculator.
who-title = Cine întreabă?
who-intro = Firmele au nevoie de numele și adresa dumneavoastră ca să vă găsească. Le scrieți o dată; rămân pe acest calculator.
who-name = Nume complet
who-street = Strada și numărul
who-postcode = Cod poștal
who-town = Localitate
who-needed = Completați numele, strada și localitatea.
who-continue = Arată cererile
who-optional = Opțional: ajutați firmele să vă găsească
who-optional-note = Acestea intră în fiecare cerere nouă, pentru ca firma să găsească și înregistrări mai vechi. Le puteți debifa la orice cerere.
who-former = O adresă anterioară
who-former-example = de ex. Str. Veche 5, 010011 București
who-former-note = adresă anterioară
who-other = Altă adresă de e-mail folosită
who-other-example = de ex. ana1987@yahoo.ro
write-by-post = Mai bine o scrisoare prin poștă
write-to-address = Scrie o cerere la această adresă
who-now = Numele și adresa dumneavoastră actuală
who-save = Salvează și verifică cererile
who-missing = Completați acest câmp.
who-email-bad = Aceasta nu este o adresă de e-mail.
who-remove = Elimină
who-other-addresses = Adrese anterioare
who-add-address = Adaugă o adresă anterioară
who-other-emails = Alte adrese de e-mail folosite
who-add-email = Adaugă o adresă de e-mail
home-find-button = Găsește companiile din căsuța mea
draft-delete = Șterge această cerere
draft-delete-confirm = Faceți clic din nou pentru a șterge
draft-delete-note = Nu a fost trimisă niciodată, deci compania nu află nimic.
draft-deleted = Cerere ștearsă.
draft-delete-sent = O cerere trimisă rămâne înregistrată și nu poate fi ștearsă.
address-from-directory-short = Din directorul { $source }
request-next-running = Compania are timp să răspundă până la { $date }. Când sosește răspunsul, Setaright îl arată aici.
request-next-reply = A sosit un răspuns. Citiți-l și confirmați ce spune.
request-next-overdue = Termenul a expirat fără un răspuns complet. Pasul obișnuit este o reamintire.
request-next-waiting = Compania are nevoie de ceva de la dvs. înainte să răspundă. Citiți ultimul ei răspuns.
request-next-question = Compania v-a pus o întrebare. Redactați răspunsul, scrieți-l în spațiul marcat, verificați-l și trimiteți-l. Până când răspundeți, Setaright nu poate ști dacă ceasul companiei merge.
request-next-closed = Această cerere este închisă. Nu mai este nimic de făcut.
reply-to-request = Vezi cererea
provider-guide-title = Înainte să conectați { $provider }
provider-guide-empty = Scrieți mai sus adresa de e-mail, iar Setaright vă arată ce trebuie activat mai întâi la furnizor.
provider-steps-gmx =
    Conectați-vă pe un computer la gmx.net. Faceți clic pe cercul cu inițialele dvs., apoi pe „E-Mail-Einstellungen”.
    La „E-Mail empfangen”, deschideți „POP3/IMAP” și activați „POP3- und IMAP-Zugriff erlauben”.
    Cu autentificare în doi pași: la „Account verwalten”, „Login & Sicherheit”, „App-Passwörter” creați o parolă de aplicație și scrieți-o mai jos în locul parolei GMX.
    GMX dezactivează acest acces după mult timp de nefolosire. Dacă Setaright nu se mai poate conecta, activați-l din nou.
provider-steps-webde =
    Conectați-vă pe un computer la web.de. Faceți clic pe cercul cu inițialele dvs., apoi pe „E-Mail-Einstellungen”.
    La „E-Mail empfangen”, deschideți „POP3/IMAP” și activați „POP3- und IMAP-Zugriff erlauben”.
    Cu autentificare în doi pași: la „Account verwalten”, „Login & Sicherheit”, „App-Passwörter” creați o parolă de aplicație și scrieți-o mai jos în locul parolei WEB.DE.
    WEB.DE dezactivează acest acces după mult timp de nefolosire. Dacă Setaright nu se mai poate conecta, activați-l din nou.
provider-steps-gmail =
    Cel mai simplu: folosiți butonul Gmail de mai sus. Atunci nu e nevoie de parolă aici.
    Pentru o parolă: activați verificarea în doi pași în contul Google.
    Creați o parolă de aplicație la myaccount.google.com/apppasswords și scrieți-o mai jos.
provider-steps-icloud =
    Conectați-vă la account.apple.com. Autentificarea cu doi factori trebuie să fie activă.
    La „Sign-In and Security”, alegeți „App-Specific Passwords” și creați una.
    Scrieți această parolă mai jos, nu parola contului Apple.
provider-steps-mailbox =
    În mailbox.org, faceți clic pe rotița dințată, apoi „Alle Einstellungen”, „Sicherheit”, „E-Mail-App-Passwörter”.
    Creați o parolă pentru IMAP și SMTP și scrieți-o mai jos. Cu autentificare în doi pași este obligatorie; altfel merge și parola obișnuită.
provider-steps-t-online =
    Conectați-vă la Telekom Kundencenter. Deschideți „Profil verwalten”, „Login-Daten”, „Weitere Passwörter”.
    Setați acolo „Passwort für E-Mail-Programme”. Nu ar trebui să fie aceeași cu parola de conectare Telekom. Scrieți-o mai jos.
    Din străinătate, Telekom permite trimiterea și primirea poștei doar în propria aplicație Mail sau în E-Mail Center, așa că Setaright s-ar putea să nu se conecteze în călătorii.
provider-steps-posteo =
    În webmail-ul Posteo deschideți setările, apoi „My account”, „Password and security”.
    La „App passwords” creați una și confirmați cu parola Posteo. Copiați-o imediat: Posteo o arată o singură dată.
    Scrieți-o mai jos. Dacă „protecția suplimentară a contului de e-mail” („additional email account protection”) este activă, aveți nevoie de ea; altfel funcționează și parola Posteo obișnuită.
provider-steps-yahoo =
    Deschideți pagina de securitate a contului Yahoo: login.yahoo.com/account/security.
    La „External connections”, alegeți „Create app password”, dați-i un nume și generați-o.
    Scrieți această parolă mai jos.

suggest-button = Sugerează răspunsuri
suggest-intro = Asistentul pentru răspunsuri de pe acest calculator poate sugera răspunsuri la întrebarea companiei. Alegeți unul și îl puteți totuși modifica. Nu se trimite nimic.
suggest-working = Asistentul citește întrebarea. Poate dura un minut.
suggest-pick = Folosește acest răspuns
suggest-not-possible = Răspunsurile pot fi sugerate doar pentru un răspuns netrimis la întrebarea unei companii.
suggest-no-helper = Asistentul pentru răspunsuri nu este pornit. Porniți-l din setări pentru a primi răspunsuri sugerate sau scrieți dumneavoastră răspunsul.
suggest-failed = De data aceasta asistentul nu a putut sugera un răspuns. Vă rugăm să-l scrieți dumneavoastră.
