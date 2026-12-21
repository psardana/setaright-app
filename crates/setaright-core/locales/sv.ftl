# Machine-translated from en.ftl on 12 November 2026; not yet reviewed by a native speaker.

app-name = Setaright

## The nine fixed labels for a company's reply, with one line each.
label-auto_reply = Automatiskt svar
label-auto_reply-desc = Frånvaromeddelande eller automatisk mottagningsbekräftelse.
label-acknowledged = Mottagande bekräftat
label-acknowledged-desc = Företaget har tagit emot begäran, inget mer.
label-id_requested = Legitimation begärd
label-id_requested-desc = Företaget vill ha bevis på vem du är.
label-clarification_requested = Motfråga
label-clarification_requested-desc = Företaget behöver en uppgift från dig.
label-extension_claimed = Mer tid begärd
label-extension_claimed-desc = Företaget förlänger tidsfristen.
label-answered = Besvarad
label-answered-desc = Företaget har lämnat uppgifterna.
label-refused = Nekad
label-refused-desc = Företaget nekar begäran.
label-deleted = Raderad
label-deleted-desc = Företaget bekräftar raderingen.
label-unclear = Oklart
label-unclear-desc = Passar ingen av ovanstående.

## Kinds of letter.
kind-access = Begäran om tillgång
kind-erasure = Begäran om radering
kind-reminder = Påminnelse
kind-id_reply = Svar på begäran om legitimation
kind-clarification_reply = Svar på företagets fråga

## Where a request stands.
due-on = Senast { $date }
overdue-days = { $days ->
    [one] { $days } dag försenad
   *[other] { $days } dagar försenad
}
days-left = { $days ->
    [one] { $days } dag kvar
   *[other] { $days } dagar kvar
}
waiting-for-proof = Väntar på ditt identitetsbevis
closed = Avslutad
overdue-note = "Försenad" anger vad kalendern säger, inte att ett företag har brutit mot lagen.

## Who decided a label.
decided-rules = Regler
decided-model = Lokal AI
decided-person = Du
decided-nobody = Ingen
confirmed-by-you = bekräftad av dig
not-confirmed = inte bekräftad

## Settings.
setting-local-ai-on = Fasta regler och lokal AI
setting-local-ai-off = Bara fasta regler, utan AI
setting-mail-check-on-request = Bara när jag klickar på "Hämta e-post"
setting-mail-check-every-6-hours = Vid start och var 6:e timme

## Sending.
send-button = Skicka till { $company }
read-all-checkbox = Jag har läst hela begäran.
nothing-sent = Inget har skickats.

## Dates. Months and weekdays by number (1 = January, 1 = Monday).
month-1 = januari
month-2 = februari
month-3 = mars
month-4 = april
month-5 = maj
month-6 = juni
month-7 = juli
month-8 = augusti
month-9 = september
month-10 = oktober
month-11 = november
month-12 = december
month-name-1 = januari
month-name-2 = februari
month-name-3 = mars
month-name-4 = april
month-name-5 = maj
month-name-6 = juni
month-name-7 = juli
month-name-8 = augusti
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
month-short-8 = aug
month-short-9 = sep
month-short-10 = okt
month-short-11 = nov
month-short-12 = dec
weekday-1 = måndag
weekday-2 = tisdag
weekday-3 = onsdag
weekday-4 = torsdag
weekday-5 = fredag
weekday-6 = lördag
weekday-7 = söndag
date-short = { $day } { $month }
date-medium = { $day } { $month } { $year }
date-long = { $weekday } { $day } { $month } { $year }

## Navigation and the top bar.
nav-overview = Översikt
nav-new = Ny begäran
nav-companies = Företag
nav-details = Dina uppgifter
nav-settings = Inställningar
check-mail = Hämta e-post
checked-at = E-post senast hämtad { $time }
checked-never = E-post inte hämtad än
check-mail-done = { $count ->
    [0] Inga nya svar.
    [one] 1 nytt svar.
   *[other] { $count } nya svar.
}

## Overview.
overview-title = { $count ->
    [0] Inget behöver dig i dag
    [one] En sak behöver dig i dag
   *[other] { $count } saker behöver dig i dag
}
todo-reply = { $company } har svarat.
todo-reply-suggest = { $company } har svarat. Den lokala AI:n föreslår "{ $label }".
todo-reply-when = Svar från { $date }
todo-reply-action = Läs svaret
todo-overdue = Tidsfristen hos { $company } gick ut { $date }.
todo-overdue-when = Senaste svar: { $label }, { $date }
todo-overdue-when-none = Inget svar hittills
todo-overdue-action = Skriv en påminnelse
todo-answer-action = Skriv ditt svar
todo-draft = Ditt brev till { $company } har inte skickats.
todo-draft-when = Utkast från { $date }
todo-draft-action = Kontrollera och skicka
home-action-view = Visa
your-requests = Dina begäranden
count-open-done = Öppna { $open }   Klara { $done }
column-company = Företag
column-status = Status
today-marker = i dag
sub-sent = { $kind }, skickad { $date }
sub-draft = { $kind }, utkast från { $date }
lane-not-sent = inte skickad än
deadline-on = Tidsfrist { $date }
status-reply-waits = Svar väntar på dig
status-not-sent = Inte skickad
status-answered-on = den { $date }, { $who }
legend-running = Tidsfrist löper
waiting-for-answer = Väntar på ditt svar
legend-overdue = Tidsfrist passerad
legend-reply-confirmed = Svar, bekräftat av dig
legend-reply-waiting = Svar, väntar på dig
no-requests = Inga begäranden än. Skriv en under "Ny begäran".

## Reply review.
reply-title = Svar från { $company }
reply-meta-from = Från
reply-meta-on = Datum
reply-meta-subject = Ämne
label-heading = Etikett
ai-suggests = Den lokala AI:n föreslår
suggestion-basis = Baserat på den markerade meningen. Det räknas inte förrän du håller med.
accept-suggestion = Ja, { $label }
classify-otherwise = Välj en annan etikett
confirm-label = Bekräfta: { $label }
set-label = Sätt den här etiketten
marked-note = Etiketten bygger på den markerade meningen.
quote-outside = Citatet finns inte i texten ovan; det kommer från ämnesraden eller ett huvud: { $quote }
quote-removed-note = Ditt eget brev, som citeras under svaret, är dolt.
hidden-text-note = Det här e-postmeddelandet döljer text som ett e-postprogram inte skulle visa. Den har inte lästs. Där står:
no-suggestion-note = De fasta reglerna hittade ingen tydlig mening. Läs svaret och välj själv.
labels-fixed-note = Bara bekräftade etiketter flyttar en tidsfrist eller avslutar en begäran. Etiketterna är en fast lista; Setaright ger inga råd om vad du ska göra härnäst.
label-saved = Etikett sparad.
back-to-overview = Översikt

## Letter.
letter-not-sent = Inte skickat än
letter-sent-on = Skickat den { $date }
field-to = Till
field-from = Från
field-subject = Ämne
field-address-from = Adress från
field-text = Brevtext
letter-whole = Texten ovan är hela meddelandet. Bara ditt namn, din adress, företaget, datum och de uppgifter du har kryssat i har fyllts i brevtexten; Setaright skriver eller ändrar inga meningar.
letter-details-title = De här uppgifterna kommer med i brevet
letter-details-always = Ditt namn och din nuvarande adress finns alltid med.
letter-details-minimal = Bara så mycket som företaget behöver för att hitta dig. Det du inte kryssar i får företaget inte veta.
letter-details-none = Inga fler uppgifter sparade. Under “Dina uppgifter” kan du lägga till gamla e-postadresser och tidigare adresser.
letter-details-sender = adressen som brevet skickas från
letter-details-updated = Brevet har ändrats. Läs det igen i sin helhet.
goes-via = Det skickas från din brevlåda { $account } ({ $host }).
goes-by-post = Det här företaget har ingen e-postadress i katalogen, så brevet skickas med post. Setaright sparar det som PDF: skriv ut det, skriv under och skicka det.
pdf-button = Spara som PDF för utskrift
pdf-saved = Sparat som { $file }. Skriv ut det, skriv under och skicka det, och anteckna sedan dagen du skickade det.
posted-title = Skickat?
posted-intro = Fristen på en månad räknas från den dag du skickar brevet.
posted-label = Skickat den
posted-button = Anteckna som skickat
posted-done = Antecknat: skickat den { $date }. Fristen räknas från den dagen.
posted-date-bad = Ange dagen du skickade brevet: inte i framtiden och inte före brevets datum.
by-post-short = med post (brev att skriva ut)
by-post-note = Ingen e-postadress i katalogen: brevet skickas med post. Setaright gör en PDF att skriva ut.
keep-draft = Behåll som utkast
must-tick = Kryssa i rutan först: inget skickas om du inte har läst hela brevet.
letter-changed = Inte skickat: brevet ändrades efter att den här sidan öppnades. Läs det igen.
letter-sent = Skickat. Meddelandet sparas tillsammans med begäran.

## Countries (ISO codes as the company directory uses them).
country-at = Österrike
country-be = Belgien
country-bg = Bulgarien
country-cy = Cypern
country-cz = Tjeckien
country-de = Tyskland
country-dk = Danmark
country-ee = Estland
country-es = Spanien
country-fi = Finland
country-fr = Frankrike
country-gr = Grekland
country-hr = Kroatien
country-hu = Ungern
country-ie = Irland
country-it = Italien
country-lt = Litauen
country-lu = Luxemburg
country-lv = Lettland
country-mt = Malta
country-nl = Nederländerna
country-pl = Polen
country-pt = Portugal
country-ro = Rumänien
country-se = Sverige
country-si = Slovenien
country-sk = Slovakien
country-is = Island
country-li = Liechtenstein
country-no = Norge
country-ch = Schweiz
country-gb = Storbritannien

## Set-up.
setup-welcome = Välkommen till Setaright
setup-intro = Med det frågar du företag vilka uppgifter de har om dig, och får dem raderade. Allt stannar på den här datorn.
setup-step-countries = Länder
setup-step-mailboxes = Brevlådor
setup-step-details = Dina uppgifter
setup-step-ai = Lokal AI
setup-step-found = Hitta företag (valfritt)
language-menu = Språk
language-machine-short = maskinöversatt
language-machine-note = Det här språket är maskinöversatt och har inte kontrollerats av en person med språket som modersmål.
countries-title = Var har du konton eller avtal?
countries-intro = Först landet där du bor, sedan varje land där du handlar, har ett konto eller tidigare har bott.
country-add = Lägg till ett land …
country-home = hemland
directory-title = Företagsregister
directory-none = Inte nedladdat än. Datenanfragen.de publicerar adresserna till cirka 3 000 företag för begäranden om dataskydd, fria att återanvända (CC0), cirka 2 MB. Att söka i det senare berättar inget för någon server.
directory-have-undated = { $count } företag för dina länder ({ $total } totalt).
directory-download = Ladda ned registret
directory-have = { $count } företag för dina länder ({ $total } totalt), enligt { $date }.
directory-local-note = Registret stannar på den här datorn. Att söka i det berättar inte för någon server vilka företag du tittar på.
mailboxes-title = Dina brevlådor
mailboxes-intro = Lägg till varje brevlåda du har gett till företag, även gamla. Svaren kommer dit du skrev från.
mailboxes-reads-only = Setaright läser bara svar på dina begäranden och ändrar ingenting: inget raderas, flyttas eller markeras som läst.
mailbox-add = Lägg till en brevlåda
mailbox-email = E-postadress
mailbox-password = Lösenord eller applösenord
mailbox-password-note = Sparas i datorns lösenordsförvaring, aldrig i en fil.
mailbox-connect = Anslut och kontrollera
mailbox-hand-only = Ingen anslutning: jag skickar breven från mitt eget e-postprogram
mailbox-checked = Ansluten. Läsning och sändning fungerar; ingenting ändrades i brevlådan.
mailbox-remove = Ta bort
mailbox-none = Ingen brevlåda än.
mailbox-not-email = “{ $email }” är ingen e-postadress.
mailbox-email-first = Skriv först brevlådans e-postadress ovan och klicka sedan igen.
mailbox-exists = { $email } finns redan.
mailbox-needs-name = Ange först ditt namn under “Dina uppgifter”; det är avsändare på varje brev.
how-password = lösenord
how-browser = inloggning i webbläsaren
how-hand-only = ingen anslutning: breven lämnas över till ditt e-postprogram
details-title = Vad kan företag känna igen dig på?
details-intro = Företag söker i sina data med de här uppgifterna. En gammal e-postadress du har glömt kan vara nyckeln till ett helt kundkonto. Sparas bara här; ett brev innehåller bara det du väljer.
kind-name = Namn
kind-email = E-postadresser
kind-address = Postadresser
kind-phone = Telefonnummer
kind-birthdate = Födelsedatum
detail-add = Lägg till
detail-note = Anteckning (valfritt)
detail-remove = Ta bort
ai-title = Hur ska svar etiketteras?
ai-on-desc = De fasta reglerna känner igen tydliga meningar. För resten läser en språkmodell på den här datorn svaret och föreslår en etikett, med meningen den bygger på. Modellen (3 till 5 GB) stannar på den här datorn och körs bara medan den läser ett svar; ingenting lämnar datorn.
ai-off-desc = Tydliga meningar känns igen; allt annat kommer till dig för att läsas och etiketteras. Inget att ladda ned.
setup-back = Tillbaka
setup-next = Nästa
setup-finish = Slutför installationen
setup-later = Du kan ändra allt senare under Inställningar.

## New request.
new-title = Ny begäran
new-intro = Vem vill du skriva till?
search-company = Sök efter ett företag eller varumärke
search-none = Inget företag hittades. Prova ett annat namn, eller visa även företag från andra länder.
search-hint = Sökningen sker bara i registret på den här datorn, för dina länder.
want-title = Vad vill du?
want-access = Berätta vad ni har
want-access-desc = Vilka uppgifter har ni om mig, varifrån och för vad? (art. 15 GDPR)
want-erasure = Radera mina uppgifter
want-erasure-desc = Radera mina uppgifter. (art. 17 GDPR)
draft-button = Skriv begäran
no-email-in-record = Det här företaget har varken e-post- eller postadress i katalogen; Setaright kan inte skriva till det.
need-mailbox = Lägg först till en brevlåda (Inställningar), så att brevet får en avsändare.
send-from = Skicka från
send-from-note = Brevet skickas från den här brevlådan, och svaret kommer tillbaka dit. Bäst är brevlådan med den adress som företaget känner dig på.

## One request.
history-title = Historik
history-sent = { $kind } skickad
history-reply = Svar: { $label }
history-due = Tidsfrist
history-today = I dag
how-computed = Så räknades det ut

## Companies.
companies-title = Företag
companies-count = { $count } företag i registret på den här datorn.
update-check = Sök efter ny version
update-current = Du har den aktuella versionen. Inget laddades ned.
update-new = Ny version från { $date }: { $added } nya, { $changed } ändrade, { $removed } borttagna.
update-apply = Ta den nya versionen
update-applied = Registret uppdaterat. Dina egna rättelser behölls.

## Finding companies in your mailboxes (optional).
found-title = Hitta företag i dina brevlådor
found-intro = Setaright kan ta reda på vilka företag i registret som har skrivit till dig. Bara avsändare och datum för varje meddelande i inkorgen läses: inget ämne, ingen text, inga bilagor. Ingenting ändras, och resultatet stannar på den här datorn tills du raderar det.
found-scan = Läs avsändare och datum
found-scan-again = Läs igen
found-scanning = Läser avsändare …
found-summary = Den { $date } lästes avsändare och datum för { $messages ->
        [one] ett meddelande
       *[other] { $messages } meddelanden
    } i { $mailboxes ->
        [one] en brevlåda
       *[other] { $mailboxes } brevlådor
    }. { $companies ->
        [0] Inget företag i registret finns bland dem.
        [one] Bland dem finns ett företag i registret.
       *[other] Bland dem finns { $companies } företag i registret.
    }
found-col-company = Företag
found-col-wrote-to = Skrev till
found-col-last = Senaste e-post
found-already = Begäran finns
found-no-email = Ingen e-postadress registrerad
found-more = … visa fler
found-not-preticked = Inget är förkryssat: du bestämmer vilket företag som får en begäran.
found-nothing-sent-title = Inget skickas här.
found-nothing-sent = Inget skickas än. Du kontrollerar varje begäran innan den går iväg.
found-draft-button = Skapa utkast
found-none-ticked = Kryssa i minst ett företag.
found-not-in-result = “{ $slug }” finns inte i resultatet.
found-drafted = { $count ->
        [0] Inget utkast skapades.
        [one] Ett utkast skapades.
       *[other] { $count } utkast skapades.
    } Inget skickades; utkasten finns på översikten.
found-skipped-no-email = Varken e-post- eller postadress i katalogen, så inget utkast: { $names }
found-skipped-already = Redan frågat, så inget utkast: { $names }
found-clear = Radera resultatet
found-cleared = Resultatet raderat.
found-empty = Inget företag från registret hittades.
found-need-mailbox = Det här kräver en brevlåda med anslutning. Setaright kan inte läsa brevlådor utan en.
found-need-directory = Läs först in företagsregistret (steget “Länder”, eller under “Företag”).

## Settings.
settings-title = Inställningar
settings-language = Språk
settings-countries = Länder
settings-ai = Etikettera svar
settings-mail-check = Ny e-post
settings-updates = Uppdateringar
update-this-version = Det här är Setaright { $version }.
update-check-now = Kontrollera nu
setting-update-check-on-request = Bara när jag klickar på ”Kontrollera nu”
setting-update-check-weekly = En gång i veckan, när appen öppnas
update-privacy = Setaright frågar GitHub bara efter numret på den senaste versionen. Inget om dig eller dina begäranden skickas, och inget laddas ner eller installeras av sig självt.
update-newest = Du har den senaste versionen ({ $version }).
update-available = Version { $version } har kommit (du har { $current }). Ladda ner den från GitHub och installera den i stället för den här; dina begäranden och inställningar stannar på den här datorn.
update-open-page = Öppna nedladdningssidan
update-failed = GitHub gick inte att nå. Kontrollera internetanslutningen och försök igen.
settings-saved = Sparat.

## How a deadline was worked out, by rule.
rule-one_month_from_receipt = En månad från den dag begäran kom in (art. 12.3 GDPR).
rule-moved_to_next_working_day = Sista dagen föll på en helg eller helgdag, så den flyttas till nästa arbetsdag.
rule-unconfirmed_replies_ignored = Svar som du inte har bekräftat räknas inte.
rule-acknowledgement_does_not_move_the_date = En mottagningsbekräftelse flyttar inte datumet.
rule-closed_by_reply = Ett svar som du har bekräftat avslutar begäran.
rule-overdue = Sista dagen har passerat utan ett svar som avslutar begäran.
rule-extension_notice_within_first_month_three_months_total = Företaget begärde mer tid inom första månaden: tre månader totalt.
rule-extension_notice_after_first_month_not_applied = Företaget begärde mer tid efter att första månaden hade gått; det tillämpas inte.
rule-extension_reasons_not_checked = Om skälen till mer tid håller kontrolleras inte.
rule-id_requested_period_not_running = Företaget bad om identitetsbevis; ingen tid räknas förrän du lämnar det.
rule-id_requested_new_month_from_proof = En ny hel månad räknas från den dag du lämnade identitetsbevis.
rule-id_request_effect_on_period_is_unsettled = Hur en begäran om legitimation påverkar tidsfristen är inte avgjort i lagen; Setaright väljer den försiktiga tolkningen.
rule-clarification_waiting_for_your_answer = Företaget väntar på ditt svar. Den visade tidsfristen förutsätter att klockan fortsätter gå; om en motfråga pausar den är inte avgjort.
rule-clarification_date_shown_both_ways = Det är inte juridiskt avgjort om en motfråga pausade klockan, så båda datumen visas: det första om klockan fortsatte gå, det andra om den stod stilla tills du svarade. Begäran räknas som försenad först efter det senare datumet.
history-due-paused = Tidsfrist om klockan pausades
rule-clarification_requested_effect_on_period_not_modelled = En motfråga kan påverka tidsfristen; Setaright räknar inte med det.

## Texts the engine reports as fixed kinds (A0c)

note-webform = Posten säger att företaget tar emot begäranden via sitt webbformulär.
note-webform-at = Posten säger att företaget tar emot begäranden via sitt webbformulär: { $url }
note-other-medium = Posten säger att företaget vill ha begäranden per { $medium }, inte per e-post.
medium-letter = brev
medium-fax = fax
note-id-document = Posten säger att det här företaget begär en legitimationshandling med varje begäran.
note-wants = Posten anger vad företaget behöver för att identifiera dig: { $list }.
note-optional = { $item } (valfritt)
note-special-text = Posten nämner en särskild begärantext från projektet Datenanfragen.de ({ $names }). Setaright har inte den texten; brevet är det allmänna som hänvisar till GDPR.
note-comment = Kommentar i posten: { $comment }
note-scraped = Postens kvalitet: insamlad av en maskin, inte kontrollerad av en person.
note-imported = Postens kvalitet: hämtad från en annan datamängd.
note-from-list = Från listan: { $source }. Inte kontrollerad av Setaright.

address-from-directory = företagsregistret, post “{ $slug }”
address-from-directory-source = företagsregistret, post “{ $slug }” ({ $source })
address-from-typed = inskriven av dig
address-from-request = adressen som begäran skickades till
address-from-reply = avsändare av svar nr { $number }

text-built-in = Inbyggd text, { $kind }, { $language }
text-own = Din egen text, { $kind }, { $language }
text-edited = { $name }, ändrad av dig
letter-language-de = tyska
letter-language-en = engelska
letter-language-cs = tjeckiska
letter-language-el = grekiska
letter-language-es = spanska
letter-language-fr = franska
letter-language-hr = kroatiska
letter-language-it = italienska
letter-language-nl = nederländska
letter-language-pt = portugisiska
letter-language-ro = rumänska
letter-language-sv = svenska

mail-problem-unreachable = Servern gick inte att nå. Stämmer servernamn och port, och är datorn online?
mail-problem-tls = Den krypterade anslutningen kunde inte upprättas.
mail-problem-login = Leverantören nekade inloggningen: fel lösenord, IMAP avstängt eller så behövs ett applösenord.
mail-problem-sending = Läsning fungerar, men servern för utgående e-post nekade inloggningen.
mail-problem-no-password = Det finns inget lösenord för den här brevlådan i lösenordsförvaringen. Ta bort brevlådan och lägg till den igen.
mail-problem-no-store = Ingen lösenordsförvaring finns på den här datorn (på Linux till exempel GNOME Keyring eller KWallet). Utan en kan Setaright varken spara eller läsa ett lösenord eller en inloggningsnyckel.
mail-problem-other = Kontrollen av brevlådan misslyckades.
mail-problem-detail = Teknisk detalj: { $detail }
provider-unknown = Setaright känner inte till den här leverantörens servernamn. Ange dem under “IMAP / SMTP”.

provider-hint-gmx = Slå först på POP3/IMAP-åtkomst i GMX-inställningarna. GMX stänger av den igen efter lång tids bortovaro.
provider-hint-webde = Slå först på POP3/IMAP-åtkomst i WEB.DE-inställningarna. WEB.DE stänger av den igen efter lång tids bortovaro.
provider-hint-gmail = IMAP är alltid på. Inloggning med lösenord kräver tvåstegsverifiering och ett applösenord; Google rekommenderar inte applösenord.
provider-hint-icloud = Skapa ett appspecifikt lösenord för ditt Apple-konto och använd det här.
provider-hint-t-online = E-postprogram behöver det separata “Passwort für E-Mail-Programme”, som ställs in i Telekoms kundcenter.
provider-hint-mailbox = Användarnamnet är huvudadressen. Vid tvåstegsinloggning behövs ett applikationslösenord.
provider-hint-posteo = Användarnamnet är hela Posteo-adressen. Skapa ett applösenord och använd det för båda servrarna.
provider-hint-microsoft = Microsoft tar inte längre emot lösenord från e-postprogram (sedan 16 september 2024). Använd “Logga in i webbläsaren”: du loggar in på Microsofts egen sida. Slå först i Outlook.com på Inställningar, E-post, Vidarebefordring och IMAP, “Låt enheter och appar använda IMAP”.
provider-hint-yahoo = Skapa ett applösenord i säkerhetsinställningarna för ditt Yahoo- eller AOL-konto och använd det här.
provider-hint-orange = Enligt uppgift: slå på POP/IMAP-åtkomst i kontots säkerhetsinställningar (kan kräva hemmanätverket för Livebox) och skapa lösenordet för e-postprogram från tredje part.
provider-hint-libero = Vid tvåstegsinloggning behöver Libero ett appspecifikt lösenord (“Password Sicura specifica per app”). Enligt uppgift kan IMAP vara begränsat på gratiskonton.
provider-hint-wp = Enligt uppgift: slå på IMAP under Opcje > IMAP/POP; vid tvåstegsinloggning används lösenordet för e-postprogram.
provider-hint-onet = Enligt uppgift: slå på IMAP under Ustawienia > Konto; vid tvåstegsinloggning används ett applösenord.
provider-hint-interia = Enligt uppgift: sätt “korzystam z programu pocztowego” till TAK. Tvåstegsinloggning blockerar enligt uppgift e-postprogram helt.
provider-hint-seznam = Vid tvåstegsinloggning behöver Seznam ett separat åtkomstlösenord för e-postprogram. Webbläsarinloggning finns hos Seznam men finns inte i Setaright än.
provider-hint-tuta = Tuta släpper inte in något e-postprogram i brevlådan. Välj “Ingen anslutning”: Setaright förbereder varje brev och du skickar det från Tuta.
provider-hint-proton = Proton släpper in e-postprogram bara via Proton Bridge på betalda abonnemang. Utan det, välj “Ingen anslutning”.

## What the engine refuses, in your words (A0c).
problem-other = Det fungerade inte.
problem-detail-not-yours = Den här uppgiften är inte en av dina, eller så finns den med i varje brev ändå.
problem-already-sent = Det här brevet har redan skickats och kan inte ändras.
problem-saved-for-mail-program = Det här brevet sparades för ditt e-postprogram och kan inte ändras längre. Gör ett nytt utkast.
problem-details-requests-only = Uppgifter kan bara väljas för begäranden om tillgång och radering.
problem-draft-edited = Det här brevet stämmer inte längre med sin text: det har redigerats, eller texten eller dina uppgifter har ändrats sedan dess. Gör ett nytt utkast för att välja uppgifter.
problem-answer-gap = Brevet har fortfarande den markerade luckan. Skriv först ditt svar där; sedan kan det skickas.
problem-no-details-place = Din egen brevtext har ingen plats för fler uppgifter. Skriv { "{{details}}" } på en egen rad där de ska stå.
problem-letter-needs-name = Brevet behöver ditt namn. Lägg till det under “Dina uppgifter”.
problem-letter-needs-address = Brevet behöver din postadress. Lägg till den under “Dina uppgifter”.
problem-letter-needs-company = Brevet behöver företagets namn.
problem-empty = Skriv något först.
problem-detail-kind = Setaright känner inte till den här sortens uppgift.
problem-not-email = “{ $value }” är ingen e-postadress.
problem-detail-exists = “{ $value }” finns redan.
problem-directory-empty = Företagsregistret är tomt. Läs in det under “Företag”.
problem-record-no-email = Katalogen har varken e-post- eller postadress för { $company }; Setaright kan inte skriva till det. Inget skrevs.
problem-publisher-http = Datenanfragen.de svarade med felet HTTP { $code }. Ingenting ändrades.
problem-directory-shrank = Den nya versionen har bara { $new } företag mot { $now } nu. Det ser trasigt ut, så ingenting ändrades.
problem-directory-unreadable = Det publicerade registret kunde inte läsas. Ingenting ändrades.
problem-not-overdue = Den här begäran är inte försenad än. En påminnelse erbjuds när tidsfristen har gått ut.
problem-no-connection = Brevlådan { $account } har ingen anslutning; Setaright kan inte skicka från den. Skicka brevet från ditt eget e-postprogram.
directory-problem = Registret kunde inte läsas in. Är datorn online?

## Local AI in the app (A6).
ai-read = { $count ->
        [one] Den lokala AI:n läste ett svar som de fasta reglerna lämnade öppet.
       *[other] Den lokala AI:n läste { $count } svar som de fasta reglerna lämnade öppna.
    } Dess förslag räknas först när du godtar dem.
ai-no-model = Lokal AI är på, men ingen modell är inställd (Inställningar). Det de fasta reglerna lämnar öppet väntar på dig utan förslag.
ai-not-started = Den lokala AI:n kunde inte startas. Det de fasta reglerna lämnar öppet väntar på dig utan förslag.
ai-model-ready = Modell: { $file } ({ $size } GB), på den här datorn. Den startas bara när ett svar behöver den och stoppas efteråt.
ai-model-missing = Ingen modell inställd än. Ladda ned en med ett klick, eller ange sökvägen till en modellfil (.gguf).
ai-no-runner = Programmet llama.cpp (“llama-server”) hittades inte på den här datorn.
ai-engine-packed = AI-program: llama.cpp { $version }, inbyggt i appen.
ai-engine-other = AI-program: llama.cpp { $version }, från { $path }.
ai-model-no-file = Det finns ingen fil på { $path }.
ai-model-path = Modellfil (.gguf)
ai-model-save = Spara

## Record notes next to a letter (A9).
letter-record-notes = Vad företagsregistret säger
letter-record-notes-hint = Bara för din information: Setaright ändrar ingenting i brevet på grund av det.

## Server settings from Thunderbird's database (M6).
mailbox-checked-ispdb = Ansluten. Läsning och sändning fungerar; ingenting ändrades i brevlådan. Serverinställningarna kommer från Thunderbirds databas ({ $provider }); inloggningen nyss bekräftade dem.
mailbox-ispdb-unchecked = Serverinställningarna kommer från Thunderbirds databas ({ $provider }) och har inte kontrollerats av Setaright. Du kan ange andra under “IMAP / SMTP”.

## Browser sign-in in the app (M1).
signin-button = Logga in i webbläsaren
signin-microsoft = Logga in med Outlook.com / Hotmail
signin-google = Logga in med Gmail
signin-no-address = Leverantören sa inte vilken adress du loggade in med. Inget sparades. Skriv adressen ovan och logga in igen.
signin-other-address = Du loggade in som { $signed } men skrev { $typed } ovan. Inget sparades. Töm fältet eller skriv adressen du loggade in med.
signin-waiting = Väntar på inloggningen i webbläsaren …
signin-note = För Outlook.com, Hotmail, Live och Gmail: du loggar in på leverantörens egen sida. Setaright ser aldrig ditt lösenord; lösenordsförvaringen håller bara en inloggningsnyckel, som du när som helst kan återkalla hos leverantören.
signin-not-offered = Setaright har ingen webbläsarinloggning för { $email }. Använd ett lösenord eller ett applösenord.
signin-not-registered = Inloggning med { $provider } kommer när Setaright har registrerats där som app. Tills dess, välj “Ingen anslutning” och skicka breven från ditt eget e-postprogram.
signin-failed = Webbläsarinloggningen fungerade inte. Ingenting sparades.
signin-no-refresh = Leverantören gav ingen varaktig inloggningsnyckel. Ingenting sparades.
mailbox-signed-in = Inloggad ({ $provider }). Läsning och sändning fungerar; ingenting ändrades i brevlådan. Setaright såg aldrig ditt lösenord.
problem-signin-timeout = Webbläsarinloggningen blev inte klar inom 5 minuter. Ingenting sparades.
problem-signin-mismatch = Svaret från webbläsaren hörde inte till den här inloggningen. Ingenting sparades.
problem-signin-refused = Leverantören nekade inloggningen ({ $code }). Ingenting sparades.

## Downloading the model, only on a click (A6).
ai-download = Ladda ned modell: { $name } ({ $size } GB)
ai-download-licence = Gemma 4 från Google DeepMind, Apache License 2.0. Den laddas bara ned när du klickar, direkt från Hugging Face, och kontrolleras före användning. Hugging Face ser bara den här datorns adress.
ai-download-progress = { $done } av { $total } GB nedladdat
ai-download-cancel = Stoppa
ai-download-cancelled = Stoppat. Nästa klick fortsätter där det slutade.
ai-download-done = Modellen är nedladdad och kontrollerad. Lokal AI är redo.
ai-download-failed = Modellen kunde inte laddas ned.
ai-download-running = En modell laddas redan ned.
ai-model-delete = Radera modellfilen ({ $size } GB)
ai-model-deleted = Modellfilen raderad.

## Changing a letter yourself.
letter-edit = Ändra texten
letter-edit-save = Spara ändringar
letter-edit-cancel = Avbryt
letter-edit-note = Du ändrar bara det här enda brevet; den inbyggda texten förblir som den är. Därefter läser du hela brevet igen innan det kan skickas.
letter-edit-subject = Ämne
letter-edited = Brevet ändrat. Läs allt igen.
problem-subject-empty = Brevet behöver ett ämne.
problem-body-empty = Brevet behöver en text under ämnet.
problem-placeholder = Brevet innehåller fortfarande platshållare med {"{{"}. Skriv ut uppgifterna.
problem-too-long = Brevet är för långt.

## Your own letter texts.
settings-letter-texts = Brevtexter
own-texts-intro = Du kan ersätta varje inbyggd brevtext med din egen. Den används för alla nya brev av den sorten; brev som redan är skrivna förblir som de är. Setaright fyller i platshållarna när det skriver ett brev.
own-text-tag = egen text
built-in-text-tag = inbyggd
own-text-edit = Redigera
own-text-placeholders = Platshållare som det här brevet kan fylla i:
own-text-save = Spara som min egen text
own-text-reset-button = Använd den inbyggda texten igen
own-text-saved = Egen text sparad. Nya brev av den här sorten använder den.
own-text-reset = Den inbyggda texten används igen.
own-text-note-name = Obs: texten använder inte {"{{name}}"}, så den säger inte vem du är.
own-text-note-details = Obs: texten använder inte {"{{details}}"}; uppgifter du väljer för ett brev (till exempel en gammal e-postadress) kan inte komma med.
own-text-note-request-date = Obs: påminnelsen använder inte {"{{request_date}}"}, så den säger inte vilken begäran den gäller.
problem-unclosed = Texten har en {"{{"} utan avslutande {"}}"}.
problem-unknown-placeholder = { $name } är ingen platshållare som det här brevet kan fylla i.
check-mail-running = Brevlådorna läses just nu. Försök igen om en stund.

## Encryption and recovery key.
recovery-title = Din återställningsnyckel
recovery-intro = Dina data i Setaright är krypterade. Nyckeln finns i datorns lösenordsförvaring; du behöver inte skriva något. Skriv ned de här 24 orden på papper och förvara dem säkert: bara med dem kan dina data öppnas igen om lösenordsförvaringen går förlorad eller du byter dator.
recovery-warning = Utan lösenordsförvaringen och utan de här orden kan dina data inte läsas längre. Ingen kan då återställa dem, inte heller vi. Originalen av dina brev och svar finns kvar i din brevlåda.
recovery-confirm-check = Jag har skrivit ned de 24 orden.
recovery-continue = Fortsätt
restore-title = Lås upp dina data
restore-intro = Dina data är krypterade, men nyckeln finns inte i datorns lösenordsförvaring, till exempel efter ett byte till en annan dator. Ange dina 24 ord, åtskilda av mellanslag.
restore-button = Lås upp
restore-done = Upplåst. Nyckeln finns i datorns lösenordsförvaring igen.
problem-recovery-invalid = Det här är inte 24 giltiga återställningsord. Kontrollera varje ord.
problem-recovery-wrong = De här orden öppnar inte dessa data. Hör de till en annan installation?

## Deleting stored replies.
reply-delete = Radera det här svaret
reply-delete-confirm = Radera? Setaright glömmer det här svaret och dess etikett. Originalet finns kvar i din brevlåda.
reply-delete-yes = Ja, radera
reply-delete-no = Avbryt
reply-deleted = Svaret raderat. Originalet finns kvar i din brevlåda.
settings-stored-replies = Sparade svar
replies-delete-all = Radera alla sparade svar
replies-delete-all-confirm = Radera alla? Setaright glömmer varje svar och dess etikett; dina begäranden, brev och tidsfrister finns kvar. Originalen finns kvar i dina brevlådor.
replies-deleted-all = { $count ->
        [0] Inga svar var sparade.
        [one] Ett svar raderat.
       *[other] { $count } svar raderade.
    } Originalen finns kvar i dina brevlådor.
replies-keep-note = Setaright raderar ingenting av sig självt. Svar förblir sparade tills du raderar dem.
search-all-countries = Visa även företag från andra länder

## Two more fixed labels (L3, 12 Nov 2026).
label-undeliverable = Inte levererad
label-undeliverable-desc = En e-postserver rapporterar att begäran inte kunde levereras. Företaget kan aldrig ha fått den.
label-portal_requested = Hänvisar till ett formulär eller en portal
label-portal_requested-desc = Företaget ber om att begäran görs via ett webbformulär, en portal eller en annan kanal.
rule-undeliverable_period_not_running = Begäran levererades inte: ingen tidsfrist löper förrän du skickar den igen.
rule-portal_requested_does_not_move_the_date = Att hänvisa till ett formulär eller en portal ändrar inte tidsfristen.
status-undeliverable = Inte levererad
extra-title = Fler företagslistor
extra-intro = Listor med dataskyddskontakter för andra länder, från offentliga källor. En lista hämtas först när du klickar, direkt från platsen där den publiceras, och sparas på den här datorn. Setaright har inte kontrollerat dess poster; om huvudregistret har företaget används dess post.
extra-cnil-name = Frankrike: organisationer med ett dataskyddsombud (CNIL)
extra-cnil-about = Cirka 34 MB. Endast adresser till en funktion, som dpo@, sparas; adresser som kan nämna en person och telefonnummer utelämnas.
extra-mddr-name = Nederländerna: My Data Done Right
extra-mddr-about = Cirka 2 MB, hämtat i små delar. Delvis föråldrat.
extra-load = Ladda ned
extra-reload = Ladda ned igen
extra-remove = Ta bort
extra-loading = Laddar ned … det kan ta en minut.
extra-have = Organisationer: { $count }. Källa: { $source }
extra-loaded = Klart. Övertagna organisationer: { $count }.
extra-removed = Listan togs bort från den här datorn.
notices-title = Meddelanden om öppen källkod
notices-intro = Setaright är byggt med programvara med öppen källkod och använder öppna data. Här finns deras namn och licenser.
notices-show = Visa
rule-three_months_dsg_ekd = Tre månader från den dag begäran kom fram (§ 16.3 DSG-EKD, kyrkans dataskyddslag).
rule-extension_not_applied_dsg_ekd = Mer tid enligt kyrkolagen beräknas inte: datumet står kvar.
extra-maybe-newer = data.gouv.fr uppdaterar listan varje månad; det kan finnas en nyare version. Hämta den igen för att få den.
about-title = Om Setaright
about-free = Setaright är gratis och öppen källkod. Om det hjälper dig kan du stödja arbetet med det.
about-support = Stöd projektet

## Redesigned screens.
nav-home = Hem
ask-company = + Fråga ett företag
ask-by-name = Sök ett företag efter namn
ask-title = Fråga ett företag
ask-intro = Sök efter namn, eller
back-home = ← Hem
choose-address = Välj en adress
connect-title = Vilka företag har dina uppgifter?
connect-intro = Anslut den brevlåda du använder för köp och konton. Setaright visar företagen som skriver till dig. Du väljer vem som får en begäran.
connect-privacy = Bara avsändare och datum för varje meddelande läses, aldrig texten. Allt stannar på den här datorn. Med Outlook.com och Gmail loggar du in på deras egen sida; Setaright ser aldrig ditt lösenord.
connect-skip = Hoppa över: jag väljer företag efter namn
country-home-question = Var bor du?
country-others = Andra länder där du handlar eller har konton
find-in-mailbox = välj bland företagen i din brevlåda
found-heading = Företag som skriver till dig: { $count }
found-scanning-note = Bara avsändare och datum. Det tar ungefär en minut.
found-show-all = Visa { $count } till
found-tick = Kryssa i dem du vill fråga. Inget skickas än.
found-wrote = senast { $date } · meddelanden: { $count }
goes-to = Går till { $address }
helper-title = Svarshjälp
helper-use = Använd svarshjälpen
helper-settings-intro = Svarshjälpen läser företagens svar på den här datorn och föreslår vad de betyder. Du bekräftar alltid själv. Ingen e-post lämnar datorn.
helper-offer-title = Ditt första svar har kommit
helper-offer-text = En svarshjälp kan läsa företagens svar och säga vad de betyder. Den körs på den här datorn, så ingen e-post lämnar den. En nedladdning på cirka 3 GB.
helper-by-hand = Jag sorterar själv
helper-download = Ladda ned svarshjälpen
helper-downloading = Svarshjälpen laddas ned …
home-empty-title = Inga förfrågningar än
home-empty-intro = Hitta företagen som skriver till dig, eller fråga ett efter namn.
home-tab-all = Alla
home-tab-needs = Behöver dig
home-tab-wait = Väntar
home-tab-done = Klara
later = Senare
letter-included = Vad som ingår
looks-like = Det här ser ut som
something-else = Nej, det är något annat
what-does-it-say = Vad säger svaret?
mailbox-other = Annan brevlåda (Telia, Bredband2 …)
no-email-has-post = Ingen e-postadress finns registrerad. Skriv in en, eller skicka ett brev med posten.
no-reply-warning = Det här ser ut som en no-reply-adress. Kanske läser ingen det du skickar dit.
prepare-requests = Förbered förfrågningar: { $count }
privacy-policy-tip = Tips: företagets integritetspolicy brukar ange rätt adress.
request-kept = Sparad som utkast. Du hittar den under Hem.
request-n-of = Begäran { $n } av { $total }
request-skip = Hoppa över
search-label = Företagets namn
sender-choice = { $address } · meddelanden: { $count }
senders-found = Hittade i din brevlåda. Välj en:
settings-more = Mer
setup-step-of = Steg { $step } av { $steps }
typed-example = t.ex. privacy@foretag.example
typed-label = Skicka begäran till den här e-postadressen
welcome-title = Ta tillbaka dina uppgifter
welcome-intro = Setaright frågar företag vad de vet om dig, eller ber dem radera det, och håller koll på svaren. Det körs bara på den här datorn.
who-title = Vem frågar?
who-intro = Företag behöver ditt namn och din adress för att hitta dig. Du skriver in det en gång; det stannar på den här datorn.
who-name = Fullständigt namn
who-street = Gata och nummer
who-postcode = Postnummer
who-town = Ort
who-needed = Fyll i namn, gata och ort.
who-continue = Visa förfrågningarna
who-optional = Frivilligt: hjälp företag att hitta dig
who-optional-note = De tas med i varje ny begäran, så att företaget även kan hitta äldre uppgifter. Du kan kryssa ur dem i varje begäran.
who-former = En tidigare adress
who-former-example = t.ex. Gamla gatan 5, 111 22 Stockholm
who-former-note = tidigare adress
who-other = En annan e-postadress du har använt
who-other-example = t.ex. anna1987@hotmail.se
write-by-post = Skicka hellre ett brev med posten
write-to-address = Skriv en begäran till den här adressen
who-now = Ditt namn och din nuvarande adress
who-save = Spara och granska förfrågningarna
who-missing = Fyll i det här.
who-email-bad = Det här är ingen e-postadress.
who-remove = Ta bort
who-other-addresses = Tidigare adresser
who-add-address = Lägg till en tidigare adress
who-other-emails = Andra e-postadresser du har använt
who-add-email = Lägg till en e-postadress
home-find-button = Hitta företag i min inkorg
draft-delete = Ta bort förfrågan
draft-delete-confirm = Klicka igen för att ta bort
draft-delete-note = Den skickades aldrig, så företaget får inte veta något.
draft-deleted = Förfrågan borttagen.
draft-delete-sent = En skickad förfrågan finns kvar och kan inte tas bort.
address-from-directory-short = Från katalogen { $source }
request-next-running = Företaget har till { $date } på sig att svara. När svaret kommer visar Setaright det här.
request-next-reply = Ett svar har kommit. Läs det och bekräfta vad det säger.
request-next-overdue = Tidsfristen har gått ut utan fullständigt svar. Nästa steg brukar vara en påminnelse.
request-next-waiting = Företaget behöver något från dig innan det svarar. Läs dess senaste svar.
request-next-question = Företaget har ställt en fråga till dig. Skriv ditt svar, för in det i den markerade luckan, kontrollera det och skicka det. Tills du svarar kan Setaright inte veta om företagets klocka går.
request-next-closed = Den här begäran är avslutad. Det finns inget mer att göra.
reply-to-request = Visa begäran
provider-guide-title = Innan du ansluter { $provider }
provider-guide-empty = Skriv din e-postadress ovan så visar Setaright vad du först behöver slå på hos din leverantör.
provider-steps-gmx =
    Logga in på gmx.net från en dator. Klicka på cirkeln med dina initialer och sedan på ”E-Mail-Einstellungen”.
    Under ”E-Mail empfangen” öppnar du ”POP3/IMAP” och slår på ”POP3- und IMAP-Zugriff erlauben”.
    Med tvåstegsinloggning: under ”Account verwalten”, ”Login & Sicherheit”, ”App-Passwörter” skapar du ett applösenord och skriver det nedan i stället för ditt GMX-lösenord.
    GMX stänger av åtkomsten efter lång tid utan användning. Om Setaright senare inte kan ansluta, slå på den igen.
provider-steps-webde =
    Logga in på web.de från en dator. Klicka på cirkeln med dina initialer och sedan på ”E-Mail-Einstellungen”.
    Under ”E-Mail empfangen” öppnar du ”POP3/IMAP” och slår på ”POP3- und IMAP-Zugriff erlauben”.
    Med tvåstegsinloggning: under ”Account verwalten”, ”Login & Sicherheit”, ”App-Passwörter” skapar du ett applösenord och skriver det nedan i stället för ditt WEB.DE-lösenord.
    WEB.DE stänger av åtkomsten efter lång tid utan användning. Om Setaright senare inte kan ansluta, slå på den igen.
provider-steps-gmail =
    Enklast: använd Gmail-knappen ovan. Då behövs inget lösenord här.
    För lösenord i stället: slå på tvåstegsverifiering i ditt Google-konto.
    Skapa ett applösenord på myaccount.google.com/apppasswords och skriv det nedan.
provider-steps-icloud =
    Logga in på account.apple.com. Tvåfaktorsautentisering måste vara på.
    Under ”Sign-In and Security” väljer du ”App-Specific Passwords” och skapar ett.
    Skriv det lösenordet nedan, inte lösenordet till ditt Apple-konto.
provider-steps-mailbox =
    I mailbox.org klickar du på kugghjulet och sedan ”Alle Einstellungen”, ”Sicherheit”, ”E-Mail-App-Passwörter”.
    Skapa ett lösenord för IMAP och SMTP och skriv det nedan. Med tvåstegsinloggning krävs det; annars fungerar även ditt vanliga lösenord.
provider-steps-t-online =
    Logga in i Telekom Kundencenter. Öppna ”Profil verwalten”, ”Login-Daten”, ”Weitere Passwörter”.
    Ställ in ”Passwort für E-Mail-Programme” där. Det bör inte vara samma som ditt inloggningslösenord hos Telekom. Skriv det nedan.
    Från utlandet låter Telekom dig skicka och ta emot e-post bara i sin egen Mail-app eller E-Mail Center, så Setaright kanske inte kan ansluta när du reser.
provider-steps-posteo =
    Öppna inställningarna i Posteos webbmail, sedan ”My account”, ”Password and security”.
    Skapa ett under ”App passwords” och bekräfta med ditt Posteo-lösenord. Kopiera det direkt: Posteo visar det bara en gång.
    Skriv det nedan. Om ”extra skydd för e-postkontot” (”additional email account protection”) är på behöver du det; annars fungerar också ditt vanliga Posteo-lösenord.
provider-steps-yahoo =
    Öppna säkerhetssidan för ditt Yahoo-konto: login.yahoo.com/account/security.
    Under ”External connections” väljer du ”Create app password”, ger det ett namn och skapar det.
    Skriv det lösenordet nedan.

suggest-button = Föreslå svar
suggest-intro = Svarshjälpen på den här datorn kan föreslå svar på företagets fråga. Du väljer ett och kan fortfarande ändra det. Ingenting skickas.
suggest-working = Svarshjälpen läser frågan. Det kan ta en minut.
suggest-pick = Använd det här svaret
suggest-not-possible = Svar kan bara föreslås för ett oskickat svar på ett företags fråga.
suggest-no-helper = Svarshjälpen är inte påslagen. Slå på den i inställningarna för att få föreslagna svar, eller skriv svaret själv.
suggest-failed = Svarshjälpen kunde inte föreslå något svar den här gången. Skriv det själv.
