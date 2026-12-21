# Machine-translated from en.ftl on 12 November 2026; not yet reviewed by a native speaker.

app-name = Setaright

## The nine fixed labels for a company's reply, with one line each.
label-auto_reply = Automatisk svar
label-auto_reply-desc = Fraværsbesked eller automatisk kvittering.
label-acknowledged = Modtagelse bekræftet
label-acknowledged-desc = Virksomheden har modtaget anmodningen, intet mere.
label-id_requested = Legitimation bedt om
label-id_requested-desc = Virksomheden vil have bevis på, hvem du er.
label-clarification_requested = Modspørgsmål
label-clarification_requested-desc = Virksomheden har brug for en oplysning fra dig.
label-extension_claimed = Mere tid krævet
label-extension_claimed-desc = Virksomheden forlænger fristen.
label-answered = Besvaret
label-answered-desc = Virksomheden har givet oplysningerne.
label-refused = Afvist
label-refused-desc = Virksomheden afviser anmodningen.
label-deleted = Slettet
label-deleted-desc = Virksomheden bekræfter sletningen.
label-unclear = Uklart
label-unclear-desc = Passer ikke til nogen af de øvrige.

## Kinds of letter.
kind-access = Anmodning om indsigt
kind-erasure = Anmodning om sletning
kind-reminder = Påmindelse
kind-id_reply = Svar på anmodningen om legitimation
kind-clarification_reply = Svar på virksomhedens spørgsmål

## Where a request stands.
due-on = Frist { $date }
overdue-days = { $days ->
    [one] { $days } dag over fristen
   *[other] { $days } dage over fristen
}
days-left = { $days ->
    [one] { $days } dag tilbage
   *[other] { $days } dage tilbage
}
waiting-for-proof = Venter på dit identitetsbevis
closed = Lukket
overdue-note = "Over fristen" angiver, hvad kalenderen siger, ikke at en virksomhed har brudt loven.

## Who decided a label.
decided-rules = Regler
decided-model = Lokal AI
decided-person = Dig
decided-nobody = Ingen
confirmed-by-you = bekræftet af dig
not-confirmed = ikke bekræftet

## Settings.
setting-local-ai-on = Faste regler og lokal AI
setting-local-ai-off = Kun faste regler, uden AI
setting-mail-check-on-request = Kun når jeg klikker på "Hent post"
setting-mail-check-every-6-hours = Ved start og hver 6. time

## Sending.
send-button = Send til { $company }
read-all-checkbox = Jeg har læst hele anmodningen.
nothing-sent = Intet er sendt.

## Dates. Months and weekdays by number (1 = January, 1 = Monday).
month-1 = januar
month-2 = februar
month-3 = marts
month-4 = april
month-5 = maj
month-6 = juni
month-7 = juli
month-8 = august
month-9 = september
month-10 = oktober
month-11 = november
month-12 = december
month-name-1 = januar
month-name-2 = februar
month-name-3 = marts
month-name-4 = april
month-name-5 = maj
month-name-6 = juni
month-name-7 = juli
month-name-8 = august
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
weekday-1 = mandag
weekday-2 = tirsdag
weekday-3 = onsdag
weekday-4 = torsdag
weekday-5 = fredag
weekday-6 = lørdag
weekday-7 = søndag
date-short = { $day }. { $month }
date-medium = { $day }. { $month } { $year }
date-long = { $weekday } den { $day }. { $month } { $year }

## Navigation and the top bar.
nav-overview = Overblik
nav-new = Ny anmodning
nav-companies = Virksomheder
nav-details = Dine oplysninger
nav-settings = Indstillinger
check-mail = Hent post
checked-at = Post sidst hentet kl. { $time }
checked-never = Post endnu ikke hentet
check-mail-done = { $count ->
    [0] Ingen nye svar.
    [one] 1 nyt svar.
   *[other] { $count } nye svar.
}

## Overview.
overview-title = { $count ->
    [0] Intet kræver dig i dag
    [one] Én ting kræver dig i dag
   *[other] { $count } ting kræver dig i dag
}
todo-reply = { $company } har svaret.
todo-reply-suggest = { $company } har svaret. Den lokale AI foreslår "{ $label }".
todo-reply-when = Svar fra { $date }
todo-reply-action = Læs svaret
todo-overdue = Fristen hos { $company } udløb { $date }.
todo-overdue-when = Seneste svar: { $label }, { $date }
todo-overdue-when-none = Intet svar indtil nu
todo-overdue-action = Skriv en påmindelse
todo-answer-action = Skriv dit svar
todo-draft = Dit brev til { $company } er ikke sendt.
todo-draft-when = Udkast fra { $date }
todo-draft-action = Tjek og send
home-action-view = Vis
your-requests = Dine anmodninger
count-open-done = Åbne { $open }   Færdige { $done }
column-company = Virksomhed
column-status = Status
today-marker = i dag
sub-sent = { $kind }, sendt { $date }
sub-draft = { $kind }, udkast fra { $date }
lane-not-sent = endnu ikke sendt
deadline-on = Frist { $date }
status-reply-waits = Svar venter på dig
status-not-sent = Ikke sendt
status-answered-on = den { $date }, { $who }
legend-running = Frist løber
waiting-for-answer = Venter på dit svar
legend-overdue = Frist overskredet
legend-reply-confirmed = Svar, bekræftet af dig
legend-reply-waiting = Svar, venter på dig
no-requests = Ingen anmodninger endnu. Lav en under "Ny anmodning".

## Reply review.
reply-title = Svar fra { $company }
reply-meta-from = Fra
reply-meta-on = Dato
reply-meta-subject = Emne
label-heading = Mærkat
ai-suggests = Den lokale AI foreslår
suggestion-basis = Baseret på den markerede sætning. Det tæller ikke, før du er enig.
accept-suggestion = Ja, { $label }
classify-otherwise = Vælg en anden mærkat
confirm-label = Bekræft: { $label }
set-label = Sæt denne mærkat
marked-note = Mærkaten bygger på den markerede sætning.
quote-outside = Citatet står ikke i teksten ovenfor; det stammer fra emnelinjen eller et header-felt: { $quote }
quote-removed-note = Dit eget brev, som er citeret under svaret, er skjult.
hidden-text-note = Denne e-mail skjuler tekst, som et mailprogram ikke ville vise. Den er ikke læst. Der står:
no-suggestion-note = De faste regler fandt ingen tydelig sætning. Læs svaret og vælg selv.
labels-fixed-note = Kun bekræftede mærkater flytter en frist eller lukker en anmodning. Mærkaterne er en fast liste; Setaright giver ingen råd om, hvad du skal gøre derefter.
label-saved = Mærkat gemt.
back-to-overview = Overblik

## Letter.
letter-not-sent = Endnu ikke sendt
letter-sent-on = Sendt den { $date }
field-to = Til
field-from = Fra
field-subject = Emne
field-address-from = Adresse fra
field-text = Brevtekst
letter-whole = Teksten ovenfor er hele beskeden. Kun dit navn, din adresse, virksomheden, datoer og de oplysninger, du har sat kryds ved, er indsat i brevteksten; Setaright skriver eller ændrer ingen sætninger.
letter-details-title = Disse oplysninger kommer med i brevet
letter-details-always = Dit navn og din nuværende adresse er altid med.
letter-details-minimal = Kun så meget, som virksomheden skal bruge for at finde dig. Det, du ikke sætter kryds ved, får den ikke at vide.
letter-details-none = Ingen yderligere oplysninger gemt. Under “Dine oplysninger” kan du tilføje gamle e-mailadresser og tidligere adresser.
letter-details-sender = adressen, som brevet sendes fra
letter-details-updated = Brevet er ændret. Læs det igen i sin helhed.
goes-via = Det sendes fra din postkasse { $account } ({ $host }).
goes-by-post = Dette firma har ingen e-mailadresse i kataloget, så brevet sendes med posten. Setaright gemmer det som PDF: udskriv det, skriv under og send det.
pdf-button = Gem som PDF til udskrift
pdf-saved = Gemt som { $file }. Udskriv det, skriv under og send det, og notér derefter dagen, du sendte det.
posted-title = Sendt?
posted-intro = Fristen på en måned regnes fra den dag, du sender brevet.
posted-label = Sendt den
posted-button = Notér som sendt
posted-done = Noteret: sendt den { $date }. Fristen regnes fra den dag.
posted-date-bad = Angiv den dag, du sendte brevet: ikke i fremtiden og ikke før brevets dato.
by-post-short = med posten (brev til udskrift)
by-post-note = Ingen e-mailadresse i kataloget: brevet sendes med posten. Setaright laver en PDF til udskrift.
keep-draft = Behold som udkast
must-tick = Sæt først kryds i feltet: der sendes intet, medmindre du har læst hele brevet.
letter-changed = Ikke sendt: brevet blev ændret, efter at denne skærm blev åbnet. Læs det igen.
letter-sent = Sendt. Beskeden gemmes sammen med anmodningen.

## Countries (ISO codes as the company directory uses them).
country-at = Østrig
country-be = Belgien
country-bg = Bulgarien
country-cy = Cypern
country-cz = Tjekkiet
country-de = Tyskland
country-dk = Danmark
country-ee = Estland
country-es = Spanien
country-fi = Finland
country-fr = Frankrig
country-gr = Grækenland
country-hr = Kroatien
country-hu = Ungarn
country-ie = Irland
country-it = Italien
country-lt = Litauen
country-lu = Luxembourg
country-lv = Letland
country-mt = Malta
country-nl = Holland
country-pl = Polen
country-pt = Portugal
country-ro = Rumænien
country-se = Sverige
country-si = Slovenien
country-sk = Slovakiet
country-is = Island
country-li = Liechtenstein
country-no = Norge
country-ch = Schweiz
country-gb = Storbritannien

## Set-up.
setup-welcome = Velkommen til Setaright
setup-intro = Med det spørger du virksomheder, hvilke oplysninger de har om dig, og får dem slettet. Alt bliver på denne computer.
setup-step-countries = Lande
setup-step-mailboxes = Postkasser
setup-step-details = Dine oplysninger
setup-step-ai = Lokal AI
setup-step-found = Find virksomheder (valgfrit)
language-menu = Sprog
language-machine-short = maskinoversat
language-machine-note = Dette sprog er maskinoversat og er endnu ikke kontrolleret af en med sproget som modersmål.
countries-title = Hvor har du konti eller aftaler?
countries-intro = Først det land, du bor i, derefter hvert land, hvor du handler, har en konto eller tidligere har boet.
country-add = Tilføj et land …
country-home = hjemland
directory-title = Virksomhedsregister
directory-none = Ikke hentet endnu. Datenanfragen.de udgiver adresserne på ca. 3.000 virksomheder til databeskyttelsesanmodninger, frit at genbruge (CC0), ca. 2 MB. Når du søger i det senere, fortæller det ingen server noget.
directory-have-undated = { $count } virksomheder for dine lande ({ $total } i alt).
directory-download = Hent registret
directory-have = { $count } virksomheder for dine lande ({ $total } i alt), pr. { $date }.
directory-local-note = Registret bliver på denne computer. Når du søger i det, får ingen server at vide, hvilke virksomheder du kigger på.
mailboxes-title = Dine postkasser
mailboxes-intro = Tilføj hver postkasse, du har oplyst til virksomheder, også gamle. Svarene kommer dertil, hvor du skrev fra.
mailboxes-reads-only = Setaright læser kun svar på dine anmodninger og ændrer intet: intet slettes, flyttes eller markeres som læst.
mailbox-add = Tilføj en postkasse
mailbox-email = E-mailadresse
mailbox-password = Adgangskode eller app-adgangskode
mailbox-password-note = Gemt i denne computers adgangskodelager, aldrig i en fil.
mailbox-connect = Forbind og tjek
mailbox-hand-only = Ingen forbindelse: jeg sender brevene fra mit eget mailprogram
mailbox-checked = Forbundet. Læsning og afsendelse virker; intet er ændret i postkassen.
mailbox-remove = Fjern
mailbox-none = Ingen postkasse endnu.
mailbox-not-email = “{ $email }” er ikke en e-mailadresse.
mailbox-email-first = Skriv først postkassens e-mailadresse ovenfor, og klik så igen.
mailbox-exists = { $email } findes allerede.
mailbox-needs-name = Skriv først dit navn under “Dine oplysninger”; det er afsender på hvert brev.
how-password = adgangskode
how-browser = login i browseren
how-hand-only = ingen forbindelse: brevene afleveres til dit mailprogram
details-title = Hvad kan virksomheder kende dig på?
details-intro = Virksomheder søger i deres data med disse oplysninger. En gammel e-mailadresse, du har glemt, kan være nøglen til en hel kundekonto. Gemmes kun her; et brev indeholder kun det, du vælger.
kind-name = Navne
kind-email = E-mailadresser
kind-address = Postadresser
kind-phone = Telefonnumre
kind-birthdate = Fødselsdato
detail-add = Tilføj
detail-note = Note (valgfri)
detail-remove = Fjern
ai-title = Hvordan skal svar mærkes?
ai-on-desc = De faste regler genkender tydelige sætninger. For resten læser en sprogmodel på denne computer svaret og foreslår en mærkat med den sætning, den bygger på. Modellen (3 til 5 GB) bliver på denne computer og kører kun, mens den læser et svar; intet forlader computeren.
ai-off-desc = Tydelige sætninger genkendes; alt andet kommer til dig, så du kan læse og mærke det. Intet at hente.
setup-back = Tilbage
setup-next = Næste
setup-finish = Afslut opsætningen
setup-later = Du kan ændre alt senere under Indstillinger.

## New request.
new-title = Ny anmodning
new-intro = Hvem vil du skrive til?
search-company = Søg efter en virksomhed eller et mærke
search-none = Ingen virksomhed fundet. Prøv et andet navn, eller vis også virksomheder fra andre lande.
search-hint = Der søges kun i registret på denne computer, for dine lande.
want-title = Hvad vil du?
want-access = Fortæl mig, hvad I har
want-access-desc = Hvilke oplysninger har I om mig, hvor har I dem fra, og hvad bruger I dem til? (art. 15 i GDPR)
want-erasure = Slet mine oplysninger
want-erasure-desc = Slet mine oplysninger. (art. 17 i GDPR)
draft-button = Skriv anmodningen
no-email-in-record = Dette firma har hverken e-mail- eller postadresse i kataloget; Setaright kan ikke skrive til det.
need-mailbox = Tilføj først en postkasse (Indstillinger), så brevet har en afsender.
send-from = Send fra
send-from-note = Brevet sendes fra denne postkasse, og svaret kommer tilbage dertil. Bedst er postkassen med den adresse, virksomheden kender dig på.

## One request.
history-title = Historik
history-sent = { $kind } sendt
history-reply = Svar: { $label }
history-due = Frist
history-today = I dag
how-computed = Sådan blev det regnet ud

## Companies.
companies-title = Virksomheder
companies-count = { $count } virksomheder i registret på denne computer.
update-check = Søg efter en ny version
update-current = Du har den aktuelle version. Intet blev hentet.
update-new = Ny version fra { $date }: { $added } nye, { $changed } ændrede, { $removed } fjernede.
update-apply = Tag den nye version
update-applied = Registret opdateret. Dine egne rettelser blev bevaret.

## Finding companies in your mailboxes (optional).
found-title = Find virksomheder i dine postkasser
found-intro = Setaright kan finde ud af, hvilke virksomheder i registret der har skrevet til dig. Kun afsender og dato på hver besked i indbakken læses: intet emne, ingen tekst, ingen vedhæftninger. Intet ændres, og resultatet bliver på denne computer, indtil du sletter det.
found-scan = Læs afsendere og datoer
found-scan-again = Læs igen
found-scanning = Læser afsendere …
found-summary = Den { $date } blev afsender og dato på { $messages ->
        [one] én besked
       *[other] { $messages } beskeder
    } i { $mailboxes ->
        [one] én postkasse
       *[other] { $mailboxes } postkasser
    } læst. { $companies ->
        [0] Ingen virksomhed i registret er iblandt dem.
        [one] Iblandt dem er én virksomhed i registret.
       *[other] Iblandt dem er { $companies } virksomheder i registret.
    }
found-col-company = Virksomhed
found-col-wrote-to = Skrev til
found-col-last = Seneste mail
found-already = Anmodning findes
found-no-email = Ingen e-mailadresse registreret
found-more = … vis flere
found-not-preticked = Intet er afkrydset på forhånd: du bestemmer, hvilken virksomhed der får en anmodning.
found-nothing-sent-title = Intet sendes her.
found-nothing-sent = Intet sendes endnu. Du tjekker hver anmodning, før den sendes.
found-draft-button = Lav udkast
found-none-ticked = Sæt kryds ved mindst én virksomhed.
found-not-in-result = “{ $slug }” er ikke i resultatet.
found-drafted = { $count ->
        [0] Intet udkast lavet.
        [one] Ét udkast lavet.
       *[other] { $count } udkast lavet.
    } Intet blev sendt; udkastene ligger på overblikket.
found-skipped-no-email = Hverken e-mail- eller postadresse i kataloget, så intet udkast: { $names }
found-skipped-already = Allerede spurgt, så intet udkast: { $names }
found-clear = Slet resultatet
found-cleared = Resultatet slettet.
found-empty = Ingen virksomhed fra registret fundet.
found-need-mailbox = Dette kræver en postkasse med forbindelse. Setaright kan ikke læse postkasser uden.
found-need-directory = Indlæs først virksomhedsregistret (trinnet “Lande” eller under “Virksomheder”).

## Settings.
settings-title = Indstillinger
settings-language = Sprog
settings-countries = Lande
settings-ai = Mærkning af svar
settings-mail-check = Ny post
settings-updates = Opdateringer
update-this-version = Dette er Setaright { $version }.
update-check-now = Tjek nu
setting-update-check-on-request = Kun når jeg klikker på "Tjek nu"
setting-update-check-weekly = En gang om ugen, når appen åbnes
update-privacy = Setaright spørger kun GitHub om nummeret på den nyeste version. Intet om dig eller dine anmodninger sendes, og intet hentes eller installeres af sig selv.
update-newest = Du har den nyeste version ({ $version }).
update-available = Version { $version } er udkommet (du har { $current }). Hent den fra GitHub og installer den i stedet for denne; dine anmodninger og indstillinger bliver på denne computer.
update-open-page = Åbn downloadsiden
update-failed = GitHub kunne ikke nås. Tjek internetforbindelsen, og prøv igen.
settings-saved = Gemt.

## How a deadline was worked out, by rule.
rule-one_month_from_receipt = Én måned fra den dag, anmodningen kom ind (art. 12, stk. 3, i GDPR).
rule-moved_to_next_working_day = Sidste dag faldt på en weekend eller helligdag, så den rykkes til næste hverdag.
rule-unconfirmed_replies_ignored = Svar, du ikke har bekræftet, tæller ikke med.
rule-acknowledgement_does_not_move_the_date = En bekræftelse på modtagelse flytter ikke datoen.
rule-closed_by_reply = Et svar, du har bekræftet, lukker anmodningen.
rule-overdue = Sidste dag er gået uden et svar, der lukker anmodningen.
rule-extension_notice_within_first_month_three_months_total = Virksomheden krævede mere tid inden for den første måned: tre måneder i alt.
rule-extension_notice_after_first_month_not_applied = Virksomheden krævede mere tid, efter at den første måned var gået; det anvendes ikke.
rule-extension_reasons_not_checked = Om begrundelsen for mere tid holder, kontrolleres ikke.
rule-id_requested_period_not_running = Virksomheden bad om bevis på din identitet; der tælles ingen dato, før du giver det.
rule-id_requested_new_month_from_proof = En helt ny måned tæller fra den dag, du gav bevis på din identitet.
rule-id_request_effect_on_period_is_unsettled = Hvordan en anmodning om legitimation påvirker fristen, er ikke afklaret i loven; Setaright vælger den forsigtige læsning.
rule-clarification_waiting_for_your_answer = Virksomheden venter på dit svar. Den viste frist forudsætter, at fristen løber videre; om et modspørgsmål sætter den på pause, er ikke afklaret.
rule-clarification_date_shown_both_ways = Om et modspørgsmål satte fristen på pause, er ikke afklaret i loven, så begge datoer vises: den første, hvis fristen blev ved med at løbe, den anden, hvis den var på pause, til du svarede. Anmodningen regnes først som overskredet efter den seneste.
history-due-paused = Frist, hvis fristen var på pause
rule-clarification_requested_effect_on_period_not_modelled = Et modspørgsmål kan påvirke fristen; Setaright regner ikke med det.

## Texts the engine reports as fixed kinds (A0c)

note-webform = Posten siger, at virksomheden tager imod anmodninger via sin webformular.
note-webform-at = Posten siger, at virksomheden tager imod anmodninger via sin webformular: { $url }
note-other-medium = Posten siger, at virksomheden ønsker anmodninger pr. { $medium }, ikke pr. e-mail.
medium-letter = brev
medium-fax = fax
note-id-document = Posten siger, at denne virksomhed beder om et legitimationsdokument ved hver anmodning.
note-wants = Posten angiver, hvad virksomheden skal bruge for at identificere dig: { $list }.
note-optional = { $item } (valgfrit)
note-special-text = Posten nævner en særlig anmodningstekst fra projektet Datenanfragen.de ({ $names }). Setaright har ikke den tekst; brevet er det almindelige, der henviser til GDPR.
note-comment = Kommentar i posten: { $comment }
note-scraped = Postens kvalitet: indsamlet af en maskine, ikke kontrolleret af et menneske.
note-imported = Postens kvalitet: hentet fra et andet datasæt.
note-from-list = Fra listen: { $source }. Ikke kontrolleret af Setaright.

address-from-directory = virksomhedsregistret, post “{ $slug }”
address-from-directory-source = virksomhedsregistret, post “{ $slug }” ({ $source })
address-from-typed = skrevet af dig
address-from-request = adressen, anmodningen blev sendt til
address-from-reply = afsender af svar nr. { $number }

text-built-in = Indbygget tekst, { $kind }, { $language }
text-own = Din egen tekst, { $kind }, { $language }
text-edited = { $name }, ændret af dig
letter-language-de = tysk
letter-language-en = engelsk
letter-language-cs = tjekkisk
letter-language-el = græsk
letter-language-es = spansk
letter-language-fr = fransk
letter-language-hr = kroatisk
letter-language-it = italiensk
letter-language-nl = hollandsk
letter-language-pt = portugisisk
letter-language-ro = rumænsk
letter-language-sv = svensk

mail-problem-unreachable = Serveren kunne ikke nås. Er servernavn og port rigtige, og er computeren online?
mail-problem-tls = Den krypterede forbindelse kunne ikke oprettes.
mail-problem-login = Udbyderen afviste login: forkert adgangskode, IMAP slået fra, eller der skal bruges en app-adgangskode.
mail-problem-sending = Læsning virker, men serveren til afsendelse afviste login.
mail-problem-no-password = Der er ingen adgangskode til denne postkasse i adgangskodelageret. Fjern postkassen og tilføj den igen.
mail-problem-no-store = Der findes intet adgangskodelager på denne computer (på Linux for eksempel GNOME Keyring eller KWallet). Uden et kan Setaright hverken gemme eller læse en adgangskode eller en loginnøgle.
mail-problem-other = Tjekket af postkassen mislykkedes.
mail-problem-detail = Teknisk detalje: { $detail }
provider-unknown = Setaright kender ikke denne udbyders servernavne. Skriv dem under “IMAP / SMTP”.

provider-hint-gmx = Slå først POP3/IMAP-adgang til i GMX-indstillingerne. GMX slår den fra igen efter lang tids inaktivitet.
provider-hint-webde = Slå først POP3/IMAP-adgang til i WEB.DE-indstillingerne. WEB.DE slår den fra igen efter lang tids inaktivitet.
provider-hint-gmail = IMAP er altid slået til. Login med adgangskode kræver totrinsbekræftelse og en app-adgangskode; Google anbefaler ikke app-adgangskoder.
provider-hint-icloud = Opret en app-specifik adgangskode til din Apple-konto og brug den her.
provider-hint-t-online = Mailprogrammer skal bruge den separate adgangskode “Passwort für E-Mail-Programme”, som indstilles i Telekoms kundecenter.
provider-hint-mailbox = Brugernavnet er hovedadressen. Ved totrinslogin skal der bruges en programadgangskode.
provider-hint-posteo = Brugernavnet er den fulde Posteo-adresse. Opret en app-adgangskode og brug den til begge servere.
provider-hint-microsoft = Microsoft accepterer ikke længere adgangskoder fra mailprogrammer (siden 16. september 2024). Brug “Log ind i browseren”: du logger ind på Microsofts egen side. Slå først i Outlook.com Indstillinger, Mail, Videresendelse og IMAP til, “Lad enheder og apps bruge IMAP”.
provider-hint-yahoo = Opret en app-adgangskode i sikkerhedsindstillingerne for din Yahoo- eller AOL-konto og brug den her.
provider-hint-orange = Efter sigende: slå POP/IMAP-adgang til i kontoens sikkerhedsindstillinger (kan kræve hjemmenetværket med Livebox) og opret adgangskoden til tredjeparts mailprogrammer.
provider-hint-libero = Ved totrinslogin skal Libero bruge en app-specifik adgangskode (“Password Sicura specifica per app”). Efter sigende kan IMAP være begrænset på gratis konti.
provider-hint-wp = Efter sigende: slå IMAP til under Opcje > IMAP/POP; ved totrinslogin bruges adgangskoden til mailprogrammer.
provider-hint-onet = Efter sigende: slå IMAP til under Ustawienia > Konto; ved totrinslogin bruges en app-adgangskode.
provider-hint-interia = Efter sigende: sæt “korzystam z programu pocztowego” til TAK. Totrinslogin blokerer efter sigende mailprogrammer helt.
provider-hint-seznam = Ved totrinslogin skal Seznam bruge en separat adgangskode til mailprogrammer. Browserlogin findes hos Seznam, men er endnu ikke i Setaright.
provider-hint-tuta = Tuta lukker ingen mailprogrammer ind i postkassen. Vælg “Ingen forbindelse”: Setaright gør hvert brev klar, og du sender det fra Tuta.
provider-hint-proton = Proton lukker kun mailprogrammer ind via Proton Bridge på betalte abonnementer. Uden den, vælg “Ingen forbindelse”.

## What the engine refuses, in your words (A0c).
problem-other = Det virkede ikke.
problem-detail-not-yours = Denne oplysning er ikke en af dine, eller den er med i hvert brev alligevel.
problem-already-sent = Dette brev er allerede sendt og kan ikke ændres.
problem-saved-for-mail-program = Dette brev blev gemt til dit mailprogram og kan ikke længere ændres. Lav et nyt udkast.
problem-details-requests-only = Oplysninger kan kun vælges til anmodninger om indsigt og sletning.
problem-draft-edited = Dette brev passer ikke længere til sin tekst: det er redigeret, eller teksten eller dine oplysninger er ændret siden. Lav et nyt udkast for at vælge oplysninger.
problem-answer-gap = Brevet har stadig sit markerede tomme felt. Skriv først dit svar der; så kan det sendes.
problem-no-details-place = Din egen brevtekst har ingen plads til yderligere oplysninger. Sæt { "{{details}}" } på en linje for sig, hvor de skal stå.
problem-letter-needs-name = Brevet skal have dit navn. Tilføj det under “Dine oplysninger”.
problem-letter-needs-address = Brevet skal have din postadresse. Tilføj den under “Dine oplysninger”.
problem-letter-needs-company = Brevet skal have virksomhedens navn.
problem-empty = Skriv noget først.
problem-detail-kind = Setaright kender ikke denne slags oplysning.
problem-not-email = “{ $value }” er ikke en e-mailadresse.
problem-detail-exists = “{ $value }” findes allerede.
problem-directory-empty = Virksomhedsregistret er tomt. Indlæs det under “Virksomheder”.
problem-record-no-email = Kataloget har hverken e-mail- eller postadresse for { $company }; Setaright kan ikke skrive til det. Der blev ikke skrevet noget.
problem-publisher-http = Datenanfragen.de svarede med fejlen HTTP { $code }. Intet blev ændret.
problem-directory-shrank = Den nye version har kun { $new } virksomheder mod { $now } nu. Det ser ødelagt ud, så intet blev ændret.
problem-directory-unreadable = Det udgivne register kunne ikke læses. Intet blev ændret.
problem-not-overdue = Denne anmodning er ikke over fristen endnu. En påmindelse tilbydes, når fristen er udløbet.
problem-no-connection = Postkassen { $account } har ingen forbindelse; Setaright kan ikke sende fra den. Send brevet fra dit eget mailprogram.
directory-problem = Registret kunne ikke indlæses. Er computeren online?

## Local AI in the app (A6).
ai-read = { $count ->
        [one] Den lokale AI læste ét svar, som de faste regler lod stå åbent.
       *[other] Den lokale AI læste { $count } svar, som de faste regler lod stå åbne.
    } Dens forslag tæller først, når du accepterer dem.
ai-no-model = Lokal AI er slået til, men der er ikke sat nogen model op (Indstillinger). Det, de faste regler lader stå åbent, venter på dig uden forslag.
ai-not-started = Den lokale AI kunne ikke startes. Det, de faste regler lader stå åbent, venter på dig uden forslag.
ai-model-ready = Model: { $file } ({ $size } GB), på denne computer. Den startes kun, når et svar har brug for den, og stoppes bagefter.
ai-model-missing = Ingen model sat op endnu. Hent en med ét klik, eller skriv stien til en modelfil (.gguf).
ai-no-runner = Programmet llama.cpp (“llama-server”) blev ikke fundet på denne computer.
ai-engine-packed = AI-program: llama.cpp { $version }, indbygget i appen.
ai-engine-other = AI-program: llama.cpp { $version }, fra { $path }.
ai-model-no-file = Der er ingen fil på { $path }.
ai-model-path = Modelfil (.gguf)
ai-model-save = Gem

## Record notes next to a letter (A9).
letter-record-notes = Hvad virksomhedsregistret siger
letter-record-notes-hint = Kun til din information: Setaright ændrer intet i brevet på grund af det.

## Server settings from Thunderbird's database (M6).
mailbox-checked-ispdb = Forbundet. Læsning og afsendelse virker; intet i postkassen er ændret. Serverindstillingerne kommer fra Thunderbirds database ({ $provider }); login lige nu bekræftede dem.
mailbox-ispdb-unchecked = Serverindstillingerne kommer fra Thunderbirds database ({ $provider }) og er ikke kontrolleret af Setaright. Du kan skrive andre under “IMAP / SMTP”.

## Browser sign-in in the app (M1).
signin-button = Log ind i browseren
signin-microsoft = Log ind med Outlook.com / Hotmail
signin-google = Log ind med Gmail
signin-no-address = Udbyderen oplyste ikke, hvilken adresse du loggede ind med. Intet blev gemt. Skriv adressen ovenfor, og log ind igen.
signin-other-address = Du loggede ind som { $signed }, men skrev { $typed } ovenfor. Intet blev gemt. Tøm feltet, eller skriv den adresse, du loggede ind med.
signin-waiting = Venter på login i browseren …
signin-note = Til Outlook.com, Hotmail, Live og Gmail: du logger ind på udbyderens egen side. Setaright ser aldrig din adgangskode; adgangskodelageret gemmer kun en loginnøgle, som du til enhver tid kan trække tilbage hos udbyderen.
signin-not-offered = Setaright har intet browserlogin til { $email }. Brug en adgangskode eller en app-adgangskode.
signin-not-registered = Login med { $provider } kommer, når Setaright er registreret dér som app. Vælg indtil da “Ingen forbindelse” og send brevene fra dit eget mailprogram.
signin-failed = Browserlogin virkede ikke. Intet blev gemt.
signin-no-refresh = Udbyderen gav ingen varig loginnøgle. Intet blev gemt.
mailbox-signed-in = Logget ind ({ $provider }). Læsning og afsendelse virker; intet i postkassen er ændret. Setaright har aldrig set din adgangskode.
problem-signin-timeout = Browserlogin blev ikke færdigt inden for 5 minutter. Intet blev gemt.
problem-signin-mismatch = Svaret fra browseren hørte ikke til dette login. Intet blev gemt.
problem-signin-refused = Udbyderen afviste login ({ $code }). Intet blev gemt.

## Downloading the model, only on a click (A6).
ai-download = Hent model: { $name } ({ $size } GB)
ai-download-licence = Gemma 4 fra Google DeepMind, Apache License 2.0. Den hentes kun, når du klikker, direkte fra Hugging Face, og kontrolleres før brug. Hugging Face ser kun denne computers adresse.
ai-download-progress = { $done } af { $total } GB hentet
ai-download-cancel = Stop
ai-download-cancelled = Stoppet. Næste klik fortsætter, hvor det slap.
ai-download-done = Model hentet og kontrolleret. Lokal AI er klar.
ai-download-failed = Modellen kunne ikke hentes.
ai-download-running = En model er allerede ved at blive hentet.
ai-model-delete = Slet modelfilen ({ $size } GB)
ai-model-deleted = Modelfil slettet.

## Changing a letter yourself.
letter-edit = Ret teksten
letter-edit-save = Gem ændringer
letter-edit-cancel = Annuller
letter-edit-note = Du ændrer kun dette ene brev; den indbyggede tekst forbliver, som den er. Bagefter læser du hele brevet igen, før det kan sendes.
letter-edit-subject = Emne
letter-edited = Brevet ændret. Læs det hele igen.
problem-subject-empty = Brevet skal have et emne.
problem-body-empty = Brevet skal have en tekst under emnet.
problem-placeholder = Brevet indeholder stadig pladsholdere med {"{{"}. Skriv oplysningerne ud.
problem-too-long = Brevet er for langt.

## Your own letter texts.
settings-letter-texts = Brevtekster
own-texts-intro = Du kan erstatte hver indbygget brevtekst med din egen. Den bruges til alle nye breve af den slags; breve, der allerede er skrevet, forbliver, som de er. Setaright udfylder pladsholderne, når det skriver et brev.
own-text-tag = egen tekst
built-in-text-tag = indbygget
own-text-edit = Rediger
own-text-placeholders = Pladsholdere, dette brev kan udfylde:
own-text-save = Gem som min egen tekst
own-text-reset-button = Brug den indbyggede tekst igen
own-text-saved = Egen tekst gemt. Nye breve af denne slags bruger den.
own-text-reset = Den indbyggede tekst bruges igen.
own-text-note-name = Bemærk: teksten bruger ikke {"{{name}}"}, så den siger ikke, hvem du er.
own-text-note-details = Bemærk: teksten bruger ikke {"{{details}}"}; oplysninger, du vælger til et brev (en gammel e-mailadresse, for eksempel), kan ikke komme med.
own-text-note-request-date = Bemærk: påmindelsen bruger ikke {"{{request_date}}"}, så den siger ikke, hvilken anmodning den gælder.
problem-unclosed = Teksten har en {"{{"} uden afsluttende {"}}"}.
problem-unknown-placeholder = { $name } er ikke en pladsholder, som dette brev kan udfylde.
check-mail-running = Postkasserne bliver læst lige nu. Prøv igen om et øjeblik.

## Encryption and recovery key.
recovery-title = Din gendannelsesnøgle
recovery-intro = Dine data i Setaright er krypteret. Nøglen opbevares i denne computers adgangskodelager; der er intet at skrive. Skriv disse 24 ord på papir og opbevar dem sikkert: kun med dem kan dine data åbnes igen, hvis adgangskodelageret går tabt, eller du skifter til en anden computer.
recovery-warning = Uden adgangskodelageret og uden disse ord kan dine data ikke længere læses. Ingen kan så gendanne dem, heller ikke os. Originalerne af dine breve og svar bliver i din postkasse.
recovery-confirm-check = Jeg har skrevet de 24 ord ned.
recovery-continue = Fortsæt
restore-title = Lås dine data op
restore-intro = Dine data er krypteret, men nøglen ligger ikke i denne computers adgangskodelager, for eksempel efter et skifte til en anden computer. Skriv dine 24 ord adskilt af mellemrum.
restore-button = Lås op
restore-done = Låst op. Nøglen ligger igen i denne computers adgangskodelager.
problem-recovery-invalid = Det er ikke 24 gyldige gendannelsesord. Tjek hvert ord.
problem-recovery-wrong = Disse ord åbner ikke disse data. Hører de til en anden opsætning?

## Deleting stored replies.
reply-delete = Slet dette svar
reply-delete-confirm = Slet det? Setaright glemmer dette svar og dets mærkat. Originalen bliver i din postkasse.
reply-delete-yes = Ja, slet
reply-delete-no = Annuller
reply-deleted = Svar slettet. Originalen ligger stadig i din postkasse.
settings-stored-replies = Gemte svar
replies-delete-all = Slet alle gemte svar
replies-delete-all-confirm = Slet dem alle? Setaright glemmer hvert svar og dets mærkat; dine anmodninger, breve og frister bliver. Originalerne bliver i dine postkasser.
replies-deleted-all = { $count ->
        [0] Ingen svar var gemt.
        [one] Ét svar slettet.
       *[other] { $count } svar slettet.
    } Originalerne ligger stadig i dine postkasser.
replies-keep-note = Setaright sletter intet af sig selv. Svar forbliver gemt, indtil du sletter dem.
search-all-countries = Vis også virksomheder fra andre lande

## Two more fixed labels (L3, 12 Nov 2026).
label-undeliverable = Ikke leveret
label-undeliverable-desc = En mailserver melder, at anmodningen ikke kunne leveres. Virksomheden har måske aldrig modtaget den.
label-portal_requested = Henviser til en formular eller en portal
label-portal_requested-desc = Virksomheden beder om, at anmodningen sker via en webformular, en portal eller en anden kanal.
rule-undeliverable_period_not_running = Anmodningen blev ikke leveret: ingen frist løber, før du sender den igen.
rule-portal_requested_does_not_move_the_date = At henvise til en formular eller en portal ændrer ikke fristen.
status-undeliverable = Ikke leveret
extra-title = Flere virksomhedslister
extra-intro = Lister med kontakter for databeskyttelse i andre lande, fra offentlige kilder. En liste hentes først, når du klikker, direkte fra det sted, hvor den er offentliggjort, og gemmes på denne computer. Setaright har ikke kontrolleret posterne; hvis hovedregistret har virksomheden, bruges dets post.
extra-cnil-name = Frankrig: organisationer med en databeskyttelsesrådgiver (CNIL)
extra-cnil-about = Cirka 34 MB. Kun adresser til en funktion, såsom dpo@, gemmes; adresser, der kan nævne en person, og telefonnumre udelades.
extra-mddr-name = Holland: My Data Done Right
extra-mddr-about = Cirka 2 MB, hentet i små dele. Delvis forældet.
extra-load = Hent
extra-reload = Hent igen
extra-remove = Fjern
extra-loading = Henter … det kan tage et minut.
extra-have = Organisationer: { $count }. Kilde: { $source }
extra-loaded = Færdig. Overtagne organisationer: { $count }.
extra-removed = Listen blev fjernet fra denne computer.
notices-title = Open source-meddelelser
notices-intro = Setaright er bygget med open source-software og bruger åbne data. Her er deres navne og licenser.
notices-show = Vis
rule-three_months_dsg_ekd = Tre måneder fra den dag, anmodningen kom frem (§ 16, stk. 3, DSG-EKD, kirkens databeskyttelseslov).
rule-extension_not_applied_dsg_ekd = Mere tid efter kirkeloven beregnes ikke: datoen forbliver som den er.
extra-maybe-newer = data.gouv.fr opdaterer denne liste hver måned; der kan være en nyere version. Hent den igen for at få den.
about-title = Om Setaright
about-free = Setaright er gratis og open source. Hvis det hjælper dig, kan du støtte arbejdet med det.
about-support = Støt projektet

## Redesigned screens.
nav-home = Hjem
ask-company = + Spørg en virksomhed
ask-by-name = Søg en virksomhed efter navn
ask-title = Spørg en virksomhed
ask-intro = Søg efter navn, eller
back-home = ← Hjem
choose-address = Vælg en adresse
connect-title = Hvilke virksomheder har dine oplysninger?
connect-intro = Forbind den postkasse, du bruger til køb og konti. Setaright viser de virksomheder, der skriver til dig. Du vælger, hvem der får en anmodning.
connect-privacy = Kun afsender og dato for hver besked læses, aldrig teksten. Alt bliver på denne computer. Med Outlook.com og Gmail logger du ind på deres egen side; Setaright ser aldrig din adgangskode.
connect-skip = Spring over: jeg vælger virksomheder efter navn
country-home-question = Hvor bor du?
country-others = Andre lande, hvor du handler eller har konti
find-in-mailbox = vælg blandt virksomhederne i din postkasse
found-heading = Virksomheder, der skriver til dig: { $count }
found-scanning-note = Kun afsendere og datoer. Det tager omkring et minut.
found-show-all = Vis { $count } mere
found-tick = Sæt kryds ved dem, du vil spørge. Intet sendes endnu.
found-wrote = senest { $date } · beskeder: { $count }
goes-to = Går til { $address }
helper-title = Svarhjælp
helper-use = Brug svarhjælpen
helper-settings-intro = Svarhjælpen læser virksomhedernes svar på denne computer og foreslår, hvad de betyder. Du bekræfter altid selv. Ingen e-mail forlader computeren.
helper-offer-title = Dit første svar er kommet
helper-offer-text = En svarhjælp kan læse virksomhedernes svar og fortælle, hvad de betyder. Den kører på denne computer, så ingen e-mail forlader den. Én download på ca. 3 GB.
helper-by-hand = Jeg sorterer selv
helper-download = Hent svarhjælpen
helper-downloading = Henter svarhjælpen …
home-empty-title = Ingen anmodninger endnu
home-empty-intro = Find de virksomheder, der skriver til dig, eller spørg en efter navn.
home-tab-all = Alle
home-tab-needs = Kræver dig
home-tab-wait = Venter
home-tab-done = Færdige
later = Senere
letter-included = Hvad der følger med
looks-like = Det ligner
something-else = Nej, det er noget andet
what-does-it-say = Hvad siger svaret?
mailbox-other = Anden postkasse (TDC, Yahoo …)
no-email-has-post = Der er ingen e-mailadresse registreret. Skriv en, eller send et brev med posten.
no-reply-warning = Det ligner en no-reply-adresse. Måske læser ingen det, du sender dertil.
prepare-requests = Forbered anmodninger: { $count }
privacy-policy-tip = Tip: virksomhedens privatlivspolitik nævner som regel den rigtige adresse.
request-kept = Gemt som udkast. Du finder det under Hjem.
request-n-of = Anmodning { $n } af { $total }
request-skip = Spring over
search-label = Virksomhedens navn
sender-choice = { $address } · beskeder: { $count }
senders-found = Fundet i din postkasse. Vælg en:
settings-more = Mere
setup-step-of = Trin { $step } af { $steps }
typed-example = f.eks. privacy@firma.example
typed-label = Send anmodningen til denne e-mailadresse
welcome-title = Tag dine data tilbage
welcome-intro = Setaright spørger virksomheder, hvad de ved om dig, eller beder dem slette det, og holder styr på svarene. Det kører kun på denne computer.
who-title = Hvem spørger?
who-intro = Virksomheder har brug for dit navn og din adresse for at finde dig. Du skriver det én gang; det bliver på denne computer.
who-name = Fulde navn
who-street = Gade og nummer
who-postcode = Postnummer
who-town = By
who-needed = Udfyld navn, gade og by.
who-continue = Vis anmodningerne
who-optional = Valgfrit: hjælp virksomheder med at finde dig
who-optional-note = De kommer med i hver ny anmodning, så en virksomhed også kan finde ældre oplysninger. Du kan fjerne krydset ved hver anmodning.
who-former = En tidligere adresse
who-former-example = f.eks. Gammel Gade 5, 1000 København
who-former-note = tidligere adresse
who-other = En anden e-mailadresse, du har brugt
who-other-example = f.eks. mette1987@hotmail.dk
write-by-post = Send hellere et brev med posten
write-to-address = Skriv en anmodning til denne adresse
who-now = Dit navn og din nuværende adresse
who-save = Gem og tjek anmodningerne
who-missing = Udfyld venligst.
who-email-bad = Det er ikke en e-mailadresse.
who-remove = Fjern
who-other-addresses = Tidligere adresser
who-add-address = Tilføj en tidligere adresse
who-other-emails = Andre e-mailadresser, du har brugt
who-add-email = Tilføj en e-mailadresse
home-find-button = Find virksomheder i min indbakke
draft-delete = Slet denne anmodning
draft-delete-confirm = Klik igen for at slette
draft-delete-note = Den blev aldrig sendt, så virksomheden får intet at vide.
draft-deleted = Anmodning slettet.
draft-delete-sent = En sendt anmodning bliver gemt og kan ikke slettes.
address-from-directory-short = Fra { $source }-fortegnelsen
request-next-running = Virksomheden har frist til { $date } til at svare. Når svaret kommer, viser Setaright det her.
request-next-reply = Der er kommet et svar. Læs det, og bekræft, hvad det siger.
request-next-overdue = Fristen er udløbet uden et fuldt svar. Det sædvanlige næste skridt er en påmindelse.
request-next-waiting = Virksomheden har brug for noget fra dig, før den svarer. Læs dens seneste svar.
request-next-question = Virksomheden har stillet dig et spørgsmål. Skriv dit svar, sæt det ind i det markerede felt, tjek det og send det. Indtil du svarer, kan Setaright ikke se, om virksomhedens frist løber.
request-next-closed = Denne anmodning er lukket. Der er ikke mere at gøre.
reply-to-request = Se anmodningen
provider-guide-title = Før du forbinder { $provider }
provider-guide-empty = Skriv din e-mailadresse ovenfor, så viser Setaright, hvad du først skal slå til hos din udbyder.
provider-steps-gmx =
    Log ind på gmx.net fra en computer. Klik på cirklen med dine initialer og derefter på “E-Mail-Einstellungen”.
    Under “E-Mail empfangen” åbner du “POP3/IMAP” og slår “POP3- und IMAP-Zugriff erlauben” til.
    Med totrinslogin: under “Account verwalten”, “Login & Sicherheit”, “App-Passwörter” opretter du en app-adgangskode og skriver den nedenfor i stedet for din GMX-adgangskode.
    GMX slår adgangen fra igen efter lang tids ubrug. Kan Setaright senere ikke forbinde, så slå den til igen.
provider-steps-webde =
    Log ind på web.de fra en computer. Klik på cirklen med dine initialer og derefter på “E-Mail-Einstellungen”.
    Under “E-Mail empfangen” åbner du “POP3/IMAP” og slår “POP3- und IMAP-Zugriff erlauben” til.
    Med totrinslogin: under “Account verwalten”, “Login & Sicherheit”, “App-Passwörter” opretter du en app-adgangskode og skriver den nedenfor i stedet for din WEB.DE-adgangskode.
    WEB.DE slår adgangen fra igen efter lang tids ubrug. Kan Setaright senere ikke forbinde, så slå den til igen.
provider-steps-gmail =
    Nemmest: brug Gmail-knappen ovenfor. Så skal du ikke bruge en adgangskode her.
    Vil du bruge en adgangskode: slå totrinsbekræftelse til i din Google-konto.
    Opret en app-adgangskode på myaccount.google.com/apppasswords og skriv den nedenfor.
provider-steps-icloud =
    Log ind på account.apple.com. Tofaktorgodkendelse skal være slået til.
    Under “Sign-In and Security” vælger du “App-Specific Passwords” og opretter en.
    Skriv den adgangskode nedenfor, ikke adgangskoden til din Apple-konto.
provider-steps-mailbox =
    I mailbox.org klikker du på tandhjulet og derefter “Alle Einstellungen”, “Sicherheit”, “E-Mail-App-Passwörter”.
    Opret en adgangskode til IMAP og SMTP og skriv den nedenfor. Med totrinslogin er den nødvendig; ellers virker din normale adgangskode også.
provider-steps-t-online =
    Log ind i Telekoms Kundencenter. Åbn “Profil verwalten”, “Login-Daten”, “Weitere Passwörter”.
    Indstil “Passwort für E-Mail-Programme” dér. Den må ikke være den samme som din Telekom-adgangskode. Skriv den nedenfor.
    Fra udlandet lader Telekom dig kun sende og modtage mail i sin egen Mail-app eller i E-Mail Center, så Setaright kan muligvis ikke forbinde, mens du rejser.
provider-steps-posteo =
    Åbn indstillingerne i Posteos webmail, og vælg derefter “My account”, “Password and security”.
    Under “App passwords” opretter du én og bekræfter med din Posteo-adgangskode. Kopiér den med det samme: Posteo viser den kun én gang.
    Skriv den nedenfor. Hvis “ekstra beskyttelse af mailkontoen” (additional email account protection) er slået til, skal du bruge den; ellers virker din almindelige Posteo-adgangskode også.
provider-steps-yahoo =
    Åbn sikkerhedssiden for din Yahoo-konto: login.yahoo.com/account/security.
    Under “External connections” vælger du “Create app password”, giver den et navn og opretter den.
    Skriv den adgangskode nedenfor.

suggest-button = Foreslå svar
suggest-intro = Hjælperen på denne computer kan foreslå svar på virksomhedens spørgsmål. Du vælger ét og kan stadig ændre det. Der sendes intet.
suggest-working = Hjælperen læser spørgsmålet. Det kan tage et minut.
suggest-pick = Brug dette svar
suggest-not-possible = Der kan kun foreslås svar til et usendt svar på en virksomheds spørgsmål.
suggest-no-helper = Svarhjælpen er ikke slået til. Slå den til i indstillingerne for at få foreslåede svar, eller skriv svaret selv.
suggest-failed = Hjælperen kunne ikke foreslå et svar denne gang. Skriv det selv.
