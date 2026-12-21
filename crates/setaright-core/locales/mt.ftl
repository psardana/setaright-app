# Machine-translated from en.ftl on 12 November 2026; not yet reviewed by a native speaker.
# Setaright, Maltese. Message IDs are shared by all languages.

app-name = Setaright

## The nine fixed labels for a company's reply, with one line each.
label-auto_reply = Tweġiba awtomatika
label-auto_reply-desc = Avviż li m'iniex fl-uffiċċju jew irċevuta awtomatika.
label-acknowledged = Rċevuta kkonfermata
label-acknowledged-desc = Il-kumpanija rċeviet it-talba, xejn aktar.
label-id_requested = Meħtieġa l-ID
label-id_requested-desc = Il-kumpanija trid prova ta' min int.
label-clarification_requested = Mistoqsija lura
label-clarification_requested-desc = Il-kumpanija teħtieġ dettall minnek.
label-extension_claimed = Mitlub iktar żmien
label-extension_claimed-desc = Il-kumpanija testendi l-iskadenza.
label-answered = Mweġjba
label-answered-desc = Il-kumpanija tat l-informazzjoni.
label-refused = Miċħuda
label-refused-desc = Il-kumpanija tirrifjuta t-talba.
label-deleted = Imħassra
label-deleted-desc = Il-kumpanija tikkonferma t-tħassir.
label-unclear = Mhux ċar
label-unclear-desc = Ma jaqbel ma' ebda waħda minn dawn ta' fuq.

## Kinds of letter.
kind-access = Talba għal aċċess
kind-erasure = Talba għal tħassir
kind-reminder = Tfakkira
kind-id_reply = Tweġiba għat-talba tal-ID
kind-clarification_reply = Tweġiba għall-mistoqsija tal-kumpanija

## Where a request stands.
due-on = Tiskadi { $date }
overdue-days = { $days ->
    [one] skadiet { $days } jum ilu
    [two] skadiet { $days } jumejn ilu
    [few] skadiet { $days } ijiem ilu
    [many] skadiet { $days } jum ilu
   *[other] skadiet { $days } jum ilu
}
days-left = { $days ->
    [one] baqa' { $days } jum
    [two] baqgħu { $days } jumejn
    [few] baqgħu { $days } ijiem
    [many] baqa' { $days } jum
   *[other] baqa' { $days } jum
}
waiting-for-proof = Nistennew il-prova tal-identità tiegħek
closed = Magħluqa
overdue-note = "Skaduta" tgħid dak li jgħid il-kalendarju, mhux li kumpanija kisret il-liġi.

## Who decided a label.
decided-rules = Regoli
decided-model = IA lokali
decided-person = Int
decided-nobody = Ħadd
confirmed-by-you = ikkonfermat minnek
not-confirmed = mhux ikkonfermat

## Settings.
setting-local-ai-on = Regoli fissi u IA lokali
setting-local-ai-off = Regoli fissi biss, mingħajr IA
setting-mail-check-on-request = Biss meta nikklikkja "Iċċekkja l-posta"
setting-mail-check-every-6-hours = Meta tinfetaħ u kull 6 sigħat

## Sending.
send-button = Ibgħat lil { $company }
read-all-checkbox = Qrajt it-talba kollha.
nothing-sent = Ma ntbagħat xejn.

## Dates. Months and weekdays by number (1 = January, 1 = Monday).
month-1 = Jannar
month-2 = Frar
month-3 = Marzu
month-4 = April
month-5 = Mejju
month-6 = Ġunju
month-7 = Lulju
month-8 = Awwissu
month-9 = Settembru
month-10 = Ottubru
month-11 = Novembru
month-12 = Diċembru
month-name-1 = Jannar
month-name-2 = Frar
month-name-3 = Marzu
month-name-4 = April
month-name-5 = Mejju
month-name-6 = Ġunju
month-name-7 = Lulju
month-name-8 = Awwissu
month-name-9 = Settembru
month-name-10 = Ottubru
month-name-11 = Novembru
month-name-12 = Diċembru
month-short-1 = Jan
month-short-2 = Fra
month-short-3 = Mar
month-short-4 = Apr
month-short-5 = Mej
month-short-6 = Ġun
month-short-7 = Lul
month-short-8 = Aww
month-short-9 = Set
month-short-10 = Ott
month-short-11 = Nov
month-short-12 = Diċ
weekday-1 = It-Tnejn
weekday-2 = It-Tlieta
weekday-3 = L-Erbgħa
weekday-4 = Il-Ħamis
weekday-5 = Il-Ġimgħa
weekday-6 = Is-Sibt
weekday-7 = Il-Ħadd
date-short = { $day } { $month }
date-medium = { $day } { $month } { $year }
date-long = { $weekday }, { $day } { $month } { $year }

## Navigation and the top bar.
nav-overview = Ħarsa ġenerali
nav-new = Talba ġdida
nav-companies = Kumpaniji
nav-details = Id-dettalji tiegħek
nav-settings = Settings
check-mail = Iċċekkja l-posta
checked-at = Il-posta ġiet iċċekkjata l-aħħar fi { $time }
checked-never = Il-posta għadha ma ġietx iċċekkjata
check-mail-done = { $count ->
    [0] L-ebda tweġiba ġdida.
    [one] Tweġiba ġdida waħda.
    [two] Żewġ tweġibiet ġodda.
    [few] { $count } tweġibiet ġodda.
    [many] { $count } tweġiba ġdida.
   *[other] { $count } tweġiba ġdida.
}

## Overview.
overview-title = { $count ->
    [0] Xejn ma jeħtieġek illum
    [one] Ħaġa waħda teħtieġek illum
    [two] Żewġ affarijiet jeħtieġuk illum
    [few] { $count } affarijiet jeħtieġuk illum
    [many] { $count } ħaġa jeħtieġuk illum
   *[other] { $count } ħaġa jeħtieġuk illum
}
todo-reply = { $company } weġbet.
todo-reply-suggest = { $company } weġbet. L-IA lokali tissuġġerixxi "{ $label }".
todo-reply-when = Tweġiba tal-{ $date }
todo-reply-action = Aqra t-tweġiba
todo-overdue = L-iskadenza ta' { $company } għaddiet fil-{ $date }.
todo-overdue-when = L-aħħar tweġiba: { $label }, { $date }
todo-overdue-when-none = L-ebda tweġiba s'issa
todo-overdue-action = Abbozza tfakkira
todo-answer-action = Ħejji t-tweġiba tiegħek
todo-draft = L-ittra tiegħek lil { $company } ma ntbagħtitx.
todo-draft-when = Abbozz tal-{ $date }
todo-draft-action = Iċċekkja u ibgħat
home-action-view = Ara
your-requests = It-talbiet tiegħek
count-open-done = Miftuħa { $open }   Lesta { $done }
column-company = Kumpanija
column-status = Stat
today-marker = illum
sub-sent = { $kind }, mibgħuta { $date }
sub-draft = { $kind }, abbozz tal-{ $date }
lane-not-sent = għadha ma ntbagħtitx
deadline-on = Skadenza { $date }
status-reply-waits = Tweġiba tistennik
status-not-sent = Mhix mibgħuta
status-answered-on = fil-{ $date }, { $who }
legend-running = Skadenza għaddejja
waiting-for-answer = Qed tistenna r-risposta tiegħek
legend-overdue = Skadenza għaddiet
legend-reply-confirmed = Tweġiba, ikkonfermata minnek
legend-reply-waiting = Tweġiba, tistennik
no-requests = Għad m'hemm l-ebda talba. Abbozza waħda taħt "Talba ġdida".

## Reply review.
reply-title = Tweġiba minn { $company }
reply-meta-from = Minn
reply-meta-on = Fi
reply-meta-subject = Suġġett
label-heading = Tikketta
ai-suggests = L-IA lokali tissuġġerixxi
suggestion-basis = Ibbażata fuq is-sentenza mmarkata. Ma tgħodd xejn sakemm taqbel.
accept-suggestion = Iva, { $label }
classify-otherwise = Agħżel tikketta oħra
confirm-label = Ikkonferma: { $label }
set-label = Issettja din it-tikketta
marked-note = Is-sentenza mmarkata hija dik li fuqha tistrieħ it-tikketta.
quote-outside = Il-kwotazzjoni mhix fit-test ta' fuq; hija mis-suġġett jew minn intestatura: { $quote }
quote-removed-note = L-ittra tiegħek stess ikkwotata taħt it-tweġiba hija moħbija.
hidden-text-note = Din l-e-mail tgħammex test li programm tal-posta ma juriex. Ma nqarax. Jgħid:
no-suggestion-note = Ir-regoli fissi ma sabu l-ebda sentenza ċara. Jekk jogħġbok aqra t-tweġiba u agħżel.
labels-fixed-note = Tikketti kkonfermati biss iċaqalqu skadenza jew jagħlqu talba. It-tikketti huma lista fissa; Setaright ma jagħti l-ebda parir dwar x'għandek tagħmel wara.
label-saved = Tikketta ssejvjata.
back-to-overview = Ħarsa ġenerali

## Letter.
letter-not-sent = Għadha ma ntbagħtitx
letter-sent-on = Intbagħtet fil-{ $date }
field-to = Lil
field-from = Minn
field-subject = Suġġett
field-address-from = Indirizz minn
field-text = Test tal-ittra
letter-whole = It-test ta' fuq huwa l-messaġġ kollu. Fit-test tal-ittra tpoġġew biss ismek, l-indirizz tiegħek, il-kumpanija, id-dati u d-dettalji li mmarkajt; Setaright ma jikteb u ma jbiddel l-ebda sentenza.
letter-details-title = Dawn id-dettalji jidħlu fl-ittra
letter-details-always = Ismek u l-indirizz attwali tiegħek dejjem ikunu fiha.
letter-details-minimal = Biss kemm hu meħtieġ biex il-kumpanija ssibek. Dak li ma tmarkax, ma titgħallmux.
letter-details-none = L-ebda dettall ieħor ma ġie ssejvjat. Taħt “Id-dettalji tiegħek” tista' żżid indirizzi e-mail qodma u indirizzi preċedenti.
letter-details-sender = l-indirizz li minnu tintbagħat din l-ittra
letter-details-updated = L-ittra nbidlet. Jekk jogħġbok aqraha mill-ġdid kollha kemm hi.
goes-via = Titlaq mill-kaxxa postali tiegħek { $account } ({ $host }).
goes-by-post = Din il-kumpanija m'għandhiex indirizz tal-email fid-direttorju, għalhekk l-ittra tmur bil-posta. Setaright tissejvjaha bħala PDF: ipprintjaha, iffirmaha u ibgħatha.
pdf-button = Issejvja bħala PDF biex tipprintja
pdf-saved = Issejvjata bħala { $file }. Ipprintjaha, iffirmaha u ibgħatha, imbagħad niżżel il-jum li bgħattha.
posted-title = Intbagħtet?
posted-intro = Il-perjodu ta' xahar jgħodd mill-jum li tibgħat l-ittra.
posted-label = Intbagħtet fil-
posted-button = Niżżel bħala mibgħuta
posted-done = Imniżżel: intbagħtet fil-{ $date }. Il-perjodu jgħodd minn dak il-jum.
posted-date-bad = Agħti l-jum li bgħatt l-ittra: mhux fil-futur u mhux qabel id-data tal-ittra.
by-post-short = bil-posta (ittra biex tipprintja)
by-post-note = L-ebda indirizz tal-email fid-direttorju: l-ittra tmur bil-posta. Setaright tagħmel PDF biex tipprintjah.
keep-draft = Żomm bħala abbozz
must-tick = Immarka l-kaxxa l-ewwel: xejn ma jintbagħat jekk ma qrajtx l-ittra kollha.
letter-changed = Ma ntbagħtitx: l-ittra nbidlet wara li nfetħet dan l-iskrin. Aqraha mill-ġdid.
letter-sent = Intbagħtet. Il-messaġġ huwa rreġistrat mat-talba tiegħu.

## Countries (ISO codes as the company directory uses them).
country-at = L-Awstrija
country-be = Il-Belġju
country-bg = Il-Bulgarija
country-cy = Ċipru
country-cz = Ir-Repubblika Ċeka
country-de = Il-Ġermanja
country-dk = Id-Danimarka
country-ee = L-Estonja
country-es = Spanja
country-fi = Il-Finlandja
country-fr = Franza
country-gr = Il-Greċja
country-hr = Il-Kroazja
country-hu = L-Ungerija
country-ie = L-Irlanda
country-it = L-Italja
country-lt = Il-Litwanja
country-lu = Il-Lussemburgu
country-lv = Il-Latvja
country-mt = Malta
country-nl = L-Olanda
country-pl = Il-Polonja
country-pt = Il-Portugall
country-ro = Ir-Rumanija
country-se = L-Iżvezja
country-si = Is-Slovenja
country-sk = Is-Slovakkja
country-is = L-Islanda
country-li = Il-Liechtenstein
country-no = In-Norveġja
country-ch = L-Iżvizzera
country-gb = ir-Renju Unit

## Set-up.
setup-welcome = Merħba f'Setaright
setup-intro = Biha tistaqsi lill-kumpaniji liema data għandhom dwarek, u titlob li titħassar. Kollox jibqa' f'dan il-kompjuter.
setup-step-countries = Pajjiżi
setup-step-mailboxes = Kaxxi postali
setup-step-details = Id-dettalji tiegħek
setup-step-ai = IA lokali
setup-step-found = Sib il-kumpaniji (mhux obbligatorju)
language-menu = Lingwa
language-machine-short = tradotta awtomatikament
language-machine-note = Din il-lingwa ġiet tradotta awtomatikament u għadha ma ġietx iċċekkjata minn kelliem nattiv.
countries-title = Fejn għandek kontijiet jew kuntratti?
countries-intro = L-ewwel il-pajjiż fejn tgħix, imbagħad kull pajjiż fejn tixtri, għandek kont, jew fejn għext qabel.
country-add = Żid pajjiż …
country-home = dar
directory-title = Direttorju tal-kumpaniji
directory-none = Għadu ma tniżżilx. Datenanfragen.de jippubblika l-indirizzi ta' madwar 3,000 kumpanija għal talbiet dwar il-protezzjoni tad-data, liberi biex jerġgħu jintużaw (CC0), madwar 2 MB. Li tfittex fih aktar tard ma jgħid xejn lil ebda server.
directory-have-undated = { $count } kumpaniji għall-pajjiżi tiegħek ({ $total } b'kollox).
directory-download = Niżżel id-direttorju
directory-have = { $count } kumpaniji għall-pajjiżi tiegħek ({ $total } b'kollox), mill-{ $date }.
directory-local-note = Id-direttorju jibqa' f'dan il-kompjuter. Li tfittex fih ma jgħid lil ebda server liema kumpaniji qed tħares lejhom.
mailboxes-title = Il-kaxxi postali tiegħek
mailboxes-intro = Żid kull kaxxa postali li tajt lill-kumpaniji, anke l-qodma. It-tweġibiet jaslu fejn kitbu minnu.
mailboxes-reads-only = Setaright jaqra biss it-tweġibiet għat-talbiet tiegħek u ma jibdel xejn: xejn ma jitħassar, jiċċaqlaq jew jiġi mmarkat bħala maqru.
mailbox-add = Żid kaxxa postali
mailbox-email = Indirizz e-mail
mailbox-password = Password jew password tal-app
mailbox-password-note = Maħżuna fil-maħżen tal-passwords ta' dan il-kompjuter, qatt f'fajl.
mailbox-connect = Qabbad u ċċekkja
mailbox-hand-only = L-ebda konnessjoni: nibgħat l-ittri mill-programm tal-posta tiegħi stess
mailbox-checked = Imqabbad. Il-qari u l-bgħit jaħdmu; xejn ma nbidel fil-kaxxa postali.
mailbox-remove = Neħħi
mailbox-none = Għad m'hemm l-ebda kaxxa postali.
mailbox-not-email = “{ $email }” mhix indirizz e-mail.
mailbox-email-first = L-ewwel ikteb l-indirizz tal-email tal-mailbox hawn fuq, imbagħad erġa' kklikkja.
mailbox-exists = { $email } diġà hemm.
mailbox-needs-name = Daħħal ismek l-ewwel taħt “Id-dettalji tiegħek”; huwa l-mittent ta' kull ittra.
how-password = password
how-browser = illoggjar fil-browser
how-hand-only = l-ebda konnessjoni: l-ittri jingħataw lill-programm tal-posta tiegħek
details-title = Bi x'tista' tagħrafek kumpanija?
details-intro = Il-kumpaniji jfittxu fid-data tagħhom b'dawn id-dettalji. Indirizz e-mail qadim li nsejt jista' jkun is-sinsla ta' kont sħiħ ta' klijent. Maħżun hawn biss; ittra twassal biss dak li tagħżel.
kind-name = Ismijiet
kind-email = Indirizzi e-mail
kind-address = Indirizzi postali
kind-phone = Numri tat-telefon
kind-birthdate = Data tat-twelid
detail-add = Żid
detail-note = Nota (mhux obbligatorju)
detail-remove = Neħħi
ai-title = Kif għandhom jiġu mmarkati t-tweġibiet?
ai-on-desc = Ir-regoli fissi jagħrfu sentenzi ċari. Għall-bqija, mudell tal-lingwa f'dan il-kompjuter jaqra t-tweġiba u jissuġġerixxi tikketta, flimkien mas-sentenza li fuqha tistrieħ. Il-mudell (3 sa 5 GB) jibqa' f'dan il-kompjuter u jaħdem biss waqt li jaqra tweġiba; xejn ma jitlaq mill-kompjuter.
ai-off-desc = Sentenzi ċari jiġu rikonoxxuti; kull ħaġa oħra tiġi għandek biex taqraha u timmarkaha. Xejn x'tniżżel.
setup-back = Lura
setup-next = Li jmiss
setup-finish = Spiċċa s-setup
setup-later = Tista' tibdel kollox aktar tard taħt Settings.

## New request.
new-title = Talba ġdida
new-intro = Lil min trid tikteb?
search-company = Fittex kumpanija jew marka
search-none = Ma nstabet l-ebda kumpanija. Ipprova isem ieħor, jew uri wkoll kumpaniji minn pajjiżi oħra.
search-hint = Qed tfittex biss fid-direttorju f'dan il-kompjuter, għall-pajjiżi tiegħek.
want-title = Xi trid?
want-access = Għiduli x'għandkom
want-access-desc = Liema data għandkom dwari, minn fejn u għal xiex? (Art. 15 GDPR)
want-erasure = Ħassru d-data tiegħi
want-erasure-desc = Ħassru d-data tiegħi. (Art. 17 GDPR)
draft-button = Ikteb it-talba
no-email-in-record = Din il-kumpanija m'għandha la indirizz tal-email u lanqas indirizz postali fid-direttorju; Setaright ma tistax tiktbilha.
need-mailbox = Żid kaxxa postali l-ewwel (Settings), biex l-ittra jkollha mittent.
send-from = Ibgħat minn
send-from-note = L-ittra titlaq minn din il-kaxxa postali, u t-tweġiba tirritorna hemm. L-aħjar hi l-kaxxa bl-indirizz li bih tagħrafek il-kumpanija.

## One request.
history-title = Storja
history-sent = { $kind } mibgħuta
history-reply = Tweġiba: { $label }
history-due = Skadenza
history-today = Illum
how-computed = Kif ġie kkalkulat

## Companies.
companies-title = Kumpaniji
companies-count = { $count } kumpaniji fid-direttorju f'dan il-kompjuter.
update-check = Fittex verżjoni ġdida
update-current = Għandek il-verżjoni attwali. Xejn ma tniżżel.
update-new = Verżjoni ġdida tal-{ $date }: { $added } ġodda, { $changed } mibdula, { $removed } imneħħija.
update-apply = Ħu l-verżjoni l-ġdida
update-applied = Id-direttorju ġie aġġornat. Il-korrezzjonijiet tiegħek inżammu.

## Finding companies in your mailboxes (optional).
found-title = Sib il-kumpaniji fil-kaxxi postali tiegħek
found-intro = Setaright jista' jfittex liema kumpaniji fid-direttorju kitbulek. Jinqraw biss il-mittent u d-data ta' kull messaġġ fl-inbox: l-ebda suġġett, l-ebda test, l-ebda anness. Xejn ma jinbidel, u r-riżultat jibqa' f'dan il-kompjuter sakemm int tħassru.
found-scan = Aqra l-mittenti u d-dati
found-scan-again = Aqra mill-ġdid
found-scanning = Qed jinqraw il-mittenti …
found-summary = Fil-{ $date }, inqraw il-mittent u d-data ta' { $messages ->
        [one] messaġġ wieħed
        [two] żewġ messaġġi
        [few] { $messages } messaġġi
        [many] { $messages } messaġġ
       *[other] { $messages } messaġġ
    } f'{ $mailboxes ->
        [one] kaxxa postali waħda
        [two] żewġ kaxxi postali
        [few] { $mailboxes } kaxxi postali
        [many] { $mailboxes } kaxxa postali
       *[other] { $mailboxes } kaxxa postali
    }. { $companies ->
        [0] L-ebda kumpanija fid-direttorju mhi fosthom.
        [one] Fosthom hemm kumpanija waħda fid-direttorju.
        [two] Fosthom hemm żewġ kumpaniji fid-direttorju.
        [few] Fosthom hemm { $companies } kumpaniji fid-direttorju.
        [many] Fosthom hemm { $companies } kumpanija fid-direttorju.
       *[other] Fosthom hemm { $companies } kumpanija fid-direttorju.
    }
found-col-company = Kumpanija
found-col-wrote-to = Kitbet lil
found-col-last = L-aħħar posta
found-already = It-talba teżisti
found-no-email = L-ebda indirizz tal-email irreġistrat
found-more = … uri aktar
found-not-preticked = Xejn mhu mmarkat minn qabel: int tiddeċiedi liema kumpanija tirċievi talba.
found-nothing-sent-title = Hawnhekk xejn ma jintbagħat.
found-nothing-sent = Għadu ma jintbagħat xejn. Tiċċekkja kull talba qabel ma titlaq.
found-draft-button = Oħloq abbozzi
found-none-ticked = Jekk jogħġbok immarka kumpanija waħda mill-inqas.
found-not-in-result = “{ $slug }” mhix fir-riżultat.
found-drafted = { $count ->
        [0] Ma nħoloq l-ebda abbozz.
        [one] Nħoloq abbozz wieħed.
        [two] Nħolqu żewġ abbozzi.
        [few] Nħolqu { $count } abbozzi.
        [many] Nħolqu { $count } abbozz.
       *[other] Nħolqu { $count } abbozz.
    } Xejn ma ntbagħat; l-abbozzi jinsabu fil-ħarsa ġenerali.
found-skipped-no-email = La email u lanqas indirizz postali fid-direttorju, għalhekk l-ebda abbozz: { $names }
found-skipped-already = Diġà mitluba, għalhekk l-ebda abbozz: { $names }
found-clear = Ħassar ir-riżultat
found-cleared = Ir-riżultat tħassar.
found-empty = Ma nstabet l-ebda kumpanija mid-direttorju.
found-need-mailbox = Dan jeħtieġ kaxxa postali b'konnessjoni. Setaright ma jistax jaqra kaxxi postali mingħajrha.
found-need-directory = Tella' d-direttorju tal-kumpaniji l-ewwel (il-pass “Pajjiżi”, jew taħt “Kumpaniji”).

## Settings.
settings-title = Settings
settings-language = Lingwa
settings-countries = Pajjiżi
settings-ai = Immarkar tat-tweġibiet
settings-mail-check = Posta ġdida
settings-updates = Aġġornamenti
update-this-version = Din hija Setaright { $version }.
update-check-now = Iċċekkja issa
setting-update-check-on-request = Biss meta nikklikkja "Iċċekkja issa"
setting-update-check-weekly = Darba fil-ġimgħa, meta tiftaħ l-app
update-privacy = Setaright titlob lil GitHub biss in-numru tal-aħħar verżjoni. Xejn dwarek jew dwar it-talbiet tiegħek ma jintbagħat, u xejn ma jitniżżel jew jiġi installat waħdu.
update-newest = Għandek l-aħħar verżjoni ({ $version }).
update-available = Ħarġet il-verżjoni { $version } (għandek { $current }). Niżżilha minn GitHub u installaha minflok din; it-talbiet u s-settings tiegħek jibqgħu fuq dan il-kompjuter.
update-open-page = Iftaħ il-paġna tat-tniżżil
update-failed = Ma setax jintlaħaq GitHub. Iċċekkja l-konnessjoni tal-internet u erġa' pprova.
settings-saved = Issejvjat.

## How a deadline was worked out, by rule.
rule-one_month_from_receipt = Xahar mill-jum li fih waslet it-talba (Art. 12(3) GDPR).
rule-moved_to_next_working_day = L-aħħar jum waqa' f'tmiem il-ġimgħa jew f'btala, għalhekk jinqala' għall-jum tax-xogħol li jmiss.
rule-unconfirmed_replies_ignored = It-tweġibiet li ma kkonfermajtx ma jgħoddux.
rule-acknowledgement_does_not_move_the_date = Konferma ta' rċevuta ma tiċċaqlaqx id-data.
rule-closed_by_reply = Tweġiba li kkonfermajt tagħlaq it-talba.
rule-overdue = L-aħħar jum għadda mingħajr tweġiba li tagħlaq it-talba.
rule-extension_notice_within_first_month_three_months_total = Il-kumpanija talbet iktar żmien fl-ewwel xahar: tliet xhur b'kollox.
rule-extension_notice_after_first_month_not_applied = Il-kumpanija talbet iktar żmien wara li l-ewwel xahar kien intemm; dan ma jiġix applikat.
rule-extension_reasons_not_checked = Ma jiġix iċċekkjat jekk ir-raġunijiet għal iktar żmien humiex validi.
rule-id_requested_period_not_running = Il-kumpanija talbet prova tal-identità; ebda data ma tingħadd sakemm int ma tagħtihiex.
rule-id_requested_new_month_from_proof = Xahar ġdid sħiħ jibda jgħodd mill-jum li fih tajt il-prova tal-identità.
rule-id_request_effect_on_period_is_unsettled = Kif talba għall-ID taffettwa l-perjodu mhux deċiż fil-liġi; Setaright jieħu l-qari kawt.
rule-clarification_waiting_for_your_answer = Il-kumpanija qed tistenna t-tweġiba tiegħek. L-iskadenza murija tassumi li l-arloġġ ikompli jimxi; mhuwiex stabbilit jekk mistoqsija lura twaqqafx.
rule-clarification_date_shown_both_ways = Mhuwiex stabbilit fil-liġi jekk mistoqsija lura waqqfitx l-arloġġ, għalhekk jidhru ż-żewġ dati: l-ewwel waħda jekk l-arloġġ kompla jimxi, it-tieni waħda jekk waqaf sakemm twieġeb. It-talba titqies skaduta biss wara d-data aktar tard.
history-due-paused = Skadenza jekk l-arloġġ waqaf
rule-clarification_requested_effect_on_period_not_modelled = Mistoqsija lura tista' taffettwa l-perjodu; Setaright ma jgħoddhiex.

## Texts the engine reports as fixed kinds (A0c)

note-webform = Ir-reġistru jgħid li l-kumpanija taċċetta talbiet permezz tal-formola web tagħha.
note-webform-at = Ir-reġistru jgħid li l-kumpanija taċċetta talbiet permezz tal-formola web tagħha: { $url }
note-other-medium = Ir-reġistru jgħid li l-kumpanija trid talbiet bi { $medium }, mhux bl-e-mail.
medium-letter = ittra
medium-fax = faks
note-id-document = Ir-reġistru jgħid li din il-kumpanija titlob dokument tal-ID ma' kull talba.
note-wants = Ir-reġistru jelenka dak li l-kumpanija teħtieġ biex tidentifikak: { $list }.
note-optional = { $item } (mhux obbligatorju)
note-special-text = Ir-reġistru jsemmi test speċjali tat-talba tal-proġett Datenanfragen.de ({ $names }). Setaright m'għandux dak it-test; l-ittra hija dik ġenerali li tikkwota l-GDPR.
note-comment = Kumment fir-reġistru: { $comment }
note-scraped = Kwalità tar-reġistru: miġbur minn magna, mhux ikkontrollat minn persuna.
note-imported = Kwalità tar-reġistru: meħud minn sett ieħor ta' data.
note-from-list = Mil-lista: { $source }. Mhux ikkontrollat minn Setaright.

address-from-directory = direttorju tal-kumpaniji, reġistru “{ $slug }”
address-from-directory-source = direttorju tal-kumpaniji, reġistru “{ $slug }” ({ $source })
address-from-typed = miktub minnek
address-from-request = l-indirizz li lilu intbagħtet it-talba
address-from-reply = mittent tat-tweġiba nru { $number }

text-built-in = Test integrat, { $kind }, { $language }
text-own = It-test tiegħek, { $kind }, { $language }
text-edited = { $name }, mibdul minnek
letter-language-de = Ġermaniż
letter-language-en = Ingliż
letter-language-cs = Ċek
letter-language-el = Grieg
letter-language-es = Spanjol
letter-language-fr = Franċiż
letter-language-hr = Kroat
letter-language-it = Taljan
letter-language-nl = Olandiż
letter-language-pt = Portugiż
letter-language-ro = Rumen
letter-language-sv = Żvediż

mail-problem-unreachable = Ma setgħax jintlaħaq is-server. L-isem tas-server u l-port huma sewwa, u l-kompjuter huwa online?
mail-problem-tls = Ma setgħetx tinbena l-konnessjoni kriptata.
mail-problem-login = Il-fornitur irrifjuta t-tluq: password ħażina, IMAP mitfi, jew hemm bżonn ta' password tal-app.
mail-problem-sending = Il-qari jaħdem, imma s-server tal-bgħit irrifjuta d-dħul.
mail-problem-no-password = M'hemm l-ebda password għal din il-kaxxa postali fil-maħżen tal-passwords. Neħħi l-kaxxa postali u erġa' żidha.
mail-problem-no-store = L-ebda maħżen tal-passwords mhu disponibbli f'dan il-kompjuter (fuq Linux, per eżempju GNOME Keyring jew KWallet). Mingħajru Setaright ma jistax iżomm jew jaqra password jew ċavetta tad-dħul.
mail-problem-other = It-tiċċekkjar tal-kaxxa postali falla.
mail-problem-detail = Dettall tekniku: { $detail }
provider-unknown = Setaright ma jafx l-ismijiet tas-servers ta' dan il-fornitur. Daħħalhom taħt “IMAP / SMTP”.

provider-hint-gmx = L-ewwel ixgħel l-aċċess POP3/IMAP fis-settings ta' GMX. GMX jitfih mill-ġdid wara żmien twil mingħajr użu.
provider-hint-webde = L-ewwel ixgħel l-aċċess POP3/IMAP fis-settings ta' WEB.DE. WEB.DE jitfih mill-ġdid wara żmien twil mingħajr użu.
provider-hint-gmail = IMAP dejjem imqabbad. Biex tidħol b'password teħtieġ Verifika b'2 Passi u password tal-app; Google jgħid li l-passwords tal-app mhumiex rakkomandati.
provider-hint-icloud = Oħloq password speċifika għall-app għall-Apple Account tiegħek u uża hawn.
provider-hint-t-online = Il-programmi tal-posta jeħtieġu “Passwort für E-Mail-Programme” separata, issettjata fiċ-ċentru tal-klijenti ta' Telekom.
provider-hint-mailbox = L-isem tal-utent huwa l-indirizz ewlieni. B'dħul b'żewġ fatturi hemm bżonn ta' password tal-applikazzjoni.
provider-hint-posteo = L-isem tal-utent huwa l-indirizz sħiħ ta' Posteo. Oħloq password tal-app u uża għaż-żewġ servers.
provider-hint-microsoft = Microsoft ma jaċċettax aktar passwords minn programmi tal-posta (mis-16 ta' Settembru 2024). Uża “Idħol fil-browser”: tidħol fil-paġna ta' Microsoft stess. L-ewwel, f'Outlook.com, ixgħel Settings, Mail, Forwarding and IMAP, “Let devices and apps use IMAP”.
provider-hint-yahoo = Oħloq password tal-app fis-settings tas-sigurtà tal-kont Yahoo jew AOL tiegħek u uża hawn.
provider-hint-orange = Skont rapporti: ixgħel l-aċċess POP/IMAP fis-settings tas-sigurtà tal-kont (jista' jkun li jkun hemm bżonn in-netwerk Livebox tad-dar) u oħloq il-password għal programmi tal-posta ta' partijiet terzi.
provider-hint-libero = B'dħul b'żewġ passi, Libero jeħtieġ password speċifika għall-app (“Password Sicura specifica per app”). Skont rapporti, IMAP jista' jkun limitat fuq kontijiet b'xejn.
provider-hint-wp = Skont rapporti: ixgħel IMAP taħt Opcje > IMAP/POP; b'dħul b'żewġ passi uża l-password għal programmi tal-posta.
provider-hint-onet = Skont rapporti: ixgħel IMAP f'Ustawienia > Konto; b'dħul b'żewġ passi uża password tal-app.
provider-hint-interia = Skont rapporti: issettja “korzystam z programu pocztowego” fuq TAK. Skont rapporti, id-dħul b'żewġ passi jimblokka għalkollox il-programmi tal-posta.
provider-hint-seznam = B'dħul b'żewġ passi, Seznam jeħtieġ password ta' aċċess separata għal programmi tal-posta. Id-dħul fil-browser jeżisti f'Seznam imma għadu mhux f'Setaright.
provider-hint-tuta = Tuta ma jħalli l-ebda programm tal-posta jidħol fil-kaxxa postali. Agħżel “L-ebda konnessjoni”: Setaright iħejji kull ittra u int tibgħatha minn Tuta.
provider-hint-proton = Proton iħalli programmi tal-posta jidħlu biss permezz ta' Proton Bridge fuq pjanijiet imħallsa. Mingħajru, agħżel “L-ebda konnessjoni”.

## What the engine refuses, in your words (A0c).
problem-other = Dan ma ħadimx.
problem-detail-not-yours = Dan id-dettall mhuwiex wieħed minn tiegħek, jew inkella jinsab f'kull ittra xorta waħda.
problem-already-sent = Din l-ittra diġà ntbagħtet u ma tistax tinbidel.
problem-saved-for-mail-program = Din l-ittra ġiet issejvjata għall-programm tal-posta tiegħek u ma tistax tinbidel aktar. Agħmel abbozz ġdid.
problem-details-requests-only = Id-dettalji jistgħu jintgħażlu biss għal talbiet ta' aċċess u tħassir.
problem-draft-edited = Din l-ittra m'għadhiex taqbel mat-test tagħha: ġiet editjata, jew it-test jew id-dettalji tiegħek nbidlu minn dakinhar. Agħmel abbozz ġdid biex tagħżel dettalji.
problem-answer-gap = L-ittra għad fiha l-ispazju mmarkat. L-ewwel ikteb ir-risposta tiegħek hemm; imbagħad tkun tista' tintbagħat.
problem-no-details-place = It-test tal-ittra tiegħek stess m'għandu l-ebda post għal dettalji oħra. Poġġi { "{{details}}" } f'linja għalih fejn jappartjenu.
problem-letter-needs-name = L-ittra teħtieġ ismek. Żidu taħt “Id-dettalji tiegħek”.
problem-letter-needs-address = L-ittra teħtieġ l-indirizz postali tiegħek. Żidu taħt “Id-dettalji tiegħek”.
problem-letter-needs-company = L-ittra teħtieġ l-isem tal-kumpanija.
problem-empty = Jekk jogħġbok ikteb xi ħaġa l-ewwel.
problem-detail-kind = Setaright ma jafx dan it-tip ta' dettall.
problem-not-email = “{ $value }” mhix indirizz e-mail.
problem-detail-exists = “{ $value }” diġà hemm.
problem-directory-empty = Id-direttorju tal-kumpaniji huwa vojt. Tellgħu taħt “Kumpaniji”.
problem-record-no-email = Id-direttorju m'għandu la email u lanqas indirizz postali għal { $company }; Setaright ma tistax tiktbilha. Ma tħejja xejn.
problem-publisher-http = Datenanfragen.de wieġeb bl-iżball HTTP { $code }. Xejn ma nbidel.
problem-directory-shrank = Il-verżjoni l-ġdida fiha biss { $new } kumpaniji kontra { $now } bħalissa. Dan jidher miksur, għalhekk xejn ma nbidel.
problem-directory-unreadable = Id-direttorju ppubblikat ma setax jinqara. Xejn ma nbidel.
problem-not-overdue = Din it-talba għadha mhix skaduta. Tfakkira tiġi offruta ladarba tgħaddi l-iskadenza.
problem-no-connection = Il-kaxxa postali { $account } m'għandha l-ebda konnessjoni; Setaright ma jistax jibgħat minnha. Ibgħat l-ittra mill-programm tal-posta tiegħek stess.
directory-problem = Id-direttorju ma setax jitella'. Il-kompjuter huwa online?

## Local AI in the app (A6).
ai-read = { $count ->
        [one] L-IA lokali qrat tweġiba waħda li r-regoli fissi ħallew miftuħa.
        [two] L-IA lokali qrat żewġ tweġibiet li r-regoli fissi ħallew miftuħin.
        [few] L-IA lokali qrat { $count } tweġibiet li r-regoli fissi ħallew miftuħin.
        [many] L-IA lokali qrat { $count } tweġiba li r-regoli fissi ħallew miftuħin.
       *[other] L-IA lokali qrat { $count } tweġiba li r-regoli fissi ħallew miftuħin.
    } Is-suġġerimenti tagħha jgħoddu biss ladarba taċċettahom.
ai-no-model = L-IA lokali hija mixgħula, imma l-ebda mudell m'huwa mwaqqaf (Settings). Dak li r-regoli fissi ħallew miftuħ jistenniek mingħajr suġġeriment.
ai-not-started = L-IA lokali ma setgħetx tinbeda. Dak li r-regoli fissi ħallew miftuħ jistenniek mingħajr suġġeriment.
ai-model-ready = Mudell: { $file } ({ $size } GB), f'dan il-kompjuter. Jinbeda biss meta tweġiba teħtiġu, u jitwaqqaf wara.
ai-model-missing = L-ebda mudell għadu mwaqqaf. Niżżel wieħed b'click, jew daħħal il-passaġġ għal fajl tal-mudell (.gguf).
ai-no-runner = Il-programm llama.cpp (“llama-server”) ma nstabx f'dan il-kompjuter.
ai-engine-packed = Magna tal-IA: llama.cpp { $version }, mibnija fl-app.
ai-engine-other = Magna tal-IA: llama.cpp { $version }, minn { $path }.
ai-model-no-file = M'hemm l-ebda fajl f'{ $path }.
ai-model-path = Fajl tal-mudell (.gguf)
ai-model-save = Issejvja

## Record notes next to a letter (A9).
letter-record-notes = X'jgħid id-direttorju tal-kumpaniji
letter-record-notes-hint = Għall-informazzjoni tiegħek biss: Setaright ma jbiddel xejn fl-ittra minħabba fih.

## Server settings from Thunderbird's database (M6).
mailbox-checked-ispdb = Imqabbad. Il-qari u l-bgħit jaħdmu; xejn ma nbidel fil-kaxxa postali. Is-settings tas-server ġejjin mid-database ta' Thunderbird ({ $provider }); id-dħul ta' ftit ilu kkonfermahom.
mailbox-ispdb-unchecked = Is-settings tas-server ġejjin mid-database ta' Thunderbird ({ $provider }) u ma ġewx iċċekkjati minn Setaright. Tista' tidħol oħrajn taħt “IMAP / SMTP”.

## Browser sign-in in the app (M1).
signin-button = Idħol fil-browser
signin-microsoft = Idħol b'Outlook.com / Hotmail
signin-google = Idħol b'Gmail
signin-no-address = Il-fornitur ma qalx b'liema indirizz dħalt. Xejn ma ġie ssejvjat. Ikteb l-indirizz hawn fuq u erġa' idħol.
signin-other-address = Dħalt bħala { $signed }, imma ktibt { $typed } hawn fuq. Xejn ma ġie ssejvjat. Battal il-qasam jew ikteb l-indirizz li dħalt bih.
signin-waiting = Qed nistennew id-dħul fil-browser …
signin-note = Għal Outlook.com, Hotmail, Live u Gmail: tidħol fil-paġna tal-fornitur stess. Setaright qatt ma jara l-password tiegħek; il-maħżen tal-passwords iżomm biss ċavetta tad-dħul, li tista' tirtira għand il-fornitur fi kwalunkwe ħin.
signin-not-offered = Setaright m'għandu l-ebda dħul fil-browser għal { $email }. Uża password jew password tal-app.
signin-not-registered = Id-dħul b'{ $provider } jiġi ladarba Setaright ikun irreġistrat hemm bħala app. Sa dak iż-żmien agħżel “L-ebda konnessjoni” u ibgħat l-ittri mill-programm tal-posta tiegħek stess.
signin-failed = Id-dħul fil-browser ma ħadimx. Xejn ma nħażen.
signin-no-refresh = Il-fornitur ma tax ċavetta tad-dħul li tibqa'. Xejn ma nħażen.
mailbox-signed-in = Dħalt ({ $provider }). Il-qari u l-bgħit jaħdmu; xejn ma nbidel fil-kaxxa postali. Setaright qatt ma ra l-password tiegħek.
problem-signin-timeout = Id-dħul fil-browser ma tlestiex fi żmien 5 minuti. Xejn ma nħażen.
problem-signin-mismatch = It-tweġiba mill-browser ma kinitx tappartjeni lil dan id-dħul. Xejn ma nħażen.
problem-signin-refused = Il-fornitur irrifjuta d-dħul ({ $code }). Xejn ma nħażen.

## Downloading the model, only on a click (A6).
ai-download = Niżżel il-mudell: { $name } ({ $size } GB)
ai-download-licence = Gemma 4 minn Google DeepMind, Liċenzja Apache 2.0. Jitniżżel biss meta tikklikkja, direttament minn Hugging Face, u jiġi ċċekkjat qabel l-użu. Hugging Face jara biss l-indirizz ta' dan il-kompjuter.
ai-download-progress = { $done } minn { $total } GB tniżżlu
ai-download-cancel = Waqqaf
ai-download-cancelled = Imwaqqaf. Il-click li jmiss ikompli minn fejn waqaf.
ai-download-done = Il-mudell tniżżel u ġie ċċekkjat. L-IA lokali lesta.
ai-download-failed = Il-mudell ma setax jitniżżel.
ai-download-running = Mudell diġà qed jitniżżel.
ai-model-delete = Ħassar il-fajl tal-mudell ({ $size } GB)
ai-model-deleted = Il-fajl tal-mudell tħassar.

## Changing a letter yourself.
letter-edit = Ibdel it-test
letter-edit-save = Issejvja l-bidliet
letter-edit-cancel = Ikkanċella
letter-edit-note = Tibdel din l-ittra waħda biss; it-test integrat jibqa' kif inhu. Wara taqra l-ittra kollha mill-ġdid qabel ma tkun tista' tintbagħat.
letter-edit-subject = Suġġett
letter-edited = L-ittra nbidlet. Jekk jogħġbok aqraha kollha mill-ġdid.
problem-subject-empty = L-ittra teħtieġ suġġett.
problem-body-empty = L-ittra teħtieġ test taħt is-suġġett.
problem-placeholder = L-ittra għadha fiha placeholders b'{"{{"}. Ikteb id-dettalji.
problem-too-long = L-ittra twila wisq.

## Your own letter texts.
settings-letter-texts = Testi tal-ittri
own-texts-intro = Tista' tissostitwixxi kull test integrat tal-ittra bit-test tiegħek. Jintuża għall-ittri l-ġodda kollha ta' dak it-tip; l-ittri diġà abbozzati jibqgħu kif inhuma. Setaright jimla l-placeholders meta jabbozza ittra.
own-text-tag = test tiegħek
built-in-text-tag = integrat
own-text-edit = Editja
own-text-placeholders = Placeholders li din l-ittra tista' timla:
own-text-save = Issejvja bħala test tiegħi
own-text-reset-button = Uża t-test integrat mill-ġdid
own-text-saved = Test tiegħek issejvjat. Ittri ġodda ta' dan it-tip jużawh.
own-text-reset = It-test integrat qed jintuża mill-ġdid.
own-text-note-name = Nota: it-test ma jużax {"{{name}}"}, għalhekk ma jgħidx min int.
own-text-note-details = Nota: it-test ma jużax {"{{details}}"}; id-dettalji li tagħżel għal ittra (indirizz e-mail qadim, per eżempju) ma jistgħux jidħlu.
own-text-note-request-date = Nota: it-tfakkira ma tuża {"{{request_date}}"}, għalhekk ma tgħidx liema talba tfisser.
problem-unclosed = It-test fih {"{{"} mingħajr {"}}"} li jagħlaq.
problem-unknown-placeholder = { $name } mhuwiex placeholder li din l-ittra tista' timla.
check-mail-running = Il-kaxxi postali qed jinqraw bħalissa. Erġa' pprova f'mument.

## Encryption and recovery key.
recovery-title = Iċ-ċavetta tal-irkupru tiegħek
recovery-intro = Id-data tiegħek f'Setaright hija kriptata. Iċ-ċavetta tinżamm fil-maħżen tal-passwords ta' dan il-kompjuter; m'hemm xejn x'tikteb. Ikteb dawn it-24 kelma fuq il-karta u żommhom f'post sigur: biss bihom tista' d-data tiegħek terġa' tinfetaħ jekk il-maħżen tal-passwords jintilef jew tmur fuq kompjuter ieħor.
recovery-warning = Mingħajr il-maħżen tal-passwords u mingħajr dawn il-kliem, id-data tiegħek ma tistax tinqara aktar. Ħadd ma jista' jirrestawraha mbagħad, anqas aħna. L-oriġinali tal-ittri u tat-tweġibiet tiegħek jibqgħu fil-kaxxa postali tiegħek.
recovery-confirm-check = Kitbt it-24 kelma.
recovery-continue = Kompli
restore-title = Iftaħ id-data tiegħek
restore-intro = Id-data tiegħek hija kriptata, imma ċ-ċavetta tagħha mhix fil-maħżen tal-passwords ta' dan il-kompjuter, per eżempju wara li timxi fuq kompjuter ieħor. Daħħal it-24 kelma tiegħek, separati bi spazji.
restore-button = Iftaħ
restore-done = Miftuħa. Iċ-ċavetta terġa' tinsab fil-maħżen tal-passwords ta' dan il-kompjuter.
problem-recovery-invalid = Dawn mhumiex 24 kelma tal-irkupru validi. Jekk jogħġbok iċċekkja kull kelma.
problem-recovery-wrong = Dawn il-kliem ma jiftħux din id-data. Jappartjenu għal setup ieħor?

## Deleting stored replies.
reply-delete = Ħassar din it-tweġiba
reply-delete-confirm = Tħassarha? Setaright jinsa din it-tweġiba u t-tikketta tagħha. L-oriġinal jibqa' fil-kaxxa postali tiegħek.
reply-delete-yes = Iva, ħassar
reply-delete-no = Ikkanċella
reply-deleted = It-tweġiba tħassret. L-oriġinal għadu fil-kaxxa postali tiegħek.
settings-stored-replies = Tweġibiet maħżuna
replies-delete-all = Ħassar it-tweġibiet maħżuna kollha
replies-delete-all-confirm = Tħassarhom kollha? Setaright jinsa kull tweġiba u t-tikketta tagħha; it-talbiet, l-ittri u l-iskadenzi tiegħek jibqgħu. L-oriġinali jibqgħu fil-kaxxi postali tiegħek.
replies-deleted-all = { $count ->
        [0] Ma kienet maħżuna l-ebda tweġiba.
        [one] Tweġiba waħda tħassret.
        [two] Żewġ tweġibiet tħassru.
        [few] { $count } tweġibiet tħassru.
        [many] { $count } tweġiba tħassru.
       *[other] { $count } tweġiba tħassru.
    } L-oriġinali għadhom fil-kaxxi postali tiegħek.
replies-keep-note = Setaright ma jħassar xejn waħdu. It-tweġibiet jibqgħu maħżuna sakemm int tħassarhom.
search-all-countries = Uri wkoll kumpaniji minn pajjiżi oħra

## Two more fixed labels (L3, 12 Nov 2026).
label-undeliverable = Ma ġietx ikkonsenjata
label-undeliverable-desc = Server tal-posta jirrapporta li t-talba ma setgħetx tiġi kkonsenjata. Il-kumpanija jista' jkun li qatt ma rċevietha.
label-portal_requested = Tindika formola jew portal
label-portal_requested-desc = Il-kumpanija titlob li t-talba ssir permezz ta' formola web, portal jew mezz ieħor.
rule-undeliverable_period_not_running = It-talba ma ġietx ikkonsenjata: l-ebda skadenza ma tmexxi sakemm terġa' tibgħatha.
rule-portal_requested_does_not_move_the_date = L-indikazzjoni ta' formola jew portal ma tbiddilx l-iskadenza.
status-undeliverable = Ma ġietx ikkonsenjata
extra-title = Aktar listi ta' kumpaniji
extra-intro = Listi ta' kuntatti dwar il-protezzjoni tad-data għal pajjiżi oħra, minn sorsi pubbliċi. Lista tinżel biss meta tikklikkja, direttament minn fejn hija ppubblikata, u tinżamm fuq dan il-kompjuter. Setaright ma kkontrollatx id-dħul tagħha; meta d-direttorju ewlieni jkollu l-kumpanija, jintuża d-dħul tiegħu.
extra-cnil-name = Franza: organizzazzjonijiet b'uffiċjal tal-protezzjoni tad-data (CNIL)
extra-cnil-about = Madwar 34 MB. Jinżammu biss indirizzi ta' funzjoni, bħal dpo@; indirizzi li jistgħu jsemmu persuna u numri tat-telefon jitħallew barra.
extra-mddr-name = L-Olanda: My Data Done Right
extra-mddr-about = Madwar 2 MB, miġjuba f'biċċiet żgħar. Parzjalment skaduta.
extra-load = Niżżel
extra-reload = Niżżel mill-ġdid
extra-remove = Neħħi
extra-loading = Qed jinżel … dan jista' jieħu minuta.
extra-have = Organizzazzjonijiet: { $count }. Sors: { $source }
extra-loaded = Lest. Organizzazzjonijiet meħuda: { $count }.
extra-removed = Il-lista tneħħiet minn dan il-kompjuter.
notices-title = Avviżi dwar sors miftuħ
notices-intro = Setaright huwa mibni b'softwer ta' sors miftuħ u juża data miftuħa. Hawn huma l-ismijiet u l-liċenzji tagħhom.
notices-show = Uri
rule-three_months_dsg_ekd = Tliet xhur mill-jum li fih wasal it-talba (§ 16(3) DSG-EKD, il-liġi tal-knisja dwar il-protezzjoni tad-data).
rule-extension_not_applied_dsg_ekd = Żmien addizzjonali taħt il-liġi tal-knisja mhux ikkalkulat: id-data tibqa' kif inhi.
extra-maybe-newer = data.gouv.fr jaġġorna din il-lista kull xahar; jista' jkun hemm verżjoni aktar ġdida. Niżżilha mill-ġdid biex tieħu dik.
about-title = Dwar Setaright
about-free = Setaright huwa b'xejn u b'kodiċi miftuħ. Jekk jgħinek, tista' tappoġġja x-xogħol fuqu.
about-support = Appoġġja l-proġett

## Redesigned screens.
nav-home = Dar
ask-company = + Saqsi kumpanija
ask-by-name = Fittex kumpanija bl-isem
ask-title = Saqsi kumpanija
ask-intro = Fittex bl-isem, jew
back-home = ← Dar
choose-address = Agħżel indirizz
connect-title = Liema kumpaniji għandhom id-data tiegħek?
connect-intro = Qabbad il-kaxxa tal-posta li tuża għax-xiri u l-kontijiet. Setaright juri l-kumpaniji li jiktbulek. Int tagħżel min jirċievi talba.
connect-privacy = Jinqraw biss il-mittent u d-data ta' kull messaġġ, qatt it-test. Kollox jibqa' fuq dan il-kompjuter. B'Outlook.com u Gmail tidħol fuq il-paġna tagħhom; Setaright qatt ma jara l-password tiegħek.
connect-skip = Aqbeż: nagħżel kumpaniji bl-isem
country-home-question = Fejn tgħix?
country-others = Pajjiżi oħra fejn tixtri jew għandek kontijiet
find-in-mailbox = agħżel mill-kumpaniji fil-kaxxa tal-posta tiegħek
found-heading = Kumpaniji li jiktbulek: { $count }
found-scanning-note = Mittenti u dati biss. Jieħu madwar minuta.
found-show-all = Uri aktar: { $count }
found-tick = Immarka lil min trid issaqsi. Għadu ma jintbagħat xejn.
found-wrote = l-aħħar darba { $date } · messaġġi: { $count }
goes-to = Imur għand { $address }
helper-title = Għajnuna għat-tweġibiet
helper-use = Uża l-għajnuna għat-tweġibiet
helper-settings-intro = L-għajnuna taqra t-tweġibiet tal-kumpaniji fuq dan il-kompjuter u tissuġġerixxi xi jfissru. Int dejjem tikkonferma. L-ebda email ma titlaq minn dan il-kompjuter.
helper-offer-title = Waslet l-ewwel tweġiba tiegħek
helper-offer-text = Għajnuna tista' taqra t-tweġibiet tal-kumpaniji u tgħidlek xi jfissru. Taħdem fuq dan il-kompjuter, allura l-ebda email ma titilqu. Download wieħed ta' madwar 3 GB.
helper-by-hand = Nissortja jien
helper-download = Niżżel l-għajnuna
helper-downloading = Qed titniżżel l-għajnuna …
home-empty-title = Għad m'hemmx talbiet
home-empty-intro = Sib il-kumpaniji li jiktbulek, jew saqsi waħda bl-isem.
home-tab-all = Kollha
home-tab-needs = Jistennewk
home-tab-wait = Qed jistennew
home-tab-done = Lesti
later = Aktar tard
letter-included = X'inhu inkluż
looks-like = Dan jidher li hu
something-else = Le, hija xi ħaġa oħra
what-does-it-say = X'tgħid din it-tweġiba?
mailbox-other = Kaxxa oħra (Go, Melita …)
no-email-has-post = M'hemm l-ebda indirizz tal-email irreġistrat. Ikteb wieħed, jew ibgħat ittra bil-posta.
no-reply-warning = Dan jidher indirizz no-reply. Forsi ħadd ma jaqra dak li tibgħat hemm.
prepare-requests = Ipprepara talbiet: { $count }
privacy-policy-tip = Ħjiel: il-politika tal-privatezza tal-kumpanija normalment issemmi l-indirizz it-tajjeb.
request-kept = Miżmuma bħala abbozz. Issibha fid-Dar.
request-n-of = Talba { $n } minn { $total }
request-skip = Aqbeż
search-label = Isem il-kumpanija
sender-choice = { $address } · messaġġi: { $count }
senders-found = Instabu fil-kaxxa tal-posta tiegħek. Agħżel wieħed:
settings-more = Aktar
setup-step-of = Pass { $step } minn { $steps }
typed-example = eż. privacy@kumpanija.example
typed-label = Ibgħat it-talba lil dan l-indirizz tal-email
welcome-title = Ħu lura d-data tiegħek
welcome-intro = Setaright jistaqsi lill-kumpaniji x'jafu dwarek, jew jitlobhom iħassruha, u jsegwi t-tweġibiet. Jaħdem biss fuq dan il-kompjuter.
who-title = Min qed jistaqsi?
who-intro = Il-kumpaniji jeħtieġu ismek u l-indirizz tiegħek biex isibuk. Tiktbu darba; jibqgħu fuq dan il-kompjuter.
who-name = Isem sħiħ
who-street = Triq u numru
who-postcode = Kodiċi postali
who-town = Lokalità
who-needed = Imla l-isem, it-triq u l-lokalità.
who-continue = Uri t-talbiet
who-optional = Mhux obbligatorju: għin lill-kumpaniji jsibuk
who-optional-note = Dawn jidħlu f'kull talba ġdida, biex kumpanija tkun tista' ssib ukoll rekords eqdem. Tista' tneħħi l-marka minn kull talba.
who-former = Indirizz preċedenti
who-former-example = eż. 5, Triq il-Qadima, Valletta VLT 1000
who-former-note = indirizz preċedenti
who-other = Indirizz tal-email ieħor li użajt
who-other-example = eż. maria1987@hotmail.com
write-by-post = Aħjar ittra bil-posta
write-to-address = Ikteb talba lil dan l-indirizz
who-now = Ismek u l-indirizz attwali tiegħek
who-save = Issejvja u ċċekkja t-talbiet
who-missing = Jekk jogħġbok imla dan.
who-email-bad = Dan mhuwiex indirizz tal-email.
who-remove = Neħħi
who-other-addresses = Indirizzi preċedenti
who-add-address = Żid indirizz preċedenti
who-other-emails = Indirizzi tal-email oħra li użajt
who-add-email = Żid indirizz tal-email
home-find-button = Sib il-kumpaniji fil-mailbox tiegħi
draft-delete = Ħassar din it-talba
draft-delete-confirm = Erġa' kklikkja biex tħassar
draft-delete-note = Qatt ma ntbagħtet, allura l-kumpanija ma ssir taf xejn.
draft-deleted = It-talba tħassret.
draft-delete-sent = Talba li ntbagħtet tibqa' rreġistrata u ma tistax titħassar.
address-from-directory-short = Mid-direttorju { $source }
request-next-running = Il-kumpanija għandha sa { $date } biex twieġeb. Meta tasal it-tweġiba, Setaright juriha hawn.
request-next-reply = Waslet tweġiba. Aqraha u kkonferma x’tgħid.
request-next-overdue = L-iskadenza għaddiet mingħajr tweġiba sħiħa. Il-pass li jmiss is-soltu huwa tfakkira.
request-next-waiting = Il-kumpanija għandha bżonn xi ħaġa mingħandek qabel twieġeb. Aqra l-aħħar tweġiba tagħha.
request-next-question = Il-kumpanija staqsietek mistoqsija. Ħejji t-tweġiba tiegħek, ikteb fil-vojt immarkat, iċċekkja u ibgħatha. Sakemm ma twieġibx, Setaright ma jistax jgħid jekk l-arloġġ tal-kumpanija huwiex għaddej.
request-next-closed = Din it-talba magħluqa. M’hemm xejn aktar x’tagħmel.
reply-to-request = Ara t-talba
provider-guide-title = Qabel ma tqabbad { $provider }
provider-guide-empty = Ikteb l-indirizz tal-email tiegħek hawn fuq, u Setaright juri x’għandek tixgħel l-ewwel għand il-fornitur tiegħek.
provider-steps-gmx =
    Idħol f’gmx.net minn kompjuter. Ikklikkja ċ-ċirku bl-inizjali tiegħek, imbagħad “E-Mail-Einstellungen”.
    Taħt “E-Mail empfangen”, iftaħ “POP3/IMAP” u ixgħel “POP3- und IMAP-Zugriff erlauben”.
    B’login f’żewġ passi: taħt “Account verwalten”, “Login & Sicherheit”, “App-Passwörter” oħloq password tal-app u iktbu hawn taħt minflok il-password ta’ GMX.
    GMX jitfi dan l-aċċess wara żmien twil mingħajr użu. Jekk Setaright aktar tard ma jkunx jista’ jaqbad, erġa’ ixgħlu.
provider-steps-webde =
    Idħol f’web.de minn kompjuter. Ikklikkja ċ-ċirku bl-inizjali tiegħek, imbagħad “E-Mail-Einstellungen”.
    Taħt “E-Mail empfangen”, iftaħ “POP3/IMAP” u ixgħel “POP3- und IMAP-Zugriff erlauben”.
    B’login f’żewġ passi: taħt “Account verwalten”, “Login & Sicherheit”, “App-Passwörter” oħloq password tal-app u iktbu hawn taħt minflok il-password ta’ WEB.DE.
    WEB.DE jitfi dan l-aċċess wara żmien twil mingħajr użu. Jekk Setaright aktar tard ma jkunx jista’ jaqbad, erġa’ ixgħlu.
provider-steps-gmail =
    L-eħfef: uża l-buttuna ta’ Gmail hawn fuq. Hekk ma għandekx bżonn password hawn.
    Għal password minflok: ixgħel il-verifika f’żewġ passi fil-Kont Google tiegħek.
    Oħloq password tal-app f’myaccount.google.com/apppasswords u iktibha hawn taħt.
provider-steps-icloud =
    Idħol f’account.apple.com. L-awtentikazzjoni b’żewġ fatturi trid tkun mixgħula.
    Taħt “Sign-In and Security”, agħżel “App-Specific Passwords” u oħloq waħda.
    Ikteb dik il-password hawn taħt, mhux il-password tal-Kont Apple tiegħek.
provider-steps-mailbox =
    F’mailbox.org, ikklikkja r-rota, imbagħad “Alle Einstellungen”, “Sicherheit”, “E-Mail-App-Passwörter”.
    Oħloq password għal IMAP u SMTP u iktibha hawn taħt. B’login f’żewġ passi hija meħtieġa; inkella taħdem ukoll il-password normali tiegħek.
provider-steps-t-online =
    Idħol fil-Kundencenter ta' Telekom. Iftaħ “Profil verwalten”, “Login-Daten”, “Weitere Passwörter”.
    Hemm issettja l-“Passwort für E-Mail-Programme”. M'għandhiex tkun l-istess bħall-password tal-login ta' Telekom. Ikteb hawn taħt.
    Minn barra l-pajjiż, Telekom iħallik tibgħat u tirċievi posta biss fl-app Mail tagħha jew fl-E-Mail Center, għalhekk Setaright jista' ma jikkonnettjax waqt li tivvjaġġa.
provider-steps-posteo =
    Fil-webmail ta' Posteo, iftaħ l-issettjar, imbagħad “My account”, “Password and security”.
    Taħt “App passwords”, oħloq waħda u kkonferma bil-password ta' Posteo tiegħek. Ikkopjaha minnufih: Posteo turiha darba biss.
    Ikteb hawn taħt. Jekk “protezzjoni addizzjonali tal-kont tal-email” (“additional email account protection”) hija mixgħula, int teħtiġha; inkella tajba wkoll il-password normali ta' Posteo.
provider-steps-yahoo =
    Iftaħ il-paġna tas-sigurtà tal-kont Yahoo tiegħek: login.yahoo.com/account/security.
    Taħt “External connections”, agħżel “Create app password”, agħtiha isem u oħloqha.
    Ikteb dik il-password hawn taħt.

suggest-button = Issuġġerixxi tweġibiet
suggest-intro = L-għajnuna għat-tweġibiet fuq dan il-kompjuter tista' tissuġġerixxi tweġibiet għall-mistoqsija tal-kumpanija. Int tagħżel waħda u xorta tista' tbiddilha. Xejn ma jintbagħat.
suggest-working = L-għajnuna qed taqra l-mistoqsija. Dan jista' jieħu minuta.
suggest-pick = Uża din it-tweġiba
suggest-not-possible = It-tweġibiet jistgħu jiġu ssuġġeriti biss għal tweġiba mhux mibgħuta għal mistoqsija ta' kumpanija.
suggest-no-helper = L-għajnuna għat-tweġibiet mhix imqabbda. Qabbadha fl-issettjar biex tieħu tweġibiet issuġġeriti, jew ikteb it-tweġiba int.
suggest-failed = Din id-darba l-għajnuna ma setgħetx tissuġġerixxi tweġiba. Ikteb int.
