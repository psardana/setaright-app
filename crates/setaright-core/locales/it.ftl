# Machine-translated from en.ftl on 12 November 2026; not yet reviewed by a native speaker.
# Setaright, Italian. Message IDs are shared by all languages.

app-name = Setaright

## The nine fixed labels for a company's reply, with one line each.
label-auto_reply = Risposta automatica
label-auto_reply-desc = Avviso di assenza o ricevuta automatica.
label-acknowledged = Ricezione confermata
label-acknowledged-desc = L'azienda ha ricevuto la richiesta, nient'altro.
label-id_requested = Documento richiesto
label-id_requested-desc = L'azienda vuole una prova di chi è Lei.
label-clarification_requested = Domanda di ritorno
label-clarification_requested-desc = L'azienda ha bisogno di un dato da parte Sua.
label-extension_claimed = Proroga invocata
label-extension_claimed-desc = L'azienda prolunga il termine.
label-answered = Risposta data
label-answered-desc = L'azienda ha fornito le informazioni.
label-refused = Rifiutata
label-refused-desc = L'azienda rifiuta la richiesta.
label-deleted = Cancellati
label-deleted-desc = L'azienda conferma la cancellazione.
label-unclear = Poco chiaro
label-unclear-desc = Non rientra in nessuna delle precedenti.

## Kinds of letter.
kind-access = Richiesta di accesso
kind-erasure = Richiesta di cancellazione
kind-reminder = Sollecito
kind-id_reply = Risposta alla richiesta di documento
kind-clarification_reply = Risposta alla domanda dell'azienda

## Where a request stands.
due-on = Scadenza { $date }
overdue-days = { $days ->
    [one] in ritardo di { $days } giorno
   *[other] in ritardo di { $days } giorni
}
days-left = { $days ->
    [one] { $days } giorno rimasto
   *[other] { $days } giorni rimasti
}
waiting-for-proof = In attesa della Sua prova di identità
closed = Chiusa
overdue-note = «In ritardo» indica ciò che dice il calendario, non che un'azienda abbia violato la legge.

## Who decided a label.
decided-rules = Regole
decided-model = IA locale
decided-person = Lei
decided-nobody = Nessuno
confirmed-by-you = confermato da Lei
not-confirmed = non confermato

## Settings.
setting-local-ai-on = Regole fisse e IA locale
setting-local-ai-off = Solo regole fisse, senza IA
setting-mail-check-on-request = Solo quando faccio clic su «Controlla posta»
setting-mail-check-every-6-hours = All'apertura e ogni 6 ore

## Sending.
send-button = Invia a { $company }
read-all-checkbox = Ho letto tutta la richiesta.
nothing-sent = Non è stato inviato nulla.

## Dates. Months and weekdays by number (1 = January, 1 = Monday).
month-1 = gennaio
month-2 = febbraio
month-3 = marzo
month-4 = aprile
month-5 = maggio
month-6 = giugno
month-7 = luglio
month-8 = agosto
month-9 = settembre
month-10 = ottobre
month-11 = novembre
month-12 = dicembre
month-name-1 = gennaio
month-name-2 = febbraio
month-name-3 = marzo
month-name-4 = aprile
month-name-5 = maggio
month-name-6 = giugno
month-name-7 = luglio
month-name-8 = agosto
month-name-9 = settembre
month-name-10 = ottobre
month-name-11 = novembre
month-name-12 = dicembre
month-short-1 = gen
month-short-2 = feb
month-short-3 = mar
month-short-4 = apr
month-short-5 = mag
month-short-6 = giu
month-short-7 = lug
month-short-8 = ago
month-short-9 = set
month-short-10 = ott
month-short-11 = nov
month-short-12 = dic
weekday-1 = lunedì
weekday-2 = martedì
weekday-3 = mercoledì
weekday-4 = giovedì
weekday-5 = venerdì
weekday-6 = sabato
weekday-7 = domenica
date-short = { $day } { $month }
date-medium = { $day } { $month } { $year }
date-long = { $weekday } { $day } { $month } { $year }

## Navigation and the top bar.
nav-overview = Panoramica
nav-new = Nuova richiesta
nav-companies = Aziende
nav-details = I Suoi dati
nav-settings = Impostazioni
check-mail = Controlla posta
checked-at = Posta controllata l'ultima volta alle { $time }
checked-never = Posta non ancora controllata
check-mail-done = { $count ->
    [0] Nessuna nuova risposta.
    [one] 1 nuova risposta.
   *[other] { $count } nuove risposte.
}

## Overview.
overview-title = { $count ->
    [0] Oggi nulla richiede la Sua attenzione
    [one] Oggi una cosa richiede la Sua attenzione
   *[other] Oggi { $count } cose richiedono la Sua attenzione
}
todo-reply = { $company } ha risposto.
todo-reply-suggest = { $company } ha risposto. L'IA locale suggerisce «{ $label }».
todo-reply-when = Risposta del { $date }
todo-reply-action = Leggi la risposta
todo-overdue = Il termine presso { $company } è scaduto il { $date }.
todo-overdue-when = Ultima risposta: { $label }, { $date }
todo-overdue-when-none = Nessuna risposta finora
todo-overdue-action = Prepara un sollecito
todo-answer-action = Scrivi la risposta
todo-draft = La Sua lettera a { $company } non è stata inviata.
todo-draft-when = Bozza del { $date }
todo-draft-action = Controlla e invia
home-action-view = Apri
your-requests = Le Sue richieste
count-open-done = Aperte { $open }   Concluse { $done }
column-company = Azienda
column-status = Stato
today-marker = oggi
sub-sent = { $kind }, inviata il { $date }
sub-draft = { $kind }, bozza del { $date }
lane-not-sent = non ancora inviata
deadline-on = Scadenza { $date }
status-reply-waits = Una risposta attende Lei
status-not-sent = Non inviata
status-answered-on = il { $date }, { $who }
legend-running = Termine in corso
waiting-for-answer = In attesa della Sua risposta
legend-overdue = Termine scaduto
legend-reply-confirmed = Risposta, confermata da Lei
legend-reply-waiting = Risposta, attende Lei
no-requests = Ancora nessuna richiesta. Ne prepari una in «Nuova richiesta».

## Reply review.
reply-title = Risposta di { $company }
reply-meta-from = Da
reply-meta-on = Data
reply-meta-subject = Oggetto
label-heading = Etichetta
ai-suggests = L'IA locale suggerisce
suggestion-basis = Basato sulla frase evidenziata. Non conta nulla finché Lei non è d'accordo.
accept-suggestion = Sì, { $label }
classify-otherwise = Scegli un'altra etichetta
confirm-label = Conferma: { $label }
set-label = Assegna questa etichetta
marked-note = La frase evidenziata è ciò su cui si basa l'etichetta.
quote-outside = La citazione non è nel testo qui sopra; proviene dall'oggetto o da un'intestazione: { $quote }
quote-removed-note = La Sua lettera citata sotto la risposta è nascosta.
hidden-text-note = Questa e-mail nasconde testo che un programma di posta non mostrerebbe. Non è stato letto. Dice:
no-suggestion-note = Le regole fisse non hanno trovato nessuna frase chiara. Legga la risposta e scelga.
labels-fixed-note = Solo le etichette confermate spostano un termine o chiudono una richiesta. Le etichette sono un elenco fisso; Setaright non dà consigli su cosa fare dopo.
label-saved = Etichetta salvata.
back-to-overview = Panoramica

## Letter.
letter-not-sent = Non ancora inviata
letter-sent-on = Inviata il { $date }
field-to = A
field-from = Da
field-subject = Oggetto
field-address-from = Indirizzo di invio
field-text = Testo della lettera
letter-whole = Il testo qui sopra è l'intero messaggio. Solo il Suo nome, il Suo indirizzo, l'azienda, le date e i dati che ha selezionato sono stati inseriti nel testo della lettera; Setaright non scrive né modifica frasi.
letter-details-title = Questi dati vanno nella lettera
letter-details-always = Il Suo nome e il Suo indirizzo attuale ci sono sempre.
letter-details-minimal = Solo quanto serve all'azienda per trovarLa. Ciò che non seleziona, l'azienda non lo viene a sapere.
letter-details-none = Nessun altro dato salvato. In «I Suoi dati» può aggiungere vecchi indirizzi e-mail e indirizzi precedenti.
letter-details-sender = l'indirizzo da cui viene inviata questa lettera
letter-details-updated = La lettera è cambiata. La rilegga per intero.
goes-via = Parte dalla Sua casella { $account } ({ $host }).
goes-by-post = Questa azienda non ha un indirizzo e-mail nell'elenco, quindi la lettera va per posta. Setaright la salva in PDF: stampala, firmala e spediscila.
pdf-button = Salva in PDF da stampare
pdf-saved = Salvata come { $file }. Stampala, firmala e spediscila, poi indica il giorno della spedizione.
posted-title = Spedita?
posted-intro = Il termine di un mese decorre dal giorno in cui spedisci la lettera.
posted-label = Spedita il
posted-button = Segna come spedita
posted-done = Registrato: spedita il { $date }. Il termine decorre da quel giorno.
posted-date-bad = Indichi il giorno in cui ha spedito la lettera: non nel futuro e non prima della data della lettera.
by-post-short = per posta (lettera da stampare)
by-post-note = Nessun indirizzo e-mail nell'elenco: la lettera va per posta. Setaright ne fa un PDF da stampare.
keep-draft = Tieni come bozza
must-tick = Spunti prima la casella: non viene inviato nulla se non ha letto tutta la lettera.
letter-changed = Non inviata: la lettera è cambiata dopo l'apertura di questa schermata. La rilegga.
letter-sent = Inviata. Il messaggio è registrato insieme alla sua richiesta.

## Countries (ISO codes as the company directory uses them).
country-at = Austria
country-be = Belgio
country-bg = Bulgaria
country-cy = Cipro
country-cz = Cechia
country-de = Germania
country-dk = Danimarca
country-ee = Estonia
country-es = Spagna
country-fi = Finlandia
country-fr = Francia
country-gr = Grecia
country-hr = Croazia
country-hu = Ungheria
country-ie = Irlanda
country-it = Italia
country-lt = Lituania
country-lu = Lussemburgo
country-lv = Lettonia
country-mt = Malta
country-nl = Paesi Bassi
country-pl = Polonia
country-pt = Portogallo
country-ro = Romania
country-se = Svezia
country-si = Slovenia
country-sk = Slovacchia
country-is = Islanda
country-li = Liechtenstein
country-no = Norvegia
country-ch = Svizzera
country-gb = Regno Unito

## Set-up.
setup-welcome = Benvenuto in Setaright
setup-intro = Con esso chiede alle aziende quali dati hanno su di Lei e li fa cancellare. Tutto resta su questo computer.
setup-step-countries = Paesi
setup-step-mailboxes = Caselle di posta
setup-step-details = I Suoi dati
setup-step-ai = IA locale
setup-step-found = Trova aziende (facoltativo)
language-menu = Lingua
language-machine-short = tradotto automaticamente
language-machine-note = Questa lingua è stata tradotta automaticamente e non è ancora stata controllata da un madrelingua.
countries-title = Dove ha account o contratti?
countries-intro = Prima il Paese in cui vive, poi ogni Paese in cui fa acquisti, ha un account o ha vissuto.
country-add = Aggiungi un Paese …
country-home = residenza
directory-title = Elenco delle aziende
directory-none = Non ancora scaricato. Datenanfragen.de pubblica gli indirizzi di circa 3000 aziende per le richieste sulla protezione dei dati, di libero riutilizzo (CC0), circa 2 MB. Cercare poi al suo interno non dice nulla a nessun server.
directory-have-undated = { $count } aziende per i Suoi Paesi ({ $total } in tutto).
directory-download = Scarica l'elenco
directory-have = { $count } aziende per i Suoi Paesi ({ $total } in tutto), aggiornato al { $date }.
directory-local-note = L'elenco resta su questo computer. Cercare al suo interno non dice a nessun server quali aziende sta guardando.
mailboxes-title = Le Sue caselle di posta
mailboxes-intro = Aggiunga ogni casella che ha dato alle aziende, anche quelle vecchie. Le risposte arrivano dove ha scritto.
mailboxes-reads-only = Setaright legge solo le risposte alle Sue richieste e non cambia nulla: non viene cancellato, spostato o segnato come letto nulla.
mailbox-add = Aggiungi una casella
mailbox-email = Indirizzo e-mail
mailbox-password = Password o password per app
mailbox-password-note = Conservata nel portachiavi di questo computer, mai in un file.
mailbox-connect = Connetti e controlla
mailbox-hand-only = Nessuna connessione: invio le lettere dal mio programma di posta
mailbox-checked = Connesso. Lettura e invio funzionano; nella casella non è stato cambiato nulla.
mailbox-remove = Rimuovi
mailbox-none = Ancora nessuna casella.
mailbox-not-email = «{ $email }» non è un indirizzo e-mail.
mailbox-email-first = Scriva prima qui sopra l’indirizzo e-mail della casella, poi clicchi di nuovo.
mailbox-exists = { $email } esiste già.
mailbox-needs-name = Inserisca prima il Suo nome in «I Suoi dati»; è il mittente di ogni lettera.
how-password = password
how-browser = accesso dal browser
how-hand-only = nessuna connessione: le lettere vengono passate al Suo programma di posta
details-title = In base a cosa le aziende potrebbero riconoscerLa?
details-intro = Le aziende cercano nei propri dati con questi dati. Un vecchio indirizzo e-mail dimenticato può essere la chiave di un intero account cliente. Conservati solo qui; una lettera contiene soltanto ciò che sceglie.
kind-name = Nomi
kind-email = Indirizzi e-mail
kind-address = Indirizzi postali
kind-phone = Numeri di telefono
kind-birthdate = Data di nascita
detail-add = Aggiungi
detail-note = Nota (facoltativa)
detail-remove = Rimuovi
ai-title = Come devono essere etichettate le risposte?
ai-on-desc = Le regole fisse riconoscono le frasi chiare. Per il resto, un modello linguistico su questo computer legge la risposta e suggerisce un'etichetta, con la frase su cui si basa. Il modello (da 3 a 5 GB) resta su questo computer e funziona solo mentre legge una risposta; nulla lascia il computer.
ai-off-desc = Le frasi chiare vengono riconosciute; tutto il resto arriva a Lei da leggere ed etichettare. Niente da scaricare.
setup-back = Indietro
setup-next = Avanti
setup-finish = Termina la configurazione
setup-later = Può cambiare tutto più tardi in Impostazioni.

## New request.
new-title = Nuova richiesta
new-intro = A chi vuole scrivere?
search-company = Cerca un'azienda o un marchio
search-none = Nessuna azienda trovata. Prova un altro nome o mostra anche aziende di altri paesi.
search-hint = Si cerca solo nell'elenco su questo computer, per i Suoi Paesi.
want-title = Che cosa desidera?
want-access = Ditemi cosa avete
want-access-desc = Quali dati avete su di me, da dove provengono e per quale scopo? (art. 15 GDPR)
want-erasure = Cancellate i miei dati
want-erasure-desc = Cancellate i miei dati. (art. 17 GDPR)
draft-button = Scrivi la richiesta
no-email-in-record = Questa azienda non ha nell'elenco né un indirizzo e-mail né un indirizzo postale; Setaright non può scriverle.
need-mailbox = Aggiunga prima una casella (Impostazioni), così la lettera ha un mittente.
send-from = Invia da
send-from-note = La lettera parte da questa casella e la risposta torna lì. La cosa migliore è la casella con l'indirizzo con cui l'azienda La conosce.

## One request.
history-title = Cronologia
history-sent = { $kind } inviata
history-reply = Risposta: { $label }
history-due = Scadenza
history-today = Oggi
how-computed = Come è stato calcolato

## Companies.
companies-title = Aziende
companies-count = { $count } aziende nell'elenco su questo computer.
update-check = Cerca una nuova versione
update-current = Ha la versione attuale. Non è stato scaricato nulla.
update-new = Nuova versione del { $date }: { $added } nuove, { $changed } modificate, { $removed } rimosse.
update-apply = Usa la nuova versione
update-applied = Elenco aggiornato. Le Sue correzioni sono state mantenute.

## Finding companies in your mailboxes (optional).
found-title = Trova aziende nelle Sue caselle di posta
found-intro = Setaright può cercare quali aziende dell'elenco Le hanno scritto. Vengono letti solo il mittente e la data di ogni messaggio nella posta in arrivo: nessun oggetto, nessun testo, nessun allegato. Non viene cambiato nulla, e il risultato resta su questo computer finché non lo cancella.
found-scan = Leggi mittenti e date
found-scan-again = Leggi di nuovo
found-scanning = Lettura dei mittenti …
found-summary = Il { $date } sono stati letti il mittente e la data di { $messages ->
        [one] un messaggio
       *[other] { $messages } messaggi
    } in { $mailboxes ->
        [one] una casella
       *[other] { $mailboxes } caselle
    }. { $companies ->
        [0] Tra questi non c'è nessuna azienda dell'elenco.
        [one] Tra questi c'è un'azienda dell'elenco.
       *[other] Tra questi ci sono { $companies } aziende dell'elenco.
    }
found-col-company = Azienda
found-col-wrote-to = Ha scritto a
found-col-last = Ultima e-mail
found-already = Richiesta già presente
found-no-email = Nessun indirizzo e-mail registrato
found-more = … mostra altro
found-not-preticked = Nulla è selezionato in anticipo: decide Lei a quale azienda va una richiesta.
found-nothing-sent-title = Qui non viene inviato nulla.
found-nothing-sent = Non viene ancora inviato nulla. Controlli ogni richiesta prima che parta.
found-draft-button = Crea bozze
found-none-ticked = Selezioni almeno un'azienda.
found-not-in-result = «{ $slug }» non è nel risultato.
found-drafted = { $count ->
        [0] Nessuna bozza creata.
        [one] Una bozza creata.
       *[other] { $count } bozze create.
    } Non è stato inviato nulla; le bozze sono nella panoramica.
found-skipped-no-email = Né e-mail né indirizzo postale nell'elenco, quindi nessuna bozza: { $names }
found-skipped-already = Già richiesto, quindi nessuna bozza: { $names }
found-clear = Cancella il risultato
found-cleared = Risultato cancellato.
found-empty = Nessuna azienda dell'elenco trovata.
found-need-mailbox = Serve una casella con una connessione. Setaright non può leggere le caselle senza.
found-need-directory = Carichi prima l'elenco delle aziende (il passo «Paesi», oppure in «Aziende»).

## Settings.
settings-title = Impostazioni
settings-language = Lingua
settings-countries = Paesi
settings-ai = Etichettatura delle risposte
settings-mail-check = Nuova posta
settings-updates = Aggiornamenti
update-this-version = Questo è Setaright { $version }.
update-check-now = Controlla ora
setting-update-check-on-request = Solo quando clicco su «Controlla ora»
setting-update-check-weekly = Una volta alla settimana, all’apertura dell’app
update-privacy = Setaright chiede a GitHub solo il numero della versione più recente. Non viene inviato nulla su di Lei o sulle Sue richieste, e nulla viene scaricato o installato da solo.
update-newest = Hai la versione più recente ({ $version }).
update-available = È uscita la versione { $version } (Lei ha la { $current }). La scarichi da GitHub e la installi al posto di questa; le Sue richieste e impostazioni restano su questo computer.
update-open-page = Apri la pagina di download
update-failed = Impossibile raggiungere GitHub. Controlla la connessione a internet e riprova.
settings-saved = Salvato.

## How a deadline was worked out, by rule.
rule-one_month_from_receipt = Un mese dal giorno in cui è arrivata la richiesta (art. 12, par. 3, GDPR).
rule-moved_to_next_working_day = L'ultimo giorno cadeva in un fine settimana o in un giorno festivo, quindi passa al giorno lavorativo successivo.
rule-unconfirmed_replies_ignored = Le risposte che non ha confermato non vengono contate.
rule-acknowledgement_does_not_move_the_date = Una conferma di ricezione non sposta la data.
rule-closed_by_reply = Una risposta che ha confermato chiude la richiesta.
rule-overdue = L'ultimo giorno è passato senza una risposta che chiuda la richiesta.
rule-extension_notice_within_first_month_three_months_total = L'azienda ha invocato una proroga entro il primo mese: tre mesi in tutto.
rule-extension_notice_after_first_month_not_applied = L'azienda ha invocato una proroga dopo la fine del primo mese; non viene applicata.
rule-extension_reasons_not_checked = Non viene verificato se i motivi della proroga reggano.
rule-id_requested_period_not_running = L'azienda ha chiesto una prova di identità; nessuna data viene contata finché non la fornisce.
rule-id_requested_new_month_from_proof = Decorre un nuovo mese intero dal giorno in cui ha fornito la prova di identità.
rule-id_request_effect_on_period_is_unsettled = Come una richiesta di documento incida sul termine non è chiarito dalla legge; Setaright adotta l'interpretazione prudente.
rule-clarification_waiting_for_your_answer = L'azienda aspetta la Sua risposta. Il termine indicato presuppone che il tempo continui a scorrere; non è stabilito se una domanda di ritorno lo sospenda.
rule-clarification_date_shown_both_ways = Non è stabilito per legge se una domanda di ritorno abbia sospeso il termine, quindi vengono mostrate entrambe le date: la prima se il termine ha continuato a decorrere, la seconda se è rimasto sospeso fino alla Sua risposta. La richiesta risulta scaduta solo dopo la seconda.
history-due-paused = Scadenza se il termine è sospeso
rule-clarification_requested_effect_on_period_not_modelled = Una domanda di ritorno può influire sul termine; Setaright non ne tiene conto.

## Texts the engine reports as fixed kinds (A0c)

note-webform = La scheda indica che l'azienda riceve le richieste tramite il suo modulo web.
note-webform-at = La scheda indica che l'azienda riceve le richieste tramite il suo modulo web: { $url }
note-other-medium = La scheda indica che l'azienda vuole le richieste tramite { $medium }, non per e-mail.
medium-letter = lettera
medium-fax = fax
note-id-document = La scheda indica che questa azienda chiede un documento di identità con ogni richiesta.
note-wants = La scheda elenca ciò che serve all'azienda per identificarLa: { $list }.
note-optional = { $item } (facoltativo)
note-special-text = La scheda indica un testo di richiesta speciale del progetto Datenanfragen.de ({ $names }). Setaright non ha quel testo; la lettera è quella generale, che cita il GDPR.
note-comment = Commento nella scheda: { $comment }
note-scraped = Qualità della scheda: raccolta da una macchina, non controllata da una persona.
note-imported = Qualità della scheda: ripresa da un altro insieme di dati.
note-from-list = Dall'elenco: { $source }. Non controllata da Setaright.

address-from-directory = elenco delle aziende, scheda «{ $slug }»
address-from-directory-source = elenco delle aziende, scheda «{ $slug }» ({ $source })
address-from-typed = inserito da Lei
address-from-request = l'indirizzo a cui è stata inviata la richiesta
address-from-reply = mittente della risposta n. { $number }

text-built-in = Testo integrato, { $kind }, { $language }
text-own = Il Suo testo, { $kind }, { $language }
text-edited = { $name }, modificato da Lei
letter-language-de = tedesco
letter-language-en = inglese
letter-language-cs = ceco
letter-language-el = greco
letter-language-es = spagnolo
letter-language-fr = francese
letter-language-hr = croato
letter-language-it = italiano
letter-language-nl = olandese
letter-language-pt = portoghese
letter-language-ro = rumeno
letter-language-sv = svedese

mail-problem-unreachable = Impossibile raggiungere il server. Sono corretti il nome del server e la porta, e il computer è online?
mail-problem-tls = Non è stato possibile stabilire la connessione cifrata.
mail-problem-login = Il provider ha rifiutato l'accesso: password errata, IMAP disattivato oppure serve una password per app.
mail-problem-sending = La lettura funziona, ma il server di invio ha rifiutato l'accesso.
mail-problem-no-password = Nel portachiavi non c'è nessuna password per questa casella. Rimuova la casella e la aggiunga di nuovo.
mail-problem-no-store = Su questo computer non è disponibile nessun portachiavi (su Linux, per esempio GNOME Keyring o KWallet). Senza, Setaright non può né conservare né leggere una password o una chiave di accesso.
mail-problem-other = Il controllo della casella non è riuscito.
mail-problem-detail = Dettaglio tecnico: { $detail }
provider-unknown = Setaright non conosce i nomi dei server di questo provider. Li inserisca in «IMAP / SMTP».

provider-hint-gmx = Attivi prima l'accesso POP3/IMAP nelle impostazioni di GMX. GMX lo disattiva di nuovo dopo un lungo periodo di inutilizzo.
provider-hint-webde = Attivi prima l'accesso POP3/IMAP nelle impostazioni di WEB.DE. WEB.DE lo disattiva di nuovo dopo un lungo periodo di inutilizzo.
provider-hint-gmail = IMAP è sempre attivo. Accedere con una password richiede la verifica in due passaggi e una password per app; Google dice che le password per app non sono consigliate.
provider-hint-icloud = Crei una password specifica per app per il Suo Apple Account e la usi qui.
provider-hint-t-online = I programmi di posta richiedono una «Passwort für E-Mail-Programme» separata, impostata nel centro clienti Telekom.
provider-hint-mailbox = Il nome utente è l'indirizzo principale. Con l'accesso a due fattori serve una password per app.
provider-hint-posteo = Il nome utente è l'indirizzo Posteo completo. Crei una password per app e la usi per entrambi i server.
provider-hint-microsoft = Microsoft non accetta più password dai programmi di posta (dal 16 settembre 2024). Usi «Accedi dal browser»: accede sulla pagina di Microsoft stessa. Prima, in Outlook.com, attivi Impostazioni, Posta, Inoltro e IMAP, «Consenti a dispositivi e app di usare IMAP».
provider-hint-yahoo = Crei una password per app nelle impostazioni di sicurezza del Suo account Yahoo o AOL e la usi qui.
provider-hint-orange = Secondo quanto risulta: attivi l'accesso POP/IMAP nelle impostazioni di sicurezza dell'account (può servire la rete della Livebox di casa) e crei la password per i programmi di posta di terze parti.
provider-hint-libero = Con l'accesso in due passaggi, Libero richiede una password specifica per app («Password Sicura specifica per app»). Secondo quanto risulta, IMAP può essere limitato sugli account gratuiti.
provider-hint-wp = Secondo quanto risulta: attivi IMAP in Opcje > IMAP/POP; con l'accesso in due passaggi usi la password per i programmi di posta.
provider-hint-onet = Secondo quanto risulta: attivi IMAP in Ustawienia > Konto; con l'accesso in due passaggi usi una password per app.
provider-hint-interia = Secondo quanto risulta: imposti «korzystam z programu pocztowego» su TAK. Secondo quanto risulta, l'accesso in due passaggi blocca del tutto i programmi di posta.
provider-hint-seznam = Con l'accesso in due passaggi, Seznam richiede una password di accesso separata per i programmi di posta. L'accesso dal browser esiste presso Seznam, ma non è ancora in Setaright.
provider-hint-tuta = Tuta non lascia entrare nessun programma di posta nella casella. Scelga «Nessuna connessione»: Setaright prepara ogni lettera e Lei la invia da Tuta.
provider-hint-proton = Proton lascia entrare i programmi di posta solo tramite Proton Bridge nei piani a pagamento. Senza, scelga «Nessuna connessione».

## What the engine refuses, in your words (A0c).
problem-other = Non ha funzionato.
problem-detail-not-yours = Questo dato non è uno dei Suoi, oppure è comunque in ogni lettera.
problem-already-sent = Questa lettera è già stata inviata e non può essere modificata.
problem-saved-for-mail-program = Questa lettera è stata salvata per il Suo programma di posta e non può più essere modificata. Prepari una nuova bozza.
problem-details-requests-only = I dati possono essere scelti solo per le richieste di accesso e di cancellazione.
problem-draft-edited = Questa lettera non corrisponde più al suo testo: è stata modificata, oppure da allora sono cambiati il testo o i Suoi dati. Prepari una nuova bozza per scegliere i dati.
problem-answer-gap = La lettera ha ancora lo spazio contrassegnato. Scriva prima lì la Sua risposta; poi si potrà inviare.
problem-no-details-place = Il Suo testo della lettera non ha un posto per altri dati. Metta { "{{details}}" } su una riga a sé dove devono andare.
problem-letter-needs-name = La lettera ha bisogno del Suo nome. Lo aggiunga in «I Suoi dati».
problem-letter-needs-address = La lettera ha bisogno del Suo indirizzo postale. Lo aggiunga in «I Suoi dati».
problem-letter-needs-company = La lettera ha bisogno del nome dell'azienda.
problem-empty = Scriva prima qualcosa.
problem-detail-kind = Setaright non conosce questo tipo di dato.
problem-not-email = «{ $value }» non è un indirizzo e-mail.
problem-detail-exists = «{ $value }» esiste già.
problem-directory-empty = L'elenco delle aziende è vuoto. Lo carichi in «Aziende».
problem-record-no-email = L'elenco non ha né un indirizzo e-mail né un indirizzo postale per { $company }; Setaright non può scriverle. Non è stato redatto nulla.
problem-publisher-http = Datenanfragen.de ha risposto con l'errore HTTP { $code }. Non è stato cambiato nulla.
problem-directory-shrank = La nuova versione ha solo { $new } aziende contro le { $now } attuali. Sembra difettosa, quindi non è stato cambiato nulla.
problem-directory-unreadable = Non è stato possibile leggere l'elenco pubblicato. Non è stato cambiato nulla.
problem-not-overdue = Questa richiesta non è ancora in ritardo. Un sollecito viene proposto una volta scaduto il termine.
problem-no-connection = La casella { $account } non ha una connessione; Setaright non può inviare da essa. Invii la lettera dal Suo programma di posta.
directory-problem = Non è stato possibile caricare l'elenco. Il computer è online?

## Local AI in the app (A6).
ai-read = { $count ->
        [one] L'IA locale ha letto una risposta che le regole fisse avevano lasciato aperta.
       *[other] L'IA locale ha letto { $count } risposte che le regole fisse avevano lasciato aperte.
    } I suoi suggerimenti contano solo quando li accetta.
ai-no-model = L'IA locale è attiva, ma non è configurato nessun modello (Impostazioni). Ciò che le regole fisse hanno lasciato aperto attende Lei senza un suggerimento.
ai-not-started = Non è stato possibile avviare l'IA locale. Ciò che le regole fisse hanno lasciato aperto attende Lei senza un suggerimento.
ai-model-ready = Modello: { $file } ({ $size } GB), su questo computer. Viene avviato solo quando una risposta ne ha bisogno e poi fermato.
ai-model-missing = Nessun modello configurato. Ne scarichi uno con un clic, oppure inserisca il percorso di un file di modello (.gguf).
ai-no-runner = Il programma llama.cpp («llama-server») non è stato trovato su questo computer.
ai-engine-packed = Motore di IA: llama.cpp { $version }, integrato nell’app.
ai-engine-other = Motore di IA: llama.cpp { $version }, da { $path }.
ai-model-no-file = Non c'è nessun file in { $path }.
ai-model-path = File del modello (.gguf)
ai-model-save = Salva

## Record notes next to a letter (A9).
letter-record-notes = Che cosa dice l'elenco delle aziende
letter-record-notes-hint = Solo a titolo informativo: Setaright non cambia nulla nella lettera per questo motivo.

## Server settings from Thunderbird's database (M6).
mailbox-checked-ispdb = Connesso. Lettura e invio funzionano; nella casella non è stato cambiato nulla. Le impostazioni del server provengono dal database di Thunderbird ({ $provider }); l'accesso appena effettuato le ha confermate.
mailbox-ispdb-unchecked = Le impostazioni del server provengono dal database di Thunderbird ({ $provider }) e non sono state verificate da Setaright. Può inserirne altre in «IMAP / SMTP».

## Browser sign-in in the app (M1).
signin-button = Accedi dal browser
signin-microsoft = Accedi con Outlook.com / Hotmail
signin-google = Accedi con Gmail
signin-no-address = Il provider non ha indicato con quale indirizzo ha effettuato l’accesso. Non è stato salvato nulla. Scriva l’indirizzo qui sopra e acceda di nuovo.
signin-other-address = Ha effettuato l’accesso come { $signed }, ma qui sopra ha scritto { $typed }. Non è stato salvato nulla. Svuoti il campo o scriva l’indirizzo con cui ha effettuato l’accesso.
signin-waiting = In attesa dell'accesso nel browser …
signin-note = Per Outlook.com, Hotmail, Live e Gmail: accede sulla pagina del provider stesso. Setaright non vede mai la Sua password; il portachiavi conserva solo una chiave di accesso, che può revocare presso il provider in qualsiasi momento.
signin-not-offered = Setaright non ha un accesso dal browser per { $email }. Usi una password o una password per app.
signin-not-registered = L'accesso con { $provider } arriverà quando Setaright sarà registrato lì come app. Fino ad allora scelga «Nessuna connessione» e invii le lettere dal Suo programma di posta.
signin-failed = L'accesso dal browser non ha funzionato. Non è stato memorizzato nulla.
signin-no-refresh = Il provider non ha fornito una chiave di accesso duratura. Non è stato memorizzato nulla.
mailbox-signed-in = Accesso effettuato ({ $provider }). Lettura e invio funzionano; nella casella non è stato cambiato nulla. Setaright non ha mai visto la Sua password.
problem-signin-timeout = L'accesso dal browser non è stato completato entro 5 minuti. Non è stato memorizzato nulla.
problem-signin-mismatch = La risposta del browser non apparteneva a questo accesso. Non è stato memorizzato nulla.
problem-signin-refused = Il provider ha rifiutato l'accesso ({ $code }). Non è stato memorizzato nulla.

## Downloading the model, only on a click (A6).
ai-download = Scarica il modello: { $name } ({ $size } GB)
ai-download-licence = Gemma 4 di Google DeepMind, licenza Apache 2.0. Viene scaricato solo quando fa clic, direttamente da Hugging Face, e controllato prima dell'uso. Hugging Face vede solo l'indirizzo di questo computer.
ai-download-progress = { $done } di { $total } GB scaricati
ai-download-cancel = Ferma
ai-download-cancelled = Fermato. Il prossimo clic riprende da dove si era fermato.
ai-download-done = Modello scaricato e controllato. L'IA locale è pronta.
ai-download-failed = Non è stato possibile scaricare il modello.
ai-download-running = Un modello è già in corso di download.
ai-model-delete = Elimina il file del modello ({ $size } GB)
ai-model-deleted = File del modello eliminato.

## Changing a letter yourself.
letter-edit = Modifica il testo
letter-edit-save = Salva le modifiche
letter-edit-cancel = Annulla
letter-edit-note = Modifica solo questa lettera; il testo integrato resta com'è. Poi rilegge tutta la lettera prima che possa essere inviata.
letter-edit-subject = Oggetto
letter-edited = Lettera modificata. La rilegga tutta.
problem-subject-empty = La lettera ha bisogno di un oggetto.
problem-body-empty = La lettera ha bisogno di un testo sotto l'oggetto.
problem-placeholder = La lettera contiene ancora segnaposto con {"{{"}. Scriva i dati per esteso.
problem-too-long = La lettera è troppo lunga.

## Your own letter texts.
settings-letter-texts = Testi delle lettere
own-texts-intro = Può sostituire ogni testo di lettera integrato con il Suo. Viene usato per tutte le nuove lettere di quel tipo; le lettere già preparate restano come sono. Setaright compila i segnaposto quando prepara una lettera.
own-text-tag = testo proprio
built-in-text-tag = integrato
own-text-edit = Modifica
own-text-placeholders = Segnaposto che questa lettera può compilare:
own-text-save = Salva come mio testo
own-text-reset-button = Usa di nuovo il testo integrato
own-text-saved = Testo proprio salvato. Le nuove lettere di questo tipo lo usano.
own-text-reset = Viene usato di nuovo il testo integrato.
own-text-note-name = Nota: il testo non usa {"{{name}}"}, quindi non dice chi è Lei.
own-text-note-details = Nota: il testo non usa {"{{details}}"}; i dati che sceglie per una lettera (per esempio un vecchio indirizzo e-mail) non possono esservi inseriti.
own-text-note-request-date = Nota: il sollecito non usa {"{{request_date}}"}, quindi non dice a quale richiesta si riferisce.
problem-unclosed = Il testo ha un {"{{"} senza la chiusura {"}}"}.
problem-unknown-placeholder = { $name } non è un segnaposto che questa lettera può compilare.
check-mail-running = Le caselle di posta sono in lettura proprio ora. Riprovi tra un momento.

## Encryption and recovery key.
recovery-title = La Sua chiave di recupero
recovery-intro = I Suoi dati in Setaright sono cifrati. La chiave è conservata nel portachiavi di questo computer; non c'è nulla da digitare. Scriva queste 24 parole su carta e le conservi con cura: solo con esse i Suoi dati possono essere riaperti se il portachiavi va perso o se passa a un altro computer.
recovery-warning = Senza il portachiavi e senza queste parole i Suoi dati non possono più essere letti. Nessuno può allora ripristinarli, nemmeno noi. Gli originali delle Sue lettere e risposte restano nella Sua casella di posta.
recovery-confirm-check = Ho scritto le 24 parole.
recovery-continue = Continua
restore-title = Sblocca i Suoi dati
restore-intro = I Suoi dati sono cifrati, ma la loro chiave non è nel portachiavi di questo computer, per esempio dopo il passaggio a un altro computer. Inserisca le Sue 24 parole, separate da spazi.
restore-button = Sblocca
restore-done = Sbloccato. La chiave è di nuovo nel portachiavi di questo computer.
problem-recovery-invalid = Queste non sono 24 parole di recupero valide. Controlli ogni parola.
problem-recovery-wrong = Queste parole non aprono questi dati. Appartengono a un'altra configurazione?

## Deleting stored replies.
reply-delete = Elimina questa risposta
reply-delete-confirm = Eliminarla? Setaright dimentica questa risposta e la sua etichetta. L'originale resta nella Sua casella di posta.
reply-delete-yes = Sì, elimina
reply-delete-no = Annulla
reply-deleted = Risposta eliminata. L'originale è ancora nella Sua casella di posta.
settings-stored-replies = Risposte memorizzate
replies-delete-all = Elimina tutte le risposte memorizzate
replies-delete-all-confirm = Eliminarle tutte? Setaright dimentica ogni risposta e la sua etichetta; le Sue richieste, lettere e scadenze restano. Gli originali restano nelle Sue caselle di posta.
replies-deleted-all = { $count ->
        [0] Nessuna risposta era memorizzata.
        [one] Una risposta eliminata.
       *[other] { $count } risposte eliminate.
    } Gli originali sono ancora nelle Sue caselle di posta.
replies-keep-note = Setaright non elimina nulla da solo. Le risposte restano memorizzate finché non le elimina.
search-all-countries = Mostra anche aziende di altri Paesi

## Two more fixed labels (L3, 12 Nov 2026).
label-undeliverable = Non recapitata
label-undeliverable-desc = Un server di posta segnala che la richiesta non ha potuto essere recapitata. L'azienda potrebbe non averla mai ricevuta.
label-portal_requested = Rimanda a un modulo o a un portale
label-portal_requested-desc = L'azienda chiede che la richiesta venga fatta tramite un modulo web, un portale o un altro canale.
rule-undeliverable_period_not_running = La richiesta non è stata recapitata: nessun termine decorre finché non la invia di nuovo.
rule-portal_requested_does_not_move_the_date = Il rinvio a un modulo o a un portale non cambia il termine.
status-undeliverable = Non recapitata
extra-title = Altri elenchi di aziende
extra-intro = Elenchi di contatti per la protezione dei dati di altri paesi, da fonti pubbliche. Un elenco viene scaricato solo quando fa clic, direttamente da dove è pubblicato, e resta su questo computer. Setaright non ne ha verificato le voci; quando l'elenco principale contiene l'azienda, si usa la sua voce.
extra-cnil-name = Francia: organizzazioni con un responsabile della protezione dei dati (CNIL)
extra-cnil-about = Circa 34 MB. Vengono conservati solo indirizzi di una funzione, come dpo@; gli indirizzi che potrebbero indicare una persona e i numeri di telefono vengono esclusi.
extra-mddr-name = Paesi Bassi: My Data Done Right
extra-mddr-about = Circa 2 MB, recuperati in piccole parti. In parte obsoleto.
extra-load = Scarica
extra-reload = Scarica di nuovo
extra-remove = Rimuovi
extra-loading = Download in corso … può richiedere un minuto.
extra-have = Organizzazioni: { $count }. Fonte: { $source }
extra-loaded = Fatto. Organizzazioni acquisite: { $count }.
extra-removed = L'elenco è stato rimosso da questo computer.
notices-title = Note sul software open source
notices-intro = Setaright è realizzato con software open source e usa dati aperti. Ecco i loro nomi e le loro licenze.
notices-show = Mostra
rule-three_months_dsg_ekd = Tre mesi dal giorno in cui è arrivata la richiesta (§ 16, comma 3, DSG-EKD, legge ecclesiastica sulla protezione dei dati).
rule-extension_not_applied_dsg_ekd = Una proroga secondo la legge ecclesiastica non viene calcolata: la data resta invariata.
extra-maybe-newer = data.gouv.fr aggiorna questo elenco ogni mese; potrebbe esserci una versione più recente. Scaricatelo di nuovo per ottenerla.
about-title = Informazioni su Setaright
about-free = Setaright è gratuito e open source. Se vi è utile, potete sostenerne lo sviluppo.
about-support = Sostieni il progetto

## Redesigned screens.
nav-home = Home
ask-company = + Scrivi a un'azienda
ask-by-name = Cerca un'azienda per nome
ask-title = Scrivi a un'azienda
ask-intro = Cerchi per nome, oppure
back-home = ← Home
choose-address = Scegli un indirizzo
connect-title = Quali aziende hanno i Suoi dati?
connect-intro = Colleghi la casella che usa per acquisti e account. Setaright elenca le aziende che Le scrivono. È Lei a scegliere chi riceve una richiesta.
connect-privacy = Vengono letti solo mittente e data di ogni messaggio, mai il testo. Tutto resta su questo computer. Con Outlook.com e Gmail accede sulla loro pagina; Setaright non vede mai la Sua password.
connect-skip = Salta: scelgo le aziende per nome
country-home-question = Dove vive?
country-others = Altri paesi in cui fa acquisti o ha account
find-in-mailbox = scelga tra le aziende nella Sua casella
found-heading = Aziende che Le scrivono: { $count }
found-scanning-note = Solo mittenti e date. Ci vuole circa un minuto.
found-show-all = Mostra altre { $count }
found-tick = Spunti quelle a cui vuole scrivere. Non viene ancora inviato nulla.
found-wrote = ultimo messaggio il { $date } · messaggi: { $count }
goes-to = Va a { $address }
helper-title = Assistente risposte
helper-use = Usa l'assistente risposte
helper-settings-intro = L'assistente risposte legge le risposte delle aziende su questo computer e suggerisce cosa significano. Conferma sempre Lei. Nessuna e-mail lascia questo computer.
helper-offer-title = È arrivata la Sua prima risposta
helper-offer-text = Un assistente può leggere le risposte delle aziende e dirLe cosa significano. Funziona su questo computer, quindi nessuna e-mail lo lascia. Un download di circa 3 GB.
helper-by-hand = Le ordino io
helper-download = Scarica l'assistente risposte
helper-downloading = Download dell'assistente risposte …
home-empty-title = Ancora nessuna richiesta
home-empty-intro = Trovi le aziende che Le scrivono, oppure scriva a una per nome.
home-tab-all = Tutte
home-tab-needs = Per Lei
home-tab-wait = In attesa
home-tab-done = Fatte
later = Più tardi
letter-included = Cosa è incluso
looks-like = Sembra
something-else = No, è altro
what-does-it-say = Cosa dice questa risposta?
mailbox-other = Altra casella (Libero, Virgilio …)
no-email-has-post = Non è registrato alcun indirizzo e-mail. Inseriscine uno o invia una lettera per posta.
no-reply-warning = Sembra un indirizzo no-reply. Forse nessuno leggerà ciò che invii lì.
prepare-requests = Prepara le richieste: { $count }
privacy-policy-tip = Suggerimento: l'informativa privacy dell'azienda di solito indica l'indirizzo giusto.
request-kept = Tenuta come bozza. La trova nella Home.
request-n-of = Richiesta { $n } di { $total }
request-skip = Salta
search-label = Nome dell'azienda
sender-choice = { $address } · messaggi: { $count }
senders-found = Trovati nella Sua casella. Ne scelga uno:
settings-more = Altro
setup-step-of = Passo { $step } di { $steps }
typed-example = es. privacy@azienda.example
typed-label = Invia la richiesta a questo indirizzo e-mail
welcome-title = Si riprenda i Suoi dati
welcome-intro = Setaright chiede alle aziende cosa sanno di Lei, o di cancellarlo, e segue le loro risposte. Funziona solo su questo computer.
who-title = Chi fa la richiesta?
who-intro = Le aziende hanno bisogno di nome e indirizzo per trovarLa nei loro archivi. Li inserisce una volta; restano su questo computer.
who-name = Nome completo
who-street = Via e numero civico
who-postcode = CAP
who-town = Città
who-needed = Compili nome, via e città.
who-continue = Mostra le richieste
who-optional = Facoltativo: aiuti le aziende a trovarLa
who-optional-note = Questi dati vengono inseriti in ogni nuova richiesta, così l'azienda può trovare anche registrazioni meno recenti. Può deselezionarli in qualsiasi richiesta.
who-former = Un indirizzo precedente
who-former-example = es. Via Vecchia 5, 00100 Roma
who-former-note = indirizzo precedente
who-other = Un altro indirizzo e-mail che ha usato
who-other-example = es. giulia1987@hotmail.it
write-by-post = Invia invece una lettera per posta
write-to-address = Scrivi una richiesta a questo indirizzo
who-now = Il Suo nome e il Suo indirizzo attuale
who-save = Salva e controlla le richieste
who-missing = Compili questo campo.
who-email-bad = Non è un indirizzo e-mail.
who-remove = Rimuovi
who-other-addresses = Indirizzi precedenti
who-add-address = Aggiungi un indirizzo precedente
who-other-emails = Altri indirizzi e-mail usati
who-add-email = Aggiungi un indirizzo e-mail
home-find-button = Trova le aziende nella mia casella
draft-delete = Elimina questa richiesta
draft-delete-confirm = Clicchi di nuovo per eliminare
draft-delete-note = Non è mai stata inviata, quindi l'azienda non ne sa nulla.
draft-deleted = Richiesta eliminata.
draft-delete-sent = Una richiesta inviata resta registrata e non si può eliminare.
address-from-directory-short = Dall’elenco { $source }
request-next-running = L’azienda ha tempo fino al { $date } per rispondere. Quando arriva la risposta, Setaright la mostra qui.
request-next-reply = È arrivata una risposta. La legga e confermi cosa dice.
request-next-overdue = Il termine è scaduto senza una risposta completa. Di solito ora si invia un sollecito.
request-next-waiting = L’azienda ha bisogno di qualcosa da Lei prima di rispondere. Legga la sua ultima risposta.
request-next-question = L'azienda Le ha rivolto una domanda. Scriva la Sua risposta nello spazio contrassegnato, la controlli e la invii. Finché non risponde, Setaright non può sapere se il termine dell'azienda stia decorrendo.
request-next-closed = Questa richiesta è chiusa. Non c’è altro da fare.
reply-to-request = Vedi la richiesta
provider-guide-title = Prima di collegare { $provider }
provider-guide-empty = Scriva sopra il Suo indirizzo e-mail: Setaright Le mostra cosa attivare prima presso il Suo provider.
provider-steps-gmx =
    Acceda a gmx.net da un computer. Faccia clic sul cerchio con le Sue iniziali, poi su «E-Mail-Einstellungen».
    In «E-Mail empfangen» apra «POP3/IMAP» e attivi «POP3- und IMAP-Zugriff erlauben».
    Con l’accesso a due fattori: in «Account verwalten», «Login & Sicherheit», «App-Passwörter» crei una password per le app e la scriva qui sotto al posto della password GMX.
    GMX disattiva l’accesso dopo un lungo periodo di inutilizzo. Se Setaright non riesce più a collegarsi, lo riattivi.
provider-steps-webde =
    Acceda a web.de da un computer. Faccia clic sul cerchio con le Sue iniziali, poi su «E-Mail-Einstellungen».
    In «E-Mail empfangen» apra «POP3/IMAP» e attivi «POP3- und IMAP-Zugriff erlauben».
    Con l’accesso a due fattori: in «Account verwalten», «Login & Sicherheit», «App-Passwörter» crei una password per le app e la scriva qui sotto al posto della password WEB.DE.
    WEB.DE disattiva l’accesso dopo un lungo periodo di inutilizzo. Se Setaright non riesce più a collegarsi, lo riattivi.
provider-steps-gmail =
    La via più semplice: usi il pulsante Gmail qui sopra. Così qui non serve alcuna password.
    Per usare una password: attivi la verifica in due passaggi nel Suo account Google.
    Crei una password per le app su myaccount.google.com/apppasswords e la scriva qui sotto.
provider-steps-icloud =
    Acceda a account.apple.com. L’autenticazione a due fattori deve essere attiva.
    In «Sign-In and Security» scelga «App-Specific Passwords» e ne crei una.
    Scriva quella password qui sotto, non la password del Suo Account Apple.
provider-steps-mailbox =
    In mailbox.org faccia clic sull’ingranaggio, poi «Alle Einstellungen», «Sicherheit», «E-Mail-App-Passwörter».
    Crei una password per IMAP e SMTP e la scriva qui sotto. Con l’accesso a due fattori è necessaria; altrimenti va bene anche la password normale.
provider-steps-t-online =
    Acceda al Kundencenter di Telekom. Apra «Profil verwalten», «Login-Daten», «Weitere Passwörter».
    Imposti lì la «Passwort für E-Mail-Programme». Non dovrebbe coincidere con la password di accesso Telekom. La scriva qui sotto.
    All'estero Telekom consente di inviare e ricevere posta solo nella propria app Mail o nell'E-Mail Center, quindi Setaright potrebbe non connettersi durante i viaggi.
provider-steps-posteo =
    Nella webmail di Posteo apra le impostazioni, poi «My account», «Password and security».
    Sotto «App passwords» ne crei una e confermi con la Sua password Posteo. La copi subito: Posteo la mostra una sola volta.
    La scriva qui sotto. Se la «protezione aggiuntiva dell'account e-mail» («additional email account protection») è attiva, Le serve; altrimenti funziona anche la normale password Posteo.
provider-steps-yahoo =
    Apra la pagina di sicurezza del Suo account Yahoo: login.yahoo.com/account/security.
    In «External connections» scelga «Create app password», le dia un nome e la generi.
    Scriva quella password qui sotto.

suggest-button = Suggerisci risposte
suggest-intro = L'assistente risposte su questo computer può suggerire risposte alla domanda dell'azienda. Lei ne sceglie una e può comunque modificarla. Non viene inviato nulla.
suggest-working = L'assistente sta leggendo la domanda. Può richiedere un minuto.
suggest-pick = Usa questa risposta
suggest-not-possible = Le risposte si possono suggerire solo per una risposta non ancora inviata alla domanda di un'azienda.
suggest-no-helper = L'assistente risposte non è attivo. Lo attivi nelle impostazioni per ricevere risposte suggerite, oppure scriva Lei la risposta.
suggest-failed = Questa volta l'assistente non è riuscito a suggerire una risposta. La scriva Lei.
