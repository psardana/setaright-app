# Machine-translated from en.ftl on 12 November 2026; not yet reviewed by a native speaker.

app-name = Setaright

## The nine fixed labels for a company's reply, with one line each.
label-auto_reply = Automatisch antwoord
label-auto_reply-desc = Afwezigheidsmelding of automatische ontvangstbevestiging.
label-acknowledged = Ontvangst bevestigd
label-acknowledged-desc = Het bedrijf heeft het verzoek ontvangen, meer niet.
label-id_requested = Identiteitsbewijs gevraagd
label-id_requested-desc = Het bedrijf wil bewijs van wie u bent.
label-clarification_requested = Wedervraag
label-clarification_requested-desc = Het bedrijf heeft een gegeven van u nodig.
label-extension_claimed = Meer tijd opgeëist
label-extension_claimed-desc = Het bedrijf verlengt de termijn.
label-answered = Beantwoord
label-answered-desc = Het bedrijf heeft de gegevens verstrekt.
label-refused = Geweigerd
label-refused-desc = Het bedrijf weigert het verzoek.
label-deleted = Verwijderd
label-deleted-desc = Het bedrijf bevestigt de verwijdering.
label-unclear = Onduidelijk
label-unclear-desc = Past in geen van de bovenstaande.

## Kinds of letter.
kind-access = Inzageverzoek
kind-erasure = Verzoek tot verwijdering
kind-reminder = Herinnering
kind-id_reply = Antwoord op het verzoek om identiteitsbewijs
kind-clarification_reply = Antwoord op de vraag van het bedrijf

## Where a request stands.
due-on = Uiterlijk { $date }
overdue-days = { $days ->
    [one] { $days } dag te laat
   *[other] { $days } dagen te laat
}
days-left = { $days ->
    [one] nog { $days } dag
   *[other] nog { $days } dagen
}
waiting-for-proof = Wacht op uw identiteitsbewijs
closed = Afgesloten
overdue-note = "Te laat" geeft weer wat de kalender zegt, niet dat een bedrijf de wet heeft overtreden.

## Who decided a label.
decided-rules = Regels
decided-model = Lokale AI
decided-person = U
decided-nobody = Niemand
confirmed-by-you = door u bevestigd
not-confirmed = niet bevestigd

## Settings.
setting-local-ai-on = Vaste regels en lokale AI
setting-local-ai-off = Alleen vaste regels, zonder AI
setting-mail-check-on-request = Alleen als ik op "Mail ophalen" klik
setting-mail-check-every-6-hours = Bij het openen en elke 6 uur

## Sending.
send-button = Verstuur naar { $company }
read-all-checkbox = Ik heb het hele verzoek gelezen.
nothing-sent = Er is niets verstuurd.

## Dates. Months and weekdays by number (1 = January, 1 = Monday).
month-1 = januari
month-2 = februari
month-3 = maart
month-4 = april
month-5 = mei
month-6 = juni
month-7 = juli
month-8 = augustus
month-9 = september
month-10 = oktober
month-11 = november
month-12 = december
month-name-1 = januari
month-name-2 = februari
month-name-3 = maart
month-name-4 = april
month-name-5 = mei
month-name-6 = juni
month-name-7 = juli
month-name-8 = augustus
month-name-9 = september
month-name-10 = oktober
month-name-11 = november
month-name-12 = december
month-short-1 = jan
month-short-2 = feb
month-short-3 = mrt
month-short-4 = apr
month-short-5 = mei
month-short-6 = jun
month-short-7 = jul
month-short-8 = aug
month-short-9 = sep
month-short-10 = okt
month-short-11 = nov
month-short-12 = dec
weekday-1 = maandag
weekday-2 = dinsdag
weekday-3 = woensdag
weekday-4 = donderdag
weekday-5 = vrijdag
weekday-6 = zaterdag
weekday-7 = zondag
date-short = { $day } { $month }
date-medium = { $day } { $month } { $year }
date-long = { $weekday } { $day } { $month } { $year }

## Navigation and the top bar.
nav-overview = Overzicht
nav-new = Nieuw verzoek
nav-companies = Bedrijven
nav-details = Uw gegevens
nav-settings = Instellingen
check-mail = Mail ophalen
checked-at = Mail laatst opgehaald om { $time }
checked-never = Mail nog niet opgehaald
check-mail-done = { $count ->
    [0] Geen nieuwe antwoorden.
    [one] 1 nieuw antwoord.
   *[other] { $count } nieuwe antwoorden.
}

## Overview.
overview-title = { $count ->
    [0] Vandaag heeft niets uw aandacht nodig
    [one] Eén ding heeft vandaag uw aandacht nodig
   *[other] { $count } dingen hebben vandaag uw aandacht nodig
}
todo-reply = { $company } heeft geantwoord.
todo-reply-suggest = { $company } heeft geantwoord. De lokale AI stelt "{ $label }" voor.
todo-reply-when = Antwoord van { $date }
todo-reply-action = Antwoord lezen
todo-overdue = De termijn bij { $company } is verstreken op { $date }.
todo-overdue-when = Laatste antwoord: { $label }, { $date }
todo-overdue-when-none = Tot nu toe geen antwoord
todo-overdue-action = Herinnering opstellen
todo-answer-action = Stel uw antwoord op
todo-draft = Uw brief aan { $company } is nog niet verstuurd.
todo-draft-when = Concept van { $date }
todo-draft-action = Controleren en versturen
home-action-view = Bekijken
your-requests = Uw verzoeken
count-open-done = Open { $open }   Klaar { $done }
column-company = Bedrijf
column-status = Status
today-marker = vandaag
sub-sent = { $kind }, verstuurd { $date }
sub-draft = { $kind }, concept van { $date }
lane-not-sent = nog niet verstuurd
deadline-on = Termijn { $date }
status-reply-waits = Antwoord wacht op u
status-not-sent = Niet verstuurd
status-answered-on = op { $date }, { $who }
legend-running = Termijn loopt
waiting-for-answer = Wacht op uw antwoord
legend-overdue = Termijn verstreken
legend-reply-confirmed = Antwoord, door u bevestigd
legend-reply-waiting = Antwoord, wacht op u
no-requests = Nog geen verzoeken. Stel er een op onder "Nieuw verzoek".

## Reply review.
reply-title = Antwoord van { $company }
reply-meta-from = Van
reply-meta-on = Op
reply-meta-subject = Onderwerp
label-heading = Label
ai-suggests = De lokale AI stelt voor
suggestion-basis = Gebaseerd op de gemarkeerde zin. Het telt pas mee als u het ermee eens bent.
accept-suggestion = Ja, { $label }
classify-otherwise = Kies een ander label
confirm-label = Bevestigen: { $label }
set-label = Dit label instellen
marked-note = Het label berust op de gemarkeerde zin.
quote-outside = Het citaat staat niet in de tekst hierboven; het komt uit het onderwerp of een koptekst: { $quote }
quote-removed-note = Uw eigen brief, die onder het antwoord is geciteerd, is verborgen.
hidden-text-note = Deze e-mail verbergt tekst die een mailprogramma niet zou tonen. Die is niet gelezen. Er staat:
no-suggestion-note = De vaste regels vonden geen duidelijke zin. Lees het antwoord en kies zelf.
labels-fixed-note = Alleen bevestigde labels verschuiven een termijn of sluiten een verzoek af. De labels vormen een vaste lijst; Setaright geeft geen advies over wat u hierna moet doen.
label-saved = Label opgeslagen.
back-to-overview = Overzicht

## Letter.
letter-not-sent = Nog niet verstuurd
letter-sent-on = Verstuurd op { $date }
field-to = Aan
field-from = Van
field-subject = Onderwerp
field-address-from = Adres van
field-text = Brieftekst
letter-whole = De tekst hierboven is het hele bericht. Alleen uw naam, uw adres, het bedrijf, data en de door u aangevinkte gegevens zijn in de brieftekst ingevuld; Setaright schrijft of wijzigt geen zinnen.
letter-details-title = Deze gegevens komen in de brief
letter-details-always = Uw naam en huidige adres staan er altijd in.
letter-details-minimal = Alleen wat het bedrijf nodig heeft om u te vinden. Wat u niet aanvinkt, komt het bedrijf niet te weten.
letter-details-none = Geen verdere gegevens opgeslagen. Onder “Uw gegevens” kunt u oude e-mailadressen en vroegere adressen toevoegen.
letter-details-sender = het adres waarvan deze brief wordt verstuurd
letter-details-updated = De brief is gewijzigd. Lees hem opnieuw helemaal door.
goes-via = De brief gaat uit via uw mailbox { $account } ({ $host }).
goes-by-post = Dit bedrijf heeft geen e-mailadres in de lijst, dus de brief gaat per post. Setaright slaat hem op als pdf: print hem, onderteken hem en verstuur hem.
pdf-button = Opslaan als pdf om te printen
pdf-saved = Opgeslagen als { $file }. Print hem, onderteken hem en verstuur hem; noteer daarna de dag waarop u hem verstuurde.
posted-title = Verstuurd?
posted-intro = De termijn van een maand telt vanaf de dag waarop u de brief verstuurt.
posted-label = Verstuurd op
posted-button = Noteren als verstuurd
posted-done = Genoteerd: verstuurd op { $date }. De termijn telt vanaf die dag.
posted-date-bad = Geef de dag waarop u de brief verstuurde: niet in de toekomst en niet vóór de datum van de brief.
by-post-short = per post (brief om te printen)
by-post-note = Geen e-mailadres in de lijst: de brief gaat per post. Setaright maakt er een pdf van om te printen.
keep-draft = Bewaren als concept
must-tick = Vink eerst het vakje aan: er wordt niets verstuurd als u niet de hele brief hebt gelezen.
letter-changed = Niet verstuurd: de brief is gewijzigd nadat dit scherm werd geopend. Lees hem opnieuw.
letter-sent = Verstuurd. Het bericht is bij het verzoek vastgelegd.

## Countries (ISO codes as the company directory uses them).
country-at = Oostenrijk
country-be = België
country-bg = Bulgarije
country-cy = Cyprus
country-cz = Tsjechië
country-de = Duitsland
country-dk = Denemarken
country-ee = Estland
country-es = Spanje
country-fi = Finland
country-fr = Frankrijk
country-gr = Griekenland
country-hr = Kroatië
country-hu = Hongarije
country-ie = Ierland
country-it = Italië
country-lt = Litouwen
country-lu = Luxemburg
country-lv = Letland
country-mt = Malta
country-nl = Nederland
country-pl = Polen
country-pt = Portugal
country-ro = Roemenië
country-se = Zweden
country-si = Slovenië
country-sk = Slowakije
country-is = IJsland
country-li = Liechtenstein
country-no = Noorwegen
country-ch = Zwitserland
country-gb = Verenigd Koninkrijk

## Set-up.
setup-welcome = Welkom bij Setaright
setup-intro = Hiermee vraagt u bedrijven welke gegevens zij over u hebben, en laat u die verwijderen. Alles blijft op deze computer.
setup-step-countries = Landen
setup-step-mailboxes = Mailboxen
setup-step-details = Uw gegevens
setup-step-ai = Lokale AI
setup-step-found = Bedrijven zoeken (optioneel)
language-menu = Taal
language-machine-short = machinaal vertaald
language-machine-note = Deze taal is machinaal vertaald en nog niet gecontroleerd door een moedertaalspreker.
countries-title = Waar hebt u accounts of contracten?
countries-intro = Eerst het land waar u woont, daarna elk land waar u winkelt, een account hebt of vroeger woonde.
country-add = Een land toevoegen …
country-home = thuisland
directory-title = Bedrijvengids
directory-none = Nog niet gedownload. Datenanfragen.de publiceert de adressen van ongeveer 3.000 bedrijven voor verzoeken over gegevensbescherming, vrij te hergebruiken (CC0), ongeveer 2 MB. Later zoeken in de gids vertelt aan geen enkele server iets.
directory-have-undated = { $count } bedrijven voor uw landen ({ $total } in totaal).
directory-download = De gids downloaden
directory-have = { $count } bedrijven voor uw landen ({ $total } in totaal), per { $date }.
directory-local-note = De gids blijft op deze computer. Zoeken erin vertelt aan geen enkele server naar welke bedrijven u kijkt.
mailboxes-title = Uw mailboxen
mailboxes-intro = Voeg elke mailbox toe die u aan bedrijven hebt gegeven, ook oude. Antwoorden komen aan waar u vandaan schreef.
mailboxes-reads-only = Setaright leest alleen antwoorden op uw verzoeken en wijzigt niets: er wordt niets verwijderd, verplaatst of als gelezen gemarkeerd.
mailbox-add = Een mailbox toevoegen
mailbox-email = E-mailadres
mailbox-password = Wachtwoord of app-wachtwoord
mailbox-password-note = Opgeslagen in de wachtwoordkluis van deze computer, nooit in een bestand.
mailbox-connect = Verbinden en controleren
mailbox-hand-only = Geen verbinding: ik verstuur brieven vanuit mijn eigen mailprogramma
mailbox-checked = Verbonden. Lezen en versturen werken; er is niets in de mailbox gewijzigd.
mailbox-remove = Verwijderen
mailbox-none = Nog geen mailbox.
mailbox-not-email = “{ $email }” is geen e-mailadres.
mailbox-email-first = Typ eerst hierboven het e-mailadres van de mailbox en klik dan opnieuw.
mailbox-exists = { $email } bestaat al.
mailbox-needs-name = Voer eerst uw naam in onder “Uw gegevens”; die staat als afzender op elke brief.
how-password = wachtwoord
how-browser = inloggen via de browser
how-hand-only = geen verbinding: brieven worden aan uw mailprogramma overgedragen
details-title = Waaraan kunnen bedrijven u herkennen?
details-intro = Bedrijven zoeken in hun gegevens met deze gegevens. Een oud, vergeten e-mailadres kan de sleutel zijn tot een heel klantaccount. Alleen hier opgeslagen; een brief bevat alleen wat u kiest.
kind-name = Namen
kind-email = E-mailadressen
kind-address = Postadressen
kind-phone = Telefoonnummers
kind-birthdate = Geboortedatum
detail-add = Toevoegen
detail-note = Notitie (optioneel)
detail-remove = Verwijderen
ai-title = Hoe moeten antwoorden worden gelabeld?
ai-on-desc = De vaste regels herkennen duidelijke zinnen. Voor de rest leest een taalmodel op deze computer het antwoord en stelt een label voor, met de zin waarop het berust. Het model (3 tot 5 GB) blijft op deze computer en draait alleen terwijl het een antwoord leest; er verlaat niets de computer.
ai-off-desc = Duidelijke zinnen worden herkend; al het andere komt bij u terecht om te lezen en te labelen. Niets te downloaden.
setup-back = Terug
setup-next = Volgende
setup-finish = Instellen afronden
setup-later = U kunt alles later wijzigen onder Instellingen.

## New request.
new-title = Nieuw verzoek
new-intro = Aan wie wilt u schrijven?
search-company = Zoek een bedrijf of merk
search-none = Geen bedrijf gevonden. Probeer een andere naam, of toon ook bedrijven uit andere landen.
search-hint = Er wordt alleen gezocht in de gids op deze computer, voor uw landen.
want-title = Wat wilt u?
want-access = Vertel me wat u hebt
want-access-desc = Welke gegevens hebt u over mij, waar komen ze vandaan en waarvoor dienen ze? (art. 15 AVG)
want-erasure = Wis mijn gegevens
want-erasure-desc = Verwijder mijn gegevens. (art. 17 AVG)
draft-button = Verzoek opstellen
no-email-in-record = Dit bedrijf heeft in de lijst geen e-mailadres en geen postadres; Setaright kan het niet schrijven.
need-mailbox = Voeg eerst een mailbox toe (Instellingen), zodat de brief een afzender heeft.
send-from = Versturen vanuit
send-from-note = De brief gaat uit via deze mailbox en het antwoord komt er ook terug. Het best is de mailbox met het adres waaronder het bedrijf u kent.

## One request.
history-title = Geschiedenis
history-sent = { $kind } verstuurd
history-reply = Antwoord: { $label }
history-due = Termijn
history-today = Vandaag
how-computed = Zo is het berekend

## Companies.
companies-title = Bedrijven
companies-count = { $count } bedrijven in de gids op deze computer.
update-check = Zoeken naar een nieuwe versie
update-current = U hebt de huidige versie. Er is niets gedownload.
update-new = Nieuwe versie van { $date }: { $added } nieuw, { $changed } gewijzigd, { $removed } verwijderd.
update-apply = De nieuwe versie overnemen
update-applied = Gids bijgewerkt. Uw eigen correcties zijn behouden.

## Finding companies in your mailboxes (optional).
found-title = Bedrijven in uw mailboxen zoeken
found-intro = Setaright kan nagaan welke bedrijven uit de gids u hebben geschreven. Alleen de afzender en de datum van elk bericht in de inbox worden gelezen: geen onderwerp, geen tekst, geen bijlagen. Er wordt niets gewijzigd en het resultaat blijft op deze computer tot u het verwijdert.
found-scan = Afzenders en data lezen
found-scan-again = Opnieuw lezen
found-scanning = Afzenders lezen …
found-summary = Op { $date } zijn de afzender en de datum van { $messages ->
        [one] één bericht
       *[other] { $messages } berichten
    } in { $mailboxes ->
        [one] één mailbox
       *[other] { $mailboxes } mailboxen
    } gelezen. { $companies ->
        [0] Er zit geen bedrijf uit de gids bij.
        [one] Daarbij zit één bedrijf uit de gids.
       *[other] Daarbij zitten { $companies } bedrijven uit de gids.
    }
found-col-company = Bedrijf
found-col-wrote-to = Schreef aan
found-col-last = Laatste mail
found-already = Verzoek bestaat al
found-no-email = Geen e-mailadres bekend
found-more = … meer tonen
found-not-preticked = Er is niets vooraf aangevinkt: u beslist welk bedrijf een verzoek krijgt.
found-nothing-sent-title = Hier wordt niets verstuurd.
found-nothing-sent = Er wordt nog niets verstuurd. U controleert elk verzoek voordat het weggaat.
found-draft-button = Concepten maken
found-none-ticked = Vink minstens één bedrijf aan.
found-not-in-result = “{ $slug }” staat niet in het resultaat.
found-drafted = { $count ->
        [0] Geen concept gemaakt.
        [one] Eén concept gemaakt.
       *[other] { $count } concepten gemaakt.
    } Er is niets verstuurd; de concepten staan op het overzicht.
found-skipped-no-email = Geen e-mail- of postadres in de lijst, dus geen concept: { $names }
found-skipped-already = Al gevraagd, dus geen concept: { $names }
found-clear = Resultaat verwijderen
found-cleared = Resultaat verwijderd.
found-empty = Geen bedrijf uit de gids gevonden.
found-need-mailbox = Hiervoor is een mailbox met verbinding nodig. Setaright kan zonder verbinding geen mailboxen lezen.
found-need-directory = Laad eerst de bedrijvengids (de stap “Landen”, of onder “Bedrijven”).

## Settings.
settings-title = Instellingen
settings-language = Taal
settings-countries = Landen
settings-ai = Antwoorden labelen
settings-mail-check = Nieuwe mail
settings-updates = Updates
update-this-version = Dit is Setaright { $version }.
update-check-now = Nu controleren
setting-update-check-on-request = Alleen als ik op ‘Nu controleren’ klik
setting-update-check-weekly = Eens per week, bij het openen van de app
update-privacy = Setaright vraagt GitHub alleen naar het nummer van de nieuwste versie. Er wordt niets over u of uw verzoeken verstuurd, en niets wordt vanzelf gedownload of geïnstalleerd.
update-newest = U hebt de nieuwste versie ({ $version }).
update-available = Versie { $version } is uit (u hebt { $current }). Download hem van GitHub en installeer hem in plaats van deze; uw verzoeken en instellingen blijven op deze computer.
update-open-page = Downloadpagina openen
update-failed = GitHub was niet bereikbaar. Controleer de internetverbinding en probeer het opnieuw.
settings-saved = Opgeslagen.

## How a deadline was worked out, by rule.
rule-one_month_from_receipt = Eén maand vanaf de dag waarop het verzoek binnenkwam (art. 12 lid 3 AVG).
rule-moved_to_next_working_day = De laatste dag viel in een weekend of op een feestdag, dus schuift die door naar de volgende werkdag.
rule-unconfirmed_replies_ignored = Antwoorden die u niet hebt bevestigd, tellen niet mee.
rule-acknowledgement_does_not_move_the_date = Een ontvangstbevestiging verschuift de datum niet.
rule-closed_by_reply = Een antwoord dat u hebt bevestigd, sluit het verzoek af.
rule-overdue = De laatste dag is verstreken zonder een antwoord dat het verzoek afsluit.
rule-extension_notice_within_first_month_three_months_total = Het bedrijf heeft binnen de eerste maand meer tijd opgeëist: drie maanden in totaal.
rule-extension_notice_after_first_month_not_applied = Het bedrijf heeft meer tijd opgeëist nadat de eerste maand was verstreken; dat wordt niet toegepast.
rule-extension_reasons_not_checked = Of de redenen voor meer tijd steekhoudend zijn, wordt niet gecontroleerd.
rule-id_requested_period_not_running = Het bedrijf vroeg om een identiteitsbewijs; er wordt geen datum geteld tot u dat levert.
rule-id_requested_new_month_from_proof = Er telt een volledig nieuwe maand vanaf de dag waarop u het identiteitsbewijs leverde.
rule-id_request_effect_on_period_is_unsettled = Hoe een verzoek om identiteitsbewijs de termijn beïnvloedt, is wettelijk niet vastgelegd; Setaright kiest de voorzichtige lezing.
rule-clarification_waiting_for_your_answer = Het bedrijf wacht op uw antwoord. De getoonde termijn gaat ervan uit dat de klok blijft doorlopen; of een wedervraag de termijn onderbreekt, staat niet vast.
rule-clarification_date_shown_both_ways = Of een wedervraag de klok heeft stopgezet, staat wettelijk niet vast, daarom worden beide data getoond: de eerste als de klok bleef doorlopen, de tweede als die stilstond tot u antwoordde. Het verzoek geldt pas als verlopen na de latere datum.
history-due-paused = Termijn als de klok stilstond
rule-clarification_requested_effect_on_period_not_modelled = Een wedervraag kan de termijn beïnvloeden; Setaright houdt daar geen rekening mee.

## Texts the engine reports as fixed kinds (A0c)

note-webform = Volgens het gegeven neemt het bedrijf verzoeken aan via zijn webformulier.
note-webform-at = Volgens het gegeven neemt het bedrijf verzoeken aan via zijn webformulier: { $url }
note-other-medium = Volgens het gegeven wil het bedrijf verzoeken per { $medium } ontvangen, niet per e-mail.
medium-letter = brief
medium-fax = fax
note-id-document = Volgens het gegeven vraagt dit bedrijf bij elk verzoek om een identiteitsbewijs.
note-wants = Het gegeven vermeldt wat het bedrijf nodig heeft om u te identificeren: { $list }.
note-optional = { $item } (optioneel)
note-special-text = Het gegeven noemt een speciale verzoektekst van het project Datenanfragen.de ({ $names }). Setaright heeft die tekst niet; de brief is de algemene brief die naar de AVG verwijst.
note-comment = Opmerking in het gegeven: { $comment }
note-scraped = Kwaliteit van het gegeven: door een machine verzameld, niet door een mens gecontroleerd.
note-imported = Kwaliteit van het gegeven: overgenomen uit een andere gegevensset.
note-from-list = Uit de lijst: { $source }. Niet gecontroleerd door Setaright.

address-from-directory = bedrijvengids, gegeven “{ $slug }”
address-from-directory-source = bedrijvengids, gegeven “{ $slug }” ({ $source })
address-from-typed = door u ingetypt
address-from-request = het adres waarnaar het verzoek is verstuurd
address-from-reply = afzender van antwoord nr. { $number }

text-built-in = Ingebouwde tekst, { $kind }, { $language }
text-own = Uw eigen tekst, { $kind }, { $language }
text-edited = { $name }, door u gewijzigd
letter-language-de = Duits
letter-language-en = Engels
letter-language-cs = Tsjechisch
letter-language-el = Grieks
letter-language-es = Spaans
letter-language-fr = Frans
letter-language-hr = Kroatisch
letter-language-it = Italiaans
letter-language-nl = Nederlands
letter-language-pt = Portugees
letter-language-ro = Roemeens
letter-language-sv = Zweeds

mail-problem-unreachable = De server was niet bereikbaar. Kloppen de servernaam en de poort, en is de computer online?
mail-problem-tls = De versleutelde verbinding kon niet tot stand worden gebracht.
mail-problem-login = De aanbieder weigerde het inloggen: verkeerd wachtwoord, IMAP uitgeschakeld, of een app-wachtwoord nodig.
mail-problem-sending = Lezen werkt, maar de server voor het versturen weigerde het inloggen.
mail-problem-no-password = Er is geen wachtwoord voor deze mailbox in de wachtwoordkluis. Verwijder de mailbox en voeg hem opnieuw toe.
mail-problem-no-store = Op deze computer is geen wachtwoordkluis beschikbaar (op Linux bijvoorbeeld GNOME Keyring of KWallet). Zonder kluis kan Setaright geen wachtwoord of inlogsleutel bewaren of lezen.
mail-problem-other = Het controleren van de mailbox is mislukt.
mail-problem-detail = Technisch detail: { $detail }
provider-unknown = Setaright kent de servernamen van deze aanbieder niet. Voer ze in onder “IMAP / SMTP”.

provider-hint-gmx = Schakel eerst POP3/IMAP-toegang in bij de GMX-instellingen. GMX schakelt die na lang niet gebruiken weer uit.
provider-hint-webde = Schakel eerst POP3/IMAP-toegang in bij de WEB.DE-instellingen. WEB.DE schakelt die na lang niet gebruiken weer uit.
provider-hint-gmail = IMAP staat altijd aan. Inloggen met een wachtwoord vereist tweestapsverificatie en een app-wachtwoord; Google raadt app-wachtwoorden niet aan.
provider-hint-icloud = Maak een app-specifiek wachtwoord voor uw Apple Account en gebruik dat hier.
provider-hint-t-online = Mailprogramma's hebben het aparte “Passwort für E-Mail-Programme” nodig, dat u instelt in het Telekom-klantencentrum.
provider-hint-mailbox = De gebruikersnaam is het hoofdadres. Bij inloggen in twee stappen is een toepassingswachtwoord nodig.
provider-hint-posteo = De gebruikersnaam is het volledige Posteo-adres. Maak een app-wachtwoord en gebruik dat voor beide servers.
provider-hint-microsoft = Microsoft accepteert geen wachtwoorden meer van mailprogramma's (sinds 16 september 2024). Gebruik “Inloggen via de browser”: u logt in op de eigen pagina van Microsoft. Schakel eerst in Outlook.com bij Instellingen, E-mail, Doorsturen en IMAP “Apparaten en apps toestaan IMAP te gebruiken” in.
provider-hint-yahoo = Maak een app-wachtwoord aan in de beveiligingsinstellingen van uw Yahoo- of AOL-account en gebruik dat hier.
provider-hint-orange = Naar verluidt: schakel POP/IMAP-toegang in bij de beveiligingsinstellingen van het account (hiervoor is mogelijk het thuisnetwerk van de Livebox nodig) en maak het wachtwoord voor mailprogramma's van derden aan.
provider-hint-libero = Bij inloggen in twee stappen heeft Libero een app-specifiek wachtwoord nodig (“Password Sicura specifica per app”). Naar verluidt kan IMAP bij gratis accounts beperkt zijn.
provider-hint-wp = Naar verluidt: schakel IMAP in onder Opcje > IMAP/POP; gebruik bij inloggen in twee stappen het wachtwoord voor mailprogramma's.
provider-hint-onet = Naar verluidt: schakel IMAP in onder Ustawienia > Konto; gebruik bij inloggen in twee stappen een app-wachtwoord.
provider-hint-interia = Naar verluidt: zet “korzystam z programu pocztowego” op TAK. Inloggen in twee stappen blokkeert mailprogramma's naar verluidt helemaal.
provider-hint-seznam = Bij inloggen in twee stappen heeft Seznam een apart toegangswachtwoord voor mailprogramma's nodig. Inloggen via de browser bestaat bij Seznam, maar zit nog niet in Setaright.
provider-hint-tuta = Tuta laat geen mailprogramma in de mailbox toe. Kies “Geen verbinding”: Setaright maakt elke brief klaar en u verstuurt hem vanuit Tuta.
provider-hint-proton = Proton laat mailprogramma's alleen toe via Proton Bridge bij betaalde abonnementen. Kies zonder Bridge “Geen verbinding”.

## What the engine refuses, in your words (A0c).
problem-other = Dat is niet gelukt.
problem-detail-not-yours = Dit gegeven is niet van u, of het staat sowieso al in elke brief.
problem-already-sent = Deze brief is al verstuurd en kan niet meer worden gewijzigd.
problem-saved-for-mail-program = Deze brief is bewaard voor uw mailprogramma en kan niet meer worden gewijzigd. Maak een nieuw concept.
problem-details-requests-only = Gegevens kunnen alleen worden gekozen voor inzage- en verwijderingsverzoeken.
problem-draft-edited = Deze brief komt niet meer overeen met zijn tekst: hij is bewerkt, of de tekst of uw gegevens zijn sindsdien gewijzigd. Maak een nieuw concept om gegevens te kiezen.
problem-answer-gap = In de brief staat nog de gemarkeerde ruimte. Schrijf daar eerst uw antwoord; daarna kan de brief worden verstuurd.
problem-no-details-place = Uw eigen brieftekst heeft geen plek voor verdere gegevens. Zet { "{{details}}" } op een eigen regel waar ze moeten komen.
problem-letter-needs-name = De brief heeft uw naam nodig. Voeg die toe onder “Uw gegevens”.
problem-letter-needs-address = De brief heeft uw postadres nodig. Voeg dat toe onder “Uw gegevens”.
problem-letter-needs-company = De brief heeft de naam van het bedrijf nodig.
problem-empty = Typ eerst iets in.
problem-detail-kind = Setaright kent dit soort gegeven niet.
problem-not-email = “{ $value }” is geen e-mailadres.
problem-detail-exists = “{ $value }” bestaat al.
problem-directory-empty = De bedrijvengids is leeg. Laad hem onder “Bedrijven”.
problem-record-no-email = De lijst heeft geen e-mailadres en geen postadres voor { $company }; Setaright kan het niet schrijven. Er is niets opgesteld.
problem-publisher-http = Datenanfragen.de antwoordde met de fout HTTP { $code }. Er is niets gewijzigd.
problem-directory-shrank = De nieuwe versie heeft maar { $new } bedrijven tegenover { $now } nu. Dat lijkt defect, dus er is niets gewijzigd.
problem-directory-unreadable = De gepubliceerde gids kon niet worden gelezen. Er is niets gewijzigd.
problem-not-overdue = Dit verzoek is nog niet te laat. Een herinnering wordt aangeboden zodra de termijn is verstreken.
problem-no-connection = De mailbox { $account } heeft geen verbinding; Setaright kan er niet vanuit versturen. Verstuur de brief vanuit uw eigen mailprogramma.
directory-problem = De gids kon niet worden geladen. Is de computer online?

## Local AI in the app (A6).
ai-read = { $count ->
        [one] De lokale AI las één antwoord dat de vaste regels open lieten.
       *[other] De lokale AI las { $count } antwoorden die de vaste regels open lieten.
    } De voorstellen tellen pas mee zodra u ze accepteert.
ai-no-model = Lokale AI staat aan, maar er is geen model ingesteld (Instellingen). Wat de vaste regels open laten, wacht zonder voorstel op u.
ai-not-started = De lokale AI kon niet worden gestart. Wat de vaste regels open laten, wacht zonder voorstel op u.
ai-model-ready = Model: { $file } ({ $size } GB), op deze computer. Het wordt alleen gestart als een antwoord het nodig heeft, en daarna gestopt.
ai-model-missing = Nog geen model ingesteld. Download er een met één klik, of voer het pad naar een modelbestand (.gguf) in.
ai-no-runner = Het programma llama.cpp (“llama-server”) is niet gevonden op deze computer.
ai-engine-packed = AI-programma: llama.cpp { $version }, ingebouwd in de app.
ai-engine-other = AI-programma: llama.cpp { $version }, uit { $path }.
ai-model-no-file = Er staat geen bestand op { $path }.
ai-model-path = Modelbestand (.gguf)
ai-model-save = Opslaan

## Record notes next to a letter (A9).
letter-record-notes = Wat de bedrijvengids zegt
letter-record-notes-hint = Alleen ter informatie: Setaright wijzigt hierdoor niets aan de brief.

## Server settings from Thunderbird's database (M6).
mailbox-checked-ispdb = Verbonden. Lezen en versturen werken; er is niets in de mailbox gewijzigd. De serverinstellingen komen uit de database van Thunderbird ({ $provider }); het inloggen zojuist heeft ze bevestigd.
mailbox-ispdb-unchecked = De serverinstellingen komen uit de database van Thunderbird ({ $provider }) en zijn niet door Setaright gecontroleerd. U kunt andere invoeren onder “IMAP / SMTP”.

## Browser sign-in in the app (M1).
signin-button = Inloggen via de browser
signin-microsoft = Aanmelden met Outlook.com / Hotmail
signin-google = Aanmelden met Gmail
signin-no-address = De provider heeft niet gezegd met welk adres u zich hebt aangemeld. Er is niets opgeslagen. Typ het adres hierboven en meld u opnieuw aan.
signin-other-address = U hebt zich aangemeld als { $signed }, maar hierboven staat { $typed }. Er is niets opgeslagen. Maak het veld leeg of typ het adres waarmee u zich hebt aangemeld.
signin-waiting = Wachten op het inloggen in de browser …
signin-note = Voor Outlook.com, Hotmail, Live en Gmail: u logt in op de eigen pagina van de aanbieder. Setaright ziet nooit uw wachtwoord; de wachtwoordkluis bewaart alleen een inlogsleutel, die u op elk moment bij de aanbieder kunt intrekken.
signin-not-offered = Setaright heeft geen inloggen via de browser voor { $email }. Gebruik een wachtwoord of een app-wachtwoord.
signin-not-registered = Inloggen met { $provider } komt zodra Setaright daar als app is geregistreerd. Kies tot die tijd “Geen verbinding” en verstuur brieven vanuit uw eigen mailprogramma.
signin-failed = Het inloggen via de browser is mislukt. Er is niets opgeslagen.
signin-no-refresh = De aanbieder gaf geen blijvende inlogsleutel. Er is niets opgeslagen.
mailbox-signed-in = Ingelogd ({ $provider }). Lezen en versturen werken; er is niets in de mailbox gewijzigd. Setaright heeft uw wachtwoord nooit gezien.
problem-signin-timeout = Het inloggen via de browser is niet binnen 5 minuten voltooid. Er is niets opgeslagen.
problem-signin-mismatch = Het antwoord van de browser hoorde niet bij dit inloggen. Er is niets opgeslagen.
problem-signin-refused = De aanbieder weigerde het inloggen ({ $code }). Er is niets opgeslagen.

## Downloading the model, only on a click (A6).
ai-download = Model downloaden: { $name } ({ $size } GB)
ai-download-licence = Gemma 4 van Google DeepMind, Apache License 2.0. Het wordt alleen gedownload als u klikt, rechtstreeks van Hugging Face, en voor gebruik gecontroleerd. Hugging Face ziet alleen het adres van deze computer.
ai-download-progress = { $done } van { $total } GB gedownload
ai-download-cancel = Stoppen
ai-download-cancelled = Gestopt. De volgende klik gaat verder waar het is gestopt.
ai-download-done = Model gedownload en gecontroleerd. Lokale AI is klaar.
ai-download-failed = Het model kon niet worden gedownload.
ai-download-running = Er wordt al een model gedownload.
ai-model-delete = Het modelbestand verwijderen ({ $size } GB)
ai-model-deleted = Modelbestand verwijderd.

## Changing a letter yourself.
letter-edit = De tekst wijzigen
letter-edit-save = Wijzigingen opslaan
letter-edit-cancel = Annuleren
letter-edit-note = U wijzigt alleen deze ene brief; de ingebouwde tekst blijft zoals hij is. Daarna leest u de hele brief opnieuw voordat hij kan worden verstuurd.
letter-edit-subject = Onderwerp
letter-edited = Brief gewijzigd. Lees hem opnieuw helemaal door.
problem-subject-empty = De brief heeft een onderwerp nodig.
problem-body-empty = De brief heeft een tekst onder het onderwerp nodig.
problem-placeholder = De brief bevat nog tijdelijke aanduidingen met {"{{"}. Schrijf de gegevens uit.
problem-too-long = De brief is te lang.

## Your own letter texts.
settings-letter-texts = Brieftekst
own-texts-intro = U kunt elke ingebouwde brieftekst vervangen door uw eigen tekst. Die wordt gebruikt voor alle nieuwe brieven van dat soort; al opgestelde brieven blijven zoals ze zijn. Setaright vult de tijdelijke aanduidingen in als het een brief opstelt.
own-text-tag = eigen tekst
built-in-text-tag = ingebouwd
own-text-edit = Bewerken
own-text-placeholders = Tijdelijke aanduidingen die deze brief kan invullen:
own-text-save = Opslaan als mijn eigen tekst
own-text-reset-button = De ingebouwde tekst weer gebruiken
own-text-saved = Eigen tekst opgeslagen. Nieuwe brieven van dit soort gebruiken hem.
own-text-reset = De ingebouwde tekst wordt weer gebruikt.
own-text-note-name = Let op: de tekst gebruikt {"{{name}}"} niet, dus er staat niet in wie u bent.
own-text-note-details = Let op: de tekst gebruikt {"{{details}}"} niet; gegevens die u voor een brief kiest (bijvoorbeeld een oud e-mailadres) kunnen er niet in.
own-text-note-request-date = Let op: de herinnering gebruikt {"{{request_date}}"} niet, dus er staat niet in welk verzoek ze bedoelt.
problem-unclosed = De tekst heeft een {"{{"} zonder sluitende {"}}"}.
problem-unknown-placeholder = { $name } is geen tijdelijke aanduiding die deze brief kan invullen.
check-mail-running = De mailboxen worden nu gelezen. Probeer het zo meteen opnieuw.

## Encryption and recovery key.
recovery-title = Uw herstelsleutel
recovery-intro = Uw gegevens in Setaright zijn versleuteld. De sleutel wordt bewaard in de wachtwoordkluis van deze computer; u hoeft niets in te typen. Schrijf deze 24 woorden op papier en bewaar ze veilig: alleen daarmee kunnen uw gegevens weer worden geopend als de wachtwoordkluis verloren gaat of u naar een andere computer overstapt.
recovery-warning = Zonder de wachtwoordkluis en zonder deze woorden zijn uw gegevens niet meer te lezen. Niemand kan ze dan herstellen, ook wij niet. De originelen van uw brieven en antwoorden blijven in uw mailbox.
recovery-confirm-check = Ik heb de 24 woorden opgeschreven.
recovery-continue = Doorgaan
restore-title = Uw gegevens ontgrendelen
restore-intro = Uw gegevens zijn versleuteld, maar de sleutel staat niet in de wachtwoordkluis van deze computer, bijvoorbeeld na een overstap naar een andere computer. Voer uw 24 woorden in, gescheiden door spaties.
restore-button = Ontgrendelen
restore-done = Ontgrendeld. De sleutel staat weer in de wachtwoordkluis van deze computer.
problem-recovery-invalid = Dit zijn geen 24 geldige herstelwoorden. Controleer elk woord.
problem-recovery-wrong = Deze woorden openen deze gegevens niet. Horen ze bij een andere installatie?

## Deleting stored replies.
reply-delete = Dit antwoord verwijderen
reply-delete-confirm = Verwijderen? Setaright vergeet dit antwoord en het label. Het origineel blijft in uw mailbox.
reply-delete-yes = Ja, verwijderen
reply-delete-no = Annuleren
reply-deleted = Antwoord verwijderd. Het origineel staat nog in uw mailbox.
settings-stored-replies = Opgeslagen antwoorden
replies-delete-all = Alle opgeslagen antwoorden verwijderen
replies-delete-all-confirm = Alles verwijderen? Setaright vergeet elk antwoord en zijn label; uw verzoeken, brieven en termijnen blijven. De originelen blijven in uw mailboxen.
replies-deleted-all = { $count ->
        [0] Er waren geen antwoorden opgeslagen.
        [one] Eén antwoord verwijderd.
       *[other] { $count } antwoorden verwijderd.
    } De originelen staan nog in uw mailboxen.
replies-keep-note = Setaright verwijdert zelf niets. Antwoorden blijven opgeslagen tot u ze verwijdert.
search-all-countries = Ook bedrijven uit andere landen tonen

## Two more fixed labels (L3, 12 Nov 2026).
label-undeliverable = Niet bezorgd
label-undeliverable-desc = Een mailserver meldt dat het verzoek niet kon worden bezorgd. Het bedrijf heeft het misschien nooit ontvangen.
label-portal_requested = Verwijst naar een formulier of portaal
label-portal_requested-desc = Het bedrijf vraagt het verzoek in te dienen via een webformulier, een portaal of een ander kanaal.
rule-undeliverable_period_not_running = Het verzoek is niet bezorgd: er loopt geen termijn tot u het opnieuw verstuurt.
rule-portal_requested_does_not_move_the_date = Verwijzen naar een formulier of portaal verandert de termijn niet.
status-undeliverable = Niet bezorgd
extra-title = Meer bedrijfslijsten
extra-intro = Lijsten met contactpersonen voor gegevensbescherming voor andere landen, uit openbare bronnen. Een lijst wordt pas gedownload als u klikt, rechtstreeks van de plek waar hij is gepubliceerd, en blijft op deze computer. Setaright heeft de vermeldingen niet gecontroleerd; als de hoofdgids het bedrijf heeft, wordt diens vermelding gebruikt.
extra-cnil-name = Frankrijk: organisaties met een functionaris voor gegevensbescherming (CNIL)
extra-cnil-about = Ongeveer 34 MB. Alleen adressen van een functie, zoals dpo@, worden bewaard; adressen die een persoon kunnen noemen en telefoonnummers worden weggelaten.
extra-mddr-name = Nederland: My Data Done Right
extra-mddr-about = Ongeveer 2 MB, in kleine delen opgehaald. Deels verouderd.
extra-load = Downloaden
extra-reload = Opnieuw downloaden
extra-remove = Verwijderen
extra-loading = Downloaden … dit kan een minuut duren.
extra-have = Organisaties: { $count }. Bron: { $source }
extra-loaded = Klaar. Overgenomen organisaties: { $count }.
extra-removed = De lijst is van deze computer verwijderd.
notices-title = Opensourcevermeldingen
notices-intro = Setaright is gebouwd met opensourcesoftware en gebruikt open data. Hier staan hun namen en licenties.
notices-show = Tonen
rule-three_months_dsg_ekd = Drie maanden vanaf de dag waarop het verzoek binnenkwam (§ 16 lid 3 DSG-EKD, kerkelijke gegevensbeschermingswet).
rule-extension_not_applied_dsg_ekd = Verlenging volgens de kerkelijke wet wordt niet berekend: de datum blijft zoals hij is.
extra-maybe-newer = data.gouv.fr werkt deze lijst elke maand bij; er is misschien een nieuwere versie. Download hem opnieuw om die te krijgen.
about-title = Over Setaright
about-free = Setaright is gratis en open source. Als het u helpt, kunt u het werk eraan steunen.
about-support = Steun het project

## Redesigned screens.
nav-home = Start
ask-company = + Een bedrijf vragen
ask-by-name = Een bedrijf op naam zoeken
ask-title = Een bedrijf vragen
ask-intro = Zoek op naam, of
back-home = ← Start
choose-address = Adres kiezen
connect-title = Welke bedrijven hebben uw gegevens?
connect-intro = Koppel de mailbox die u gebruikt voor aankopen en accounts. Setaright toont de bedrijven die u mailen. U kiest wie een verzoek krijgt.
connect-privacy = Alleen de afzender en datum van elk bericht worden gelezen, nooit de tekst. Alles blijft op deze computer. Bij Outlook.com en Gmail logt u in op hun eigen pagina; Setaright ziet uw wachtwoord nooit.
connect-skip = Overslaan: ik kies bedrijven op naam
country-home-question = Waar woont u?
country-others = Andere landen waar u winkelt of accounts hebt
find-in-mailbox = kies uit de bedrijven in uw mailbox
found-heading = Bedrijven die u mailen: { $count }
found-scanning-note = Alleen afzenders en data. Dit duurt ongeveer een minuut.
found-show-all = Nog { $count } tonen
found-tick = Vink aan wie u wilt vragen. Er wordt nog niets verstuurd.
found-wrote = laatst op { $date } · berichten: { $count }
goes-to = Gaat naar { $address }
helper-title = Antwoordhulp
helper-use = Antwoordhulp gebruiken
helper-settings-intro = De antwoordhulp leest antwoorden van bedrijven op deze computer en stelt voor wat ze betekenen. U bevestigt altijd zelf. Geen e-mail verlaat deze computer.
helper-offer-title = Uw eerste antwoord is binnen
helper-offer-text = Een antwoordhulp kan antwoorden van bedrijven lezen en zeggen wat ze betekenen. Hij draait op deze computer, dus geen e-mail verlaat hem. Eén download van ongeveer 3 GB.
helper-by-hand = Ik sorteer zelf
helper-download = Antwoordhulp downloaden
helper-downloading = Antwoordhulp wordt gedownload …
home-empty-title = Nog geen verzoeken
home-empty-intro = Vind de bedrijven die u mailen, of vraag er een op naam.
home-tab-all = Alle
home-tab-needs = Voor u
home-tab-wait = Wacht
home-tab-done = Klaar
later = Later
letter-included = Wat meegaat
looks-like = Dit lijkt op
something-else = Nee, het is iets anders
what-does-it-say = Wat zegt dit antwoord?
mailbox-other = Andere mailbox (KPN, Ziggo …)
no-email-has-post = Er is geen e-mailadres bekend. Typ er een, of stuur een brief per post.
no-reply-warning = Dit lijkt een no-reply-adres. Mogelijk leest niemand wat u daarheen stuurt.
prepare-requests = Verzoeken voorbereiden: { $count }
privacy-policy-tip = Tip: de privacyverklaring van het bedrijf noemt meestal het juiste adres.
request-kept = Bewaard als concept. U vindt het op Start.
request-n-of = Verzoek { $n } van { $total }
request-skip = Overslaan
search-label = Naam van het bedrijf
sender-choice = { $address } · berichten: { $count }
senders-found = Gevonden in uw mailbox. Kies er een:
settings-more = Meer
setup-step-of = Stap { $step } van { $steps }
typed-example = bijv. privacy@bedrijf.example
typed-label = Verzoek naar dit e-mailadres sturen
welcome-title = Haal uw gegevens terug
welcome-intro = Setaright vraagt bedrijven wat ze over u weten, of vraagt ze het te wissen, en houdt hun antwoorden bij. Het draait alleen op deze computer.
who-title = Wie vraagt er?
who-intro = Bedrijven hebben uw naam en adres nodig om u in hun gegevens te vinden. U vult dit één keer in; het blijft op deze computer.
who-name = Volledige naam
who-street = Straat en huisnummer
who-postcode = Postcode
who-town = Plaats
who-needed = Vul naam, straat en plaats in.
who-continue = Verzoeken tonen
who-optional = Optioneel: bedrijven helpen u te vinden
who-optional-note = Deze gaan mee in elk nieuw verzoek, zodat een bedrijf ook oudere gegevens kan vinden. Bij elk verzoek kunt u ze uitvinken.
who-former = Een vorig adres
who-former-example = bijv. Oudestraat 5, 1011 AA Amsterdam
who-former-note = vorig adres
who-other = Een ander e-mailadres dat u gebruikte
who-other-example = bijv. sanne1987@hotmail.nl
write-by-post = Liever een brief per post sturen
write-to-address = Verzoek naar dit adres schrijven
who-now = Uw naam en huidige adres
who-save = Opslaan en verzoeken controleren
who-missing = Vul dit in.
who-email-bad = Dit is geen e-mailadres.
who-remove = Verwijderen
who-other-addresses = Vorige adressen
who-add-address = Vorig adres toevoegen
who-other-emails = Andere e-mailadressen die u gebruikte
who-add-email = E-mailadres toevoegen
home-find-button = Bedrijven in mijn mailbox vinden
draft-delete = Dit verzoek verwijderen
draft-delete-confirm = Klik nogmaals om te verwijderen
draft-delete-note = Het is nooit verstuurd, dus het bedrijf merkt niets.
draft-deleted = Verzoek verwijderd.
draft-delete-sent = Een verstuurd verzoek blijft vastgelegd en kan niet worden verwijderd.
address-from-directory-short = Uit de { $source }-lijst
request-next-running = Het bedrijf heeft tot { $date } om te antwoorden. Komt het antwoord, dan toont Setaright het hier.
request-next-reply = Er is een antwoord. Lees het en bevestig wat erin staat.
request-next-overdue = De termijn is verstreken zonder volledig antwoord. Een herinnering is de gebruikelijke volgende stap.
request-next-waiting = Het bedrijf heeft eerst iets van u nodig. Lees het laatste antwoord.
request-next-question = Het bedrijf heeft u een vraag gesteld. Stel uw antwoord op, schrijf het in de gemarkeerde ruimte, controleer het en verstuur het. Zolang u niet antwoordt, kan Setaright niet zien of de klok van het bedrijf loopt.
request-next-closed = Dit verzoek is afgesloten. Er hoeft niets meer te gebeuren.
reply-to-request = Naar het verzoek
provider-guide-title = Voordat u { $provider } koppelt
provider-guide-empty = Typ hierboven uw e-mailadres: Setaright laat dan zien wat u eerst bij uw provider moet aanzetten.
provider-steps-gmx =
    Log op een computer in bij gmx.net. Klik op het rondje met uw initialen en dan op ‘E-Mail-Einstellungen’.
    Open onder ‘E-Mail empfangen’ het onderdeel ‘POP3/IMAP’ en zet ‘POP3- und IMAP-Zugriff erlauben’ aan.
    Met tweestapsverificatie: maak onder ‘Account verwalten’, ‘Login & Sicherheit’, ‘App-Passwörter’ een app-wachtwoord en typ het hieronder in plaats van uw GMX-wachtwoord.
    GMX zet deze toegang na lang niet gebruiken weer uit. Kan Setaright later niet verbinden, zet hem dan weer aan.
provider-steps-webde =
    Log op een computer in bij web.de. Klik op het rondje met uw initialen en dan op ‘E-Mail-Einstellungen’.
    Open onder ‘E-Mail empfangen’ het onderdeel ‘POP3/IMAP’ en zet ‘POP3- und IMAP-Zugriff erlauben’ aan.
    Met tweestapsverificatie: maak onder ‘Account verwalten’, ‘Login & Sicherheit’, ‘App-Passwörter’ een app-wachtwoord en typ het hieronder in plaats van uw WEB.DE-wachtwoord.
    WEB.DE zet deze toegang na lang niet gebruiken weer uit. Kan Setaright later niet verbinden, zet hem dan weer aan.
provider-steps-gmail =
    Het makkelijkst: gebruik de Gmail-knop hierboven. Dan hebt u hier geen wachtwoord nodig.
    Liever een wachtwoord: zet verificatie in twee stappen aan in uw Google-account.
    Maak een app-wachtwoord op myaccount.google.com/apppasswords en typ het hieronder.
provider-steps-icloud =
    Log in bij account.apple.com. Twee-factor-authenticatie moet aan staan.
    Kies onder ‘Sign-In and Security’ voor ‘App-Specific Passwords’ en maak er een.
    Typ dat wachtwoord hieronder, niet het wachtwoord van uw Apple Account.
provider-steps-mailbox =
    Klik in mailbox.org op het tandwiel, dan ‘Alle Einstellungen’, ‘Sicherheit’, ‘E-Mail-App-Passwörter’.
    Maak een wachtwoord voor IMAP en SMTP en typ het hieronder. Met tweestapsverificatie is het nodig; anders werkt ook uw gewone wachtwoord.
provider-steps-t-online =
    Log in bij het Telekom Kundencenter. Open ‘Profil verwalten’, ‘Login-Daten’, ‘Weitere Passwörter’.
    Stel daar het ‘Passwort für E-Mail-Programme’ in. Het kan beter niet hetzelfde zijn als uw Telekom-inlogwachtwoord. Typ het hieronder.
    Vanuit het buitenland laat Telekom u alleen mailen in de eigen Mail-app of het E-Mail Center, dus Setaright kan op reis mogelijk geen verbinding maken.
provider-steps-posteo =
    Open in de webmail van Posteo de instellingen en dan ‘My account’, ‘Password and security’.
    Maak onder ‘App passwords’ er een aan en bevestig met uw Posteo-wachtwoord. Kopieer het meteen: Posteo toont het maar één keer.
    Typ het hieronder. Als de ‘extra beveiliging van het e-mailaccount’ (‘additional email account protection’) aan staat, hebt u het app-wachtwoord nodig; anders werkt ook uw gewone Posteo-wachtwoord.
provider-steps-yahoo =
    Open de beveiligingspagina van uw Yahoo-account: login.yahoo.com/account/security.
    Kies onder ‘External connections’ voor ‘Create app password’, geef het een naam en maak het aan.
    Typ dat wachtwoord hieronder.

suggest-button = Antwoorden voorstellen
suggest-intro = De antwoordhulp op deze computer kan antwoorden voorstellen op de vraag van het bedrijf. U kiest er een en kunt het nog aanpassen. Er wordt niets verstuurd.
suggest-working = De antwoordhulp leest de vraag. Dit kan een minuut duren.
suggest-pick = Dit antwoord gebruiken
suggest-not-possible = Antwoorden kunnen alleen worden voorgesteld voor een nog niet verstuurd antwoord op de vraag van een bedrijf.
suggest-no-helper = De antwoordhulp staat niet aan. Zet hem aan in de instellingen om antwoorden voorgesteld te krijgen, of schrijf het antwoord zelf.
suggest-failed = De antwoordhulp kon deze keer geen antwoord voorstellen. Schrijf het alstublieft zelf.
