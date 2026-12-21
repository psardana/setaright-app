# Machine-translated from en.ftl on 12 November 2026; not yet reviewed by a native speaker.
# Setaright, Irish. Message IDs are shared by all languages.

app-name = Setaright

## The nine fixed labels for a company's reply, with one line each.
label-auto_reply = Freagra uathoibríoch
label-auto_reply-desc = Fógra as oifig nó admháil uathoibríoch.
label-acknowledged = Admháil deimhnithe
label-acknowledged-desc = Fuair an chuideachta an iarraidh, agus sin uile.
label-id_requested = Aitheantas iarrtha
label-id_requested-desc = Ba mhaith leis an gcuideachta cruthúnas ar cé thú.
label-clarification_requested = Ceist ar ais
label-clarification_requested-desc = Teastaíonn mionsonra uait ón gcuideachta.
label-extension_claimed = Tuilleadh ama éilithe
label-extension_claimed-desc = Cuireann an chuideachta síneadh leis an sprioc-am.
label-answered = Freagartha
label-answered-desc = Thug an chuideachta an fhaisnéis.
label-refused = Diúltaithe
label-refused-desc = Diúltaíonn an chuideachta don iarraidh.
label-deleted = Scriosta
label-deleted-desc = Deimhníonn an chuideachta go bhfuil an scriosadh déanta.
label-unclear = Neamhchinnte
label-unclear-desc = Ní oireann sé d'aon cheann de na cinn thuas.

## Kinds of letter.
kind-access = Iarraidh rochtana
kind-erasure = Iarraidh ar scriosadh
kind-reminder = Meabhrúchán
kind-id_reply = Freagra ar an iarraidh ar aitheantas
kind-clarification_reply = Freagra ar cheist an chomhlachta

## Where a request stands.
due-on = Dlite { $date }
overdue-days = { $days ->
    [one] { $days } lá thar téarma
    [two] { $days } lá thar téarma
    [few] { $days } lá thar téarma
    [many] { $days } lá thar téarma
   *[other] { $days } lá thar téarma
}
days-left = { $days ->
    [one] { $days } lá fágtha
    [two] { $days } lá fágtha
    [few] { $days } lá fágtha
    [many] { $days } lá fágtha
   *[other] { $days } lá fágtha
}
waiting-for-proof = Ag fanacht le do chruthúnas aitheantais
closed = Dúnta
overdue-note = Ní chiallaíonn "Thar téarma" ach an méid a deir an féilire, ní gur bhris cuideachta an dlí.

## Who decided a label.
decided-rules = Rialacha
decided-model = AI áitiúil
decided-person = Tusa
decided-nobody = Aon duine
confirmed-by-you = deimhnithe agat
not-confirmed = gan deimhniú

## Settings.
setting-local-ai-on = Rialacha seasta agus AI áitiúil
setting-local-ai-off = Rialacha seasta amháin, gan AI
setting-mail-check-on-request = Nuair a chliceálaim "Seiceáil an post" amháin
setting-mail-check-every-6-hours = Nuair a osclaítear é agus gach 6 uair an chloig

## Sending.
send-button = Seol chuig { $company }
read-all-checkbox = Léigh mé an t-iarratas ar fad.
nothing-sent = Níor seoladh aon rud.

## Dates. Months and weekdays by number (1 = January, 1 = Monday).
month-1 = Eanáir
month-2 = Feabhra
month-3 = Márta
month-4 = Aibreán
month-5 = Bealtaine
month-6 = Meitheamh
month-7 = Iúil
month-8 = Lúnasa
month-9 = Meán Fómhair
month-10 = Deireadh Fómhair
month-11 = Samhain
month-12 = Nollaig
month-name-1 = Eanáir
month-name-2 = Feabhra
month-name-3 = Márta
month-name-4 = Aibreán
month-name-5 = Bealtaine
month-name-6 = Meitheamh
month-name-7 = Iúil
month-name-8 = Lúnasa
month-name-9 = Meán Fómhair
month-name-10 = Deireadh Fómhair
month-name-11 = Samhain
month-name-12 = Nollaig
month-short-1 = Ean
month-short-2 = Fea
month-short-3 = Már
month-short-4 = Aib
month-short-5 = Beal
month-short-6 = Meith
month-short-7 = Iúil
month-short-8 = Lún
month-short-9 = MFómh
month-short-10 = DFómh
month-short-11 = Samh
month-short-12 = Noll
weekday-1 = Dé Luain
weekday-2 = Dé Máirt
weekday-3 = Dé Céadaoin
weekday-4 = Déardaoin
weekday-5 = Dé hAoine
weekday-6 = Dé Sathairn
weekday-7 = Dé Domhnaigh
date-short = { $day } { $month }
date-medium = { $day } { $month } { $year }
date-long = { $weekday }, { $day } { $month } { $year }

## Navigation and the top bar.
nav-overview = Forbhreathnú
nav-new = Iarraidh nua
nav-companies = Cuideachtaí
nav-details = Do shonraí
nav-settings = Socruithe
check-mail = Seiceáil an post
checked-at = Seiceáladh an post go deireanach ar { $time }
checked-never = Níor seiceáladh an post go fóill
check-mail-done = { $count ->
    [0] Níl aon fhreagra nua ann.
    [one] 1 fhreagra nua.
    [two] { $count } fhreagra nua.
    [few] { $count } fhreagra nua.
    [many] { $count } bhfreagra nua.
   *[other] { $count } freagra nua.
}

## Overview.
overview-title = { $count ->
    [0] Níl aon rud ag teastáil uait inniu
    [one] Tá rud amháin ag teastáil uait inniu
    [two] Tá { $count } rud ag teastáil uait inniu
    [few] Tá { $count } rud ag teastáil uait inniu
    [many] Tá { $count } rud ag teastáil uait inniu
   *[other] Tá { $count } rud ag teastáil uait inniu
}
todo-reply = D'fhreagair { $company }.
todo-reply-suggest = D'fhreagair { $company }. Molann an AI áitiúil "{ $label }".
todo-reply-when = Freagra an { $date }
todo-reply-action = Léigh an freagra
todo-overdue = Chuaigh sprioc-am { $company } thart ar { $date }.
todo-overdue-when = An freagra deireanach: { $label }, { $date }
todo-overdue-when-none = Gan aon fhreagra go fóill
todo-overdue-action = Dréachtaigh meabhrúchán
todo-answer-action = Dréachtaigh do fhreagra
todo-draft = Níor seoladh do litir chuig { $company }.
todo-draft-when = Dréacht an { $date }
todo-draft-action = Seiceáil agus seol
home-action-view = Féach
your-requests = Do chuid iarrataí
count-open-done = Oscailte { $open }   Críochnaithe { $done }
column-company = Cuideachta
column-status = Stádas
today-marker = inniu
sub-sent = { $kind }, seolta { $date }
sub-draft = { $kind }, dréacht an { $date }
lane-not-sent = gan seoladh go fóill
deadline-on = Sprioc-am { $date }
status-reply-waits = Tá freagra ag fanacht leat
status-not-sent = Gan seoladh
status-answered-on = ar { $date }, { $who }
legend-running = Sprioc-am ag rith
waiting-for-answer = Ag fanacht le do fhreagra
legend-overdue = Sprioc-am caite
legend-reply-confirmed = Freagra, deimhnithe agat
legend-reply-waiting = Freagra, ag fanacht leat
no-requests = Níl aon iarraidh ann go fóill. Dréachtaigh ceann faoi "Iarraidh nua".

## Reply review.
reply-title = Freagra ó { $company }
reply-meta-from = Ó
reply-meta-on = Ar
reply-meta-subject = Ábhar
label-heading = Lipéad
ai-suggests = Molann an AI áitiúil
suggestion-basis = Bunaithe ar an abairt atá marcáilte. Ní chuirtear san áireamh é go dtí go n-aontaíonn tú.
accept-suggestion = Tá, { $label }
classify-otherwise = Roghnaigh lipéad eile
confirm-label = Deimhnigh: { $label }
set-label = Socraigh an lipéad seo
marked-note = Is ar an abairt atá marcáilte atá an lipéad bunaithe.
quote-outside = Níl an sliocht sa téacs thuas; is ón ábhar nó ó cheannteideal é: { $quote }
quote-removed-note = Tá do litir féin a luaitear faoin bhfreagra i bhfolach.
hidden-text-note = Folaíonn an ríomhphost seo téacs nach dtaispeánfadh clár ríomhphoist. Níor léadh é. Deir sé:
no-suggestion-note = Níor aimsigh na rialacha seasta abairt shoiléir. Léigh an freagra agus roghnaigh, le do thoil.
labels-fixed-note = Ní bhogann ach lipéid dheimhnithe sprioc-am ná ní dhúnann siad iarraidh. Is liosta seasta iad na lipéid; ní thugann Setaright aon chomhairle faoin gcéad chéim eile.
label-saved = Lipéad sábháilte.
back-to-overview = Forbhreathnú

## Letter.
letter-not-sent = Gan seoladh go fóill
letter-sent-on = Seolta ar { $date }
field-to = Chuig
field-from = Ó
field-subject = Ábhar
field-address-from = Seoladh ó
field-text = Téacs na litreach
letter-whole = Is é an téacs thuas an teachtaireacht iomlán. Níor cuireadh isteach i dtéacs na litreach ach d'ainm, do sheoladh, an chuideachta, dátaí agus na sonraí a thicáil tú; ní scríobhann ná ní athraíonn Setaright abairtí.
letter-details-title = Cuirtear na sonraí seo sa litir
letter-details-always = Bíonn d'ainm agus do sheoladh reatha ann i gcónaí.
letter-details-minimal = An méid is gá don chuideachta chun thú a aimsiú amháin. Ní fhoghlaimíonn sí an rud nach dticéadaíonn tú.
letter-details-none = Níor sábháladh aon sonraí eile. Faoi “Do shonraí” is féidir seanseoltaí ríomhphoist agus seanseoltaí poist a chur leis.
letter-details-sender = an seoladh óna seoltar an litir seo
letter-details-updated = Tá an litir athraithe. Léigh ar fad arís í, le do thoil.
goes-via = Seoltar í ó do bhosca poist { $account } ({ $host }).
goes-by-post = Níl seoladh ríomhphoist ag an gcomhlacht seo san eolaire, mar sin téann an litir sa phost. Sábhálann Setaright í mar PDF: priontáil í, sínigh í agus cuir sa phost í.
pdf-button = Sábháil mar PDF le priontáil
pdf-saved = Sábháilte mar { $file }. Priontáil í, sínigh í agus cuir sa phost í, ansin taifead an lá a chuir tú sa phost í.
posted-title = Curtha sa phost?
posted-intro = Áirítear an tréimhse míosa ón lá a chuireann tú an litir sa phost.
posted-label = Curtha sa phost ar
posted-button = Taifead mar curtha sa phost
posted-done = Taifeadta: curtha sa phost ar { $date }. Áirítear an tréimhse ón lá sin.
posted-date-bad = Tabhair an lá a chuir tú an litir sa phost: ní sa todhchaí agus ní roimh dháta na litreach.
by-post-short = sa phost (litir le priontáil)
by-post-note = Níl seoladh ríomhphoist san eolaire: téann an litir sa phost. Déanann Setaright PDF le priontáil.
keep-draft = Coinnigh mar dhréacht
must-tick = Ticeáil an bosca ar dtús: ní sheoltar aon rud mura bhfuil an litir ar fad léite agat.
letter-changed = Níor seoladh: d'athraigh an litir tar éis an scáileán seo a oscailt. Léigh arís í.
letter-sent = Seolta. Taifeadtar an teachtaireacht leis an iarraidh.

## Countries (ISO codes as the company directory uses them).
country-at = An Ostair
country-be = An Bheilg
country-bg = An Bhulgáir
country-cy = An Chipir
country-cz = An tSeicia
country-de = An Ghearmáin
country-dk = An Danmhairg
country-ee = An Eastóin
country-es = An Spáinn
country-fi = An Fhionlainn
country-fr = An Fhrainc
country-gr = An Ghréig
country-hr = An Chróit
country-hu = An Ungáir
country-ie = Éire
country-it = An Iodáil
country-lt = An Liotuáin
country-lu = Lucsamburg
country-lv = An Laitvia
country-mt = Málta
country-nl = An Ísiltír
country-pl = An Pholainn
country-pt = An Phortaingéil
country-ro = An Rómáin
country-se = An tSualainn
country-si = An tSlóivéin
country-sk = An tSlóvaic
country-is = An Íoslainn
country-li = Lichtinstéin
country-no = An Iorua
country-ch = An Eilvéis
country-gb = An Ríocht Aontaithe

## Set-up.
setup-welcome = Fáilte go Setaright
setup-intro = Leis, fiafraíonn tú de chuideachtaí cad iad na sonraí atá acu fút, agus iarrann tú orthu iad a scriosadh. Fanann gach rud ar an ríomhaire seo.
setup-step-countries = Tíortha
setup-step-mailboxes = Boscaí poist
setup-step-details = Do shonraí
setup-step-ai = AI áitiúil
setup-step-found = Aimsigh cuideachtaí (roghnach)
language-menu = Teanga
language-machine-short = aistrithe go meaisíneach
language-machine-note = Aistríodh an teanga seo go meaisíneach agus níor sheiceáil cainteoir dúchais í go fóill.
countries-title = Cá bhfuil cuntais nó conarthaí agat?
countries-intro = An tír ina bhfuil cónaí ort ar dtús, ansin gach tír ina ndéanann tú siopadóireacht, ina bhfuil cuntas agat nó ina raibh cónaí ort.
country-add = Cuir tír leis …
country-home = baile
directory-title = Eolaire cuideachtaí
directory-none = Níor íoslódáladh go fóill. Foilsíonn Datenanfragen.de seoltaí thart ar 3,000 cuideachta le haghaidh iarrataí cosanta sonraí, saor le hathúsáid (CC0), thart ar 2 MB. Ní insíonn cuardach ina dhiaidh sin d'aon fhreastalaí rud ar bith.
directory-have-undated = { $count } cuideachta do do thíortha ({ $total } san iomlán).
directory-download = Íoslódáil an t-eolaire
directory-have = { $count } cuideachta do do thíortha ({ $total } san iomlán), amhail { $date }.
directory-local-note = Fanann an t-eolaire ar an ríomhaire seo. Ní insíonn cuardach ann d'aon fhreastalaí cé acu cuideachtaí a bhreathnaíonn tú orthu.
mailboxes-title = Do bhoscaí poist
mailboxes-intro = Cuir gach bosca poist a thug tú do chuideachtaí leis, na seanchinn san áireamh. Tagann na freagraí chuig an áit ar scríobh tú uaidh.
mailboxes-reads-only = Ní léann Setaright ach freagraí ar d'iarrataí agus ní athraíonn sé aon rud: ní scriostar, ní aistrítear ná ní mharcáiltear aon rud mar léite.
mailbox-add = Cuir bosca poist leis
mailbox-email = Seoladh ríomhphoist
mailbox-password = Focal faire nó focal faire aipe
mailbox-password-note = Stóráilte i stór focal faire an ríomhaire seo, ní i gcomhad choíche.
mailbox-connect = Ceangail agus seiceáil
mailbox-hand-only = Gan ceangal: seolaim litreacha ó mo chlár ríomhphoist féin
mailbox-checked = Ceangailte. Oibríonn léamh agus seoladh; níor athraíodh aon rud sa bhosca poist.
mailbox-remove = Bain
mailbox-none = Níl aon bhosca poist ann go fóill.
mailbox-not-email = Ní seoladh ríomhphoist é “{ $email }”.
mailbox-email-first = Clóscríobh seoladh ríomhphoist an bhosca poist thuas ar dtús, ansin cliceáil arís.
mailbox-exists = Tá { $email } ann cheana.
mailbox-needs-name = Cuir isteach d'ainm ar dtús faoi “Do shonraí”; is é seoltóir gach litreach é.
how-password = focal faire
how-browser = logáil isteach sa bhrabhsálaí
how-hand-only = gan ceangal: tugtar litreacha do do chlár ríomhphoist
details-title = Cén chaoi a bhféadfadh cuideachtaí thú a aithint?
details-intro = Cuardaíonn cuideachtaí a gcuid sonraí leis na sonraí seo. Is féidir le seanseoladh ríomhphoist a rinne tú dearmad air a bheith ina eochair ar chuntas custaiméara iomlán. Stóráilte anseo amháin; ní iompraíonn litir ach an méid a roghnaíonn tú.
kind-name = Ainmneacha
kind-email = Seoltaí ríomhphoist
kind-address = Seoltaí poist
kind-phone = Uimhreacha gutháin
kind-birthdate = Dáta breithe
detail-add = Cuir leis
detail-note = Nóta (roghnach)
detail-remove = Bain
ai-title = Conas ba cheart lipéid a chur ar fhreagraí?
ai-on-desc = Aithníonn na rialacha seasta abairtí soiléire. Don chuid eile, léann samhail teanga ar an ríomhaire seo an freagra agus molann sé lipéad, leis an abairt a bhfuil sé bunaithe uirthi. Fanann an tsamhail (3 go 5 GB) ar an ríomhaire seo agus ritheann sí nuair a léann sí freagra amháin; ní fhágann aon rud an ríomhaire.
ai-off-desc = Aithnítear abairtí soiléire; tagann gach rud eile chugat le léamh agus le lipéadú. Ní gá aon rud a íoslódáil.
setup-back = Ar ais
setup-next = Ar aghaidh
setup-finish = Críochnaigh an socrú
setup-later = Is féidir leat gach rud a athrú ar ball faoi Socruithe.

## New request.
new-title = Iarraidh nua
new-intro = Cé chuige ar mhaith leat scríobh?
search-company = Cuardaigh cuideachta nó branda
search-none = Níor aimsíodh comhlacht. Bain triail as ainm eile, nó taispeáin comhlachtaí ó thíortha eile freisin.
search-hint = Ag cuardach san eolaire ar an ríomhaire seo amháin, do do thíortha.
want-title = Cad ba mhaith leat?
want-access = Inis dom cad atá agaibh
want-access-desc = Cad iad na sonraí atá agaibh fúm, cárb as a dtáinig siad agus cad chuige? (Airt. 15 RGCS)
want-erasure = Scriosaigí mo shonraí
want-erasure-desc = Scriosaigí mo shonraí. (Airt. 17 RGCS)
draft-button = Scríobh an t-iarratas
no-email-in-record = Níl seoladh ríomhphoist ná seoladh poist ag an gcomhlacht seo san eolaire; ní féidir le Setaright scríobh chuige.
need-mailbox = Cuir bosca poist leis ar dtús (Socruithe), ionas go mbeidh seoltóir ag an litir.
send-from = Seol ó
send-from-note = Seoltar an litir ón mbosca poist seo, agus tagann an freagra ar ais ann. Is fearr an bosca poist leis an seoladh a aithníonn an chuideachta thú leis.

## One request.
history-title = Stair
history-sent = { $kind } seolta
history-reply = Freagra: { $label }
history-due = Sprioc-am
history-today = Inniu
how-computed = Conas a oibríodh amach é

## Companies.
companies-title = Cuideachtaí
companies-count = { $count } cuideachta san eolaire ar an ríomhaire seo.
update-check = Lorg leagan nua
update-current = Tá an leagan reatha agat. Níor íoslódáladh aon rud.
update-new = Leagan nua an { $date }: { $added } nua, { $changed } athraithe, { $removed } bainte.
update-apply = Glac leis an leagan nua
update-applied = Eolaire nuashonraithe. Coinníodh do cheartúcháin féin.

## Finding companies in your mailboxes (optional).
found-title = Aimsigh cuideachtaí i do bhoscaí poist
found-intro = Is féidir le Setaright cuardach a dhéanamh ar cé acu cuideachtaí san eolaire a scríobh chugat. Ní léitear ach seoltóir agus dáta gach teachtaireachta sa bhosca isteach: gan ábhar, gan téacs, gan ceangaltáin. Ní athraítear aon rud, agus fanann an toradh ar an ríomhaire seo go dtí go scriosann tú é.
found-scan = Léigh seoltóirí agus dátaí
found-scan-again = Léigh arís
found-scanning = Ag léamh seoltóirí …
found-summary = Ar { $date }, léadh seoltóir agus dáta { $messages ->
        [one] teachtaireachta amháin
        [two] { $messages } theachtaireacht
        [few] { $messages } theachtaireacht
        [many] { $messages } dteachtaireacht
       *[other] { $messages } teachtaireacht
    } i { $mailboxes ->
        [one] mbosca poist amháin
        [two] { $mailboxes } bhosca poist
        [few] { $mailboxes } bhosca poist
        [many] { $mailboxes } mbosca poist
       *[other] { $mailboxes } bosca poist
    }. { $companies ->
        [0] Níl aon chuideachta san eolaire ina measc.
        [one] Tá cuideachta amháin san eolaire ina measc.
        [two] Tá { $companies } chuideachta san eolaire ina measc.
        [few] Tá { $companies } cuideachta san eolaire ina measc.
        [many] Tá { $companies } gcuideachta san eolaire ina measc.
       *[other] Tá { $companies } cuideachta san eolaire ina measc.
    }
found-col-company = Cuideachta
found-col-wrote-to = Scríobh sí chuig
found-col-last = An post deireanach
found-already = Tá iarraidh ann
found-no-email = Gan seoladh ríomhphoist ar taifead
found-more = … taispeáin tuilleadh
found-not-preticked = Níl aon rud ticeáilte roimh ré: socraíonn tusa cén chuideachta a fhaigheann iarraidh.
found-nothing-sent-title = Ní sheoltar aon rud anseo.
found-nothing-sent = Ní sheoltar aon rud fós. Seiceálann tú gach iarratas sula n-imíonn sé.
found-draft-button = Cruthaigh dréachtaí
found-none-ticked = Ticeáil cuideachta amháin ar a laghad, le do thoil.
found-not-in-result = Níl “{ $slug }” sa toradh.
found-drafted = { $count ->
        [0] Níor cruthaíodh aon dréacht.
        [one] Cruthaíodh dréacht amháin.
        [two] Cruthaíodh { $count } dhréacht.
        [few] Cruthaíodh { $count } dréacht.
        [many] Cruthaíodh { $count } ndréacht.
       *[other] Cruthaíodh { $count } dréacht.
    } Níor seoladh aon rud; tá na dréachtaí ar an bhforbhreathnú.
found-skipped-no-email = Níl ríomhphost ná seoladh poist san eolaire, mar sin níl dréacht ann: { $names }
found-skipped-already = Iarradh cheana, mar sin gan dréacht: { $names }
found-clear = Scrios an toradh
found-cleared = Toradh scriosta.
found-empty = Níor aimsíodh aon chuideachta ón eolaire.
found-need-mailbox = Teastaíonn bosca poist le ceangal chuige seo. Ní féidir le Setaright boscaí poist a léamh gan ceangal.
found-need-directory = Luchtaigh an t-eolaire cuideachtaí ar dtús (an chéim “Tíortha”, nó faoi “Cuideachtaí”).

## Settings.
settings-title = Socruithe
settings-language = Teanga
settings-countries = Tíortha
settings-ai = Lipéadú freagraí
settings-mail-check = Post nua
settings-updates = Nuashonruithe
update-this-version = Seo é Setaright { $version }.
update-check-now = Seiceáil anois
setting-update-check-on-request = Ach amháin nuair a chliceálaim "Seiceáil anois"
setting-update-check-weekly = Uair sa tseachtain, nuair a osclaítear an aip
update-privacy = Ní iarrann Setaright ar GitHub ach uimhir an leagain is nuaí. Ní sheoltar aon rud fút féin ná faoi d’iarratais, agus ní íoslódáiltear ná ní shuiteáiltear aon rud as féin.
update-newest = Tá an leagan is nuaí agat ({ $version }).
update-available = Tá leagan { $version } ar fáil (tá { $current } agat). Íoslódáil é ó GitHub agus suiteáil é in áit an cheann seo; fanann d’iarratais agus do shocruithe ar an ríomhaire seo.
update-open-page = Oscail an leathanach íoslódála
update-failed = Níorbh fhéidir GitHub a bhaint amach. Seiceáil an ceangal idirlín agus bain triail eile as.
settings-saved = Sábháilte.

## How a deadline was worked out, by rule.
rule-one_month_from_receipt = Mí amháin ón lá ar tháinig an iarraidh (Airt. 12(3) RGCS).
rule-moved_to_next_working_day = Thit an lá deireanach ar an deireadh seachtaine nó ar lá saoire, mar sin bogtar é go dtí an chéad lá oibre eile.
rule-unconfirmed_replies_ignored = Ní chuirtear freagraí nach bhfuil deimhnithe agat san áireamh.
rule-acknowledgement_does_not_move_the_date = Ní bhogann admháil ar fháil an dáta.
rule-closed_by_reply = Dúnann freagra a dheimhnigh tú an iarraidh.
rule-overdue = Tá an lá deireanach caite gan freagra a dhúnann an iarraidh.
rule-extension_notice_within_first_month_three_months_total = D'éiligh an chuideachta tuilleadh ama laistigh den chéad mhí: trí mhí san iomlán.
rule-extension_notice_after_first_month_not_applied = D'éiligh an chuideachta tuilleadh ama tar éis don chéad mhí a bheith caite; ní chuirtear sin i bhfeidhm.
rule-extension_reasons_not_checked = Ní sheiceáiltear an bhfuil bunús leis na cúiseanna le tuilleadh ama.
rule-id_requested_period_not_running = D'iarr an chuideachta cruthúnas aitheantais; ní chomhaireamh aon dáta go dtí go gcuireann tú ar fáil é.
rule-id_requested_new_month_from_proof = Comhaireamh mí nua iomlán ón lá a chuir tú cruthúnas aitheantais ar fáil.
rule-id_request_effect_on_period_is_unsettled = Níl socraithe sa dlí cén tionchar a bhíonn ag iarraidh ar aitheantas ar an tréimhse; glacann Setaright leis an léamh réamhchúramach.
rule-clarification_waiting_for_your_answer = Tá an comhlacht ag fanacht le do fhreagra. Glacann an sprioc-am a thaispeántar leis go leanann an clog ar siúl; níl sé socraithe an gcuireann ceist ar ais ar sos é.
rule-clarification_date_shown_both_ways = Níl sé socraithe sa dlí ar chuir ceist ar ais an clog ar sos, mar sin taispeántar an dá dháta: an chéad cheann má lean an clog ar siúl, an dara ceann má cuireadh ar sos é go dtí gur fhreagair tú. Meastar an iarraidh a bheith thar téarma ach tar éis an dáta is déanaí.
history-due-paused = Sprioc-am má cuireadh an clog ar sos
rule-clarification_requested_effect_on_period_not_modelled = D'fhéadfadh ceist ar ais difear a dhéanamh don tréimhse; ní chomhaireann Setaright é sin.

## Texts the engine reports as fixed kinds (A0c)

note-webform = Deir an taifead go nglacann an chuideachta le hiarrataí trína foirm ghréasáin.
note-webform-at = Deir an taifead go nglacann an chuideachta le hiarrataí trína foirm ghréasáin: { $url }
note-other-medium = Deir an taifead gur mian leis an gcuideachta iarrataí le { $medium }, ní trí ríomhphost.
medium-letter = litir
medium-fax = facs
note-id-document = Deir an taifead go n-iarrann an chuideachta seo doiciméad aitheantais le gach iarraidh.
note-wants = Liostaíonn an taifead cad atá ag teastáil ón gcuideachta chun thú a aithint: { $list }.
note-optional = { $item } (roghnach)
note-special-text = Ainmníonn an taifead téacs speisialta iarraidh de chuid thionscadal Datenanfragen.de ({ $names }). Níl an téacs sin ag Setaright; is é an litir ghinearálta a luann an RGCS atá ann.
note-comment = Nóta sa taifead: { $comment }
note-scraped = Cáilíocht an taifid: bailithe ag meaisín, gan seiceáil ag duine.
note-imported = Cáilíocht an taifid: tógtha ó thacar sonraí eile.
note-from-list = Ón liosta: { $source }. Gan seiceáil ag Setaright.

address-from-directory = eolaire cuideachtaí, taifead “{ $slug }”
address-from-directory-source = eolaire cuideachtaí, taifead “{ $slug }” ({ $source })
address-from-typed = clóscríofa agat
address-from-request = an seoladh ar seoladh an iarraidh chuige
address-from-reply = seoltóir fhreagra uimh. { $number }

text-built-in = Téacs ionsuite, { $kind }, { $language }
text-own = Do théacs féin, { $kind }, { $language }
text-edited = { $name }, athraithe agat
letter-language-de = Gearmáinis
letter-language-en = Béarla
letter-language-cs = Seicis
letter-language-el = Gréigis
letter-language-es = Spáinnis
letter-language-fr = Fraincis
letter-language-hr = Cróitis
letter-language-it = Iodáilis
letter-language-nl = Ollainnis
letter-language-pt = Portaingéilis
letter-language-ro = Rómáinis
letter-language-sv = Sualainnis

mail-problem-unreachable = Níorbh fhéidir teacht ar an bhfreastalaí. An bhfuil ainm agus port an fhreastalaí ceart, agus an bhfuil an ríomhaire ar líne?
mail-problem-tls = Níorbh fhéidir an ceangal criptithe a bhunú.
mail-problem-login = Dhiúltaigh an soláthraí don logáil isteach: focal faire mícheart, IMAP múchta, nó focal faire aipe de dhíth.
mail-problem-sending = Oibríonn an léamh, ach dhiúltaigh an freastalaí seolta don logáil isteach.
mail-problem-no-password = Níl aon fhocal faire don bhosca poist seo i stór na bhfocal faire. Bain an bosca poist agus cuir leis arís é.
mail-problem-no-store = Níl aon stór focal faire ar fáil ar an ríomhaire seo (ar Linux, mar shampla GNOME Keyring nó KWallet). Gan ceann, ní féidir le Setaright focal faire ná eochair logála isteach a choinneáil ná a léamh.
mail-problem-other = Theip ar sheiceáil an bhosca poist.
mail-problem-detail = Mionsonra teicniúil: { $detail }
provider-unknown = Níl ainmneacha freastalaí an tsoláthraí seo ar eolas ag Setaright. Cuir isteach iad faoi “IMAP / SMTP”.

provider-hint-gmx = Cuir rochtain POP3/IMAP ar siúl ar dtús i socruithe GMX. Múchann GMX arís í tar éis fadtréimhse gan úsáid.
provider-hint-webde = Cuir rochtain POP3/IMAP ar siúl ar dtús i socruithe WEB.DE. Múchann WEB.DE arís í tar éis fadtréimhse gan úsáid.
provider-hint-gmail = Bíonn IMAP ar siúl i gcónaí. Chun logáil isteach le focal faire, teastaíonn Fíorú 2 Chéim agus focal faire aipe; deir Google nach moltar focail faire aipe.
provider-hint-icloud = Cruthaigh focal faire aipe-sonrach le haghaidh d'Apple Account agus úsáid anseo é.
provider-hint-t-online = Teastaíonn an pasfhocal ar leith “Passwort für E-Mail-Programme” ó chláir ríomhphoist, a shocraítear in ionad custaiméirí Telekom.
provider-hint-mailbox = Is é an príomhsheoladh an t-ainm úsáideora. Le logáil isteach dhá fhachtóir, teastaíonn focal faire feidhmchláir.
provider-hint-posteo = Is é an seoladh iomlán Posteo an t-ainm úsáideora. Cruthaigh focal faire aipe agus úsáid é don dá fhreastalaí.
provider-hint-microsoft = Ní ghlacann Microsoft le focail faire ó chláir ríomhphoist a thuilleadh (ó 16 Meán Fómhair 2024). Úsáid “Logáil isteach sa bhrabhsálaí”: logálann tú isteach ar leathanach Microsoft féin. Ar dtús, in Outlook.com, cuir ar siúl Socruithe, Mail, Forwarding and IMAP, “Let devices and apps use IMAP”.
provider-hint-yahoo = Cruthaigh focal faire aipe i socruithe slándála do chuntais Yahoo nó AOL agus úsáid anseo é.
provider-hint-orange = De réir tuairiscí: cuir rochtain POP/IMAP ar siúl i socruithe slándála an chuntais (b'fhéidir go mbeidh líonra baile Livebox de dhíth) agus cruthaigh an focal faire do chláir ríomhphoist tríú páirtí.
provider-hint-libero = Le logáil isteach dhá chéim, teastaíonn focal faire aipe-sonrach ó Libero (“Password Sicura specifica per app”). De réir tuairiscí, féadfar IMAP a theorannú ar chuntais saora.
provider-hint-wp = De réir tuairiscí: cuir IMAP ar siúl faoi Opcje > IMAP/POP; le logáil isteach dhá chéim, úsáid an focal faire do chláir ríomhphoist.
provider-hint-onet = De réir tuairiscí: cuir IMAP ar siúl in Ustawienia > Konto; le logáil isteach dhá chéim, úsáid focal faire aipe.
provider-hint-interia = De réir tuairiscí: socraigh “korzystam z programu pocztowego” go TAK. De réir tuairiscí, cuireann logáil isteach dhá chéim cosc iomlán ar chláir ríomhphoist.
provider-hint-seznam = Le logáil isteach dhá chéim, teastaíonn focal faire rochtana ar leith ó Seznam do chláir ríomhphoist. Tá logáil isteach sa bhrabhsálaí ar fáil ag Seznam ach níl sé i Setaright go fóill.
provider-hint-tuta = Ní ligeann Tuta aon chlár ríomhphoist isteach sa bhosca poist. Roghnaigh “Gan ceangal”: ullmhaíonn Setaright gach litir agus seolann tú ó Tuta í.
provider-hint-proton = Ní ligeann Proton cláir ríomhphoist isteach ach trí Proton Bridge ar phleananna íoctha. Gan é, roghnaigh “Gan ceangal”.

## What the engine refuses, in your words (A0c).
problem-other = Níor oibrigh sin.
problem-detail-not-yours = Ní ceann de do shonraí féin é an mionsonra seo, nó tá sé i ngach litir ar aon nós.
problem-already-sent = Seoladh an litir seo cheana agus ní féidir í a athrú.
problem-saved-for-mail-program = Sábháladh an litir seo do do chlár ríomhphoist agus ní féidir í a athrú a thuilleadh. Dréachtaigh ceann nua.
problem-details-requests-only = Ní féidir sonraí a roghnú ach d'iarrataí rochtana agus scriosta.
problem-draft-edited = Ní hionann an litir seo agus a téacs a thuilleadh: cuireadh in eagar í, nó d'athraigh an téacs nó do shonraí ó shin. Dréachtaigh ceann nua chun sonraí a roghnú.
problem-answer-gap = Tá an bhearna mharcáilte fós sa litir. Scríobh do fhreagra ansin ar dtús; ansin is féidir í a sheoladh.
problem-no-details-place = Níl aon áit do shonraí breise i do théacs litreach féin. Cuir { "{{details}}" } ar líne leis féin san áit a mbaineann siad.
problem-letter-needs-name = Teastaíonn d'ainm ón litir. Cuir leis faoi “Do shonraí” é.
problem-letter-needs-address = Teastaíonn do sheoladh poist ón litir. Cuir leis faoi “Do shonraí” é.
problem-letter-needs-company = Teastaíonn ainm na cuideachta ón litir.
problem-empty = Clóscríobh rud éigin ar dtús, le do thoil.
problem-detail-kind = Níl an cineál mionsonra seo ar eolas ag Setaright.
problem-not-email = Ní seoladh ríomhphoist é “{ $value }”.
problem-detail-exists = Tá “{ $value }” ann cheana.
problem-directory-empty = Tá an t-eolaire cuideachtaí folamh. Luchtaigh faoi “Cuideachtaí” é.
problem-record-no-email = Níl ríomhphost ná seoladh poist ag an eolaire do { $company }; ní féidir le Setaright scríobh chuige. Níor dréachtaíodh aon rud.
problem-publisher-http = D'fhreagair Datenanfragen.de leis an earráid HTTP { $code }. Níor athraíodh aon rud.
problem-directory-shrank = Níl sa leagan nua ach { $new } cuideachta in aghaidh { $now } faoi láthair. Tá cuma bhriste air sin, mar sin níor athraíodh aon rud.
problem-directory-unreadable = Níorbh fhéidir an t-eolaire foilsithe a léamh. Níor athraíodh aon rud.
problem-not-overdue = Níl an iarraidh seo thar téarma go fóill. Tairgtear meabhrúchán nuair a bheidh an sprioc-am caite.
problem-no-connection = Níl aon cheangal ag an mbosca poist { $account }; ní féidir le Setaright seoladh uaidh. Seol an litir ó do chlár ríomhphoist féin.
directory-problem = Níorbh fhéidir an t-eolaire a luchtú. An bhfuil an ríomhaire ar líne?

## Local AI in the app (A6).
ai-read = { $count ->
        [one] Léigh an AI áitiúil freagra amháin a d'fhág na rialacha seasta oscailte.
        [two] Léigh an AI áitiúil { $count } fhreagra a d'fhág na rialacha seasta oscailte.
        [few] Léigh an AI áitiúil { $count } freagra a d'fhág na rialacha seasta oscailte.
        [many] Léigh an AI áitiúil { $count } bhfreagra a d'fhág na rialacha seasta oscailte.
       *[other] Léigh an AI áitiúil { $count } freagra a d'fhág na rialacha seasta oscailte.
    } Ní chuirtear a moltaí san áireamh ach nuair a ghlacann tú leo.
ai-no-model = Tá an AI áitiúil ar siúl, ach níl aon tsamhail socraithe (Socruithe). Fanann an méid a d'fhág na rialacha seasta oscailte leat gan moladh.
ai-not-started = Níorbh fhéidir an AI áitiúil a thosú. Fanann an méid a d'fhág na rialacha seasta oscailte leat gan moladh.
ai-model-ready = Samhail: { $file } ({ $size } GB), ar an ríomhaire seo. Ní thosaítear í ach nuair a bhíonn gá léi ag freagra, agus stoptar ina dhiaidh sin í.
ai-model-missing = Níl aon tsamhail socraithe go fóill. Íoslódáil ceann le cliceáil, nó cuir isteach cosán chuig comhad samhla (.gguf).
ai-no-runner = Níor aimsíodh an clár llama.cpp (“llama-server”) ar an ríomhaire seo.
ai-engine-packed = Inneall IS: llama.cpp { $version }, ionsuite san aip.
ai-engine-other = Inneall IS: llama.cpp { $version }, ó { $path }.
ai-model-no-file = Níl aon chomhad ag { $path }.
ai-model-path = Comhad samhla (.gguf)
ai-model-save = Sábháil

## Record notes next to a letter (A9).
letter-record-notes = Cad deir an t-eolaire cuideachtaí
letter-record-notes-hint = Mar eolas amháin: ní athraíonn Setaright aon rud sa litir dá bharr.

## Server settings from Thunderbird's database (M6).
mailbox-checked-ispdb = Ceangailte. Oibríonn léamh agus seoladh; níor athraíodh aon rud sa bhosca poist. Tagann socruithe an fhreastalaí ó bhunachar sonraí Thunderbird ({ $provider }); dheimhnigh an logáil isteach díreach anois iad.
mailbox-ispdb-unchecked = Tagann socruithe an fhreastalaí ó bhunachar sonraí Thunderbird ({ $provider }) agus níor sheiceáil Setaright iad. Is féidir leat cinn eile a chur isteach faoi “IMAP / SMTP”.

## Browser sign-in in the app (M1).
signin-button = Logáil isteach sa bhrabhsálaí
signin-microsoft = Sínigh isteach le Outlook.com / Hotmail
signin-google = Sínigh isteach le Gmail
signin-no-address = Níor dhúirt an soláthraí cén seoladh lenar shínigh tú isteach. Níor stóráladh aon rud. Clóscríobh an seoladh thuas agus sínigh isteach arís.
signin-other-address = Shínigh tú isteach mar { $signed }, ach chlóscríobh tú { $typed } thuas. Níor stóráladh aon rud. Folmhaigh an réimse nó clóscríobh an seoladh lenar shínigh tú isteach.
signin-waiting = Ag fanacht leis an logáil isteach sa bhrabhsálaí …
signin-note = Le haghaidh Outlook.com, Hotmail, Live agus Gmail: logálann tú isteach ar leathanach an tsoláthraí féin. Ní fheiceann Setaright do phasfhocal choíche; ní choinníonn stór na bhfocal faire ach eochair logála isteach, ar féidir leat í a tharraingt siar ag an soláthraí am ar bith.
signin-not-offered = Níl aon logáil isteach brabhsálaí ag Setaright do { $email }. Úsáid focal faire nó focal faire aipe.
signin-not-registered = Beidh logáil isteach le { $provider } ann nuair a bheidh Setaright cláraithe ansin mar aip. Go dtí sin, roghnaigh “Gan ceangal” agus seol litreacha ó do chlár ríomhphoist féin.
signin-failed = Níor oibrigh an logáil isteach sa bhrabhsálaí. Níor stóráladh aon rud.
signin-no-refresh = Níor thug an soláthraí eochair logála isteach mharthanach. Níor stóráladh aon rud.
mailbox-signed-in = Logáilte isteach ({ $provider }). Oibríonn léamh agus seoladh; níor athraíodh aon rud sa bhosca poist. Ní fhaca Setaright do phasfhocal riamh.
problem-signin-timeout = Níor críochnaíodh an logáil isteach sa bhrabhsálaí laistigh de 5 nóiméad. Níor stóráladh aon rud.
problem-signin-mismatch = Níor bhain an freagra ón mbrabhsálaí leis an logáil isteach seo. Níor stóráladh aon rud.
problem-signin-refused = Dhiúltaigh an soláthraí don logáil isteach ({ $code }). Níor stóráladh aon rud.

## Downloading the model, only on a click (A6).
ai-download = Íoslódáil samhail: { $name } ({ $size } GB)
ai-download-licence = Gemma 4 le Google DeepMind, Ceadúnas Apache 2.0. Ní íoslódáiltear í ach nuair a chliceálann tú, go díreach ó Hugging Face, agus seiceáiltear í roimh úsáid. Ní fheiceann Hugging Face ach seoladh an ríomhaire seo.
ai-download-progress = { $done } as { $total } GB íoslódáilte
ai-download-cancel = Stop
ai-download-cancelled = Stoptha. Leanann an chéad chliceáil eile ón áit ar stop sé.
ai-download-done = Samhail íoslódáilte agus seiceáilte. Tá an AI áitiúil réidh.
ai-download-failed = Níorbh fhéidir an tsamhail a íoslódáil.
ai-download-running = Tá samhail á híoslódáil cheana.
ai-model-delete = Scrios comhad na samhla ({ $size } GB)
ai-model-deleted = Comhad samhla scriosta.

## Changing a letter yourself.
letter-edit = Athraigh an téacs
letter-edit-save = Sábháil na hathruithe
letter-edit-cancel = Cealaigh
letter-edit-note = Ní athraíonn tú ach an litir amháin seo; fanann an téacs ionsuite mar atá. Ina dhiaidh sin, léann tú an litir ar fad arís sula bhféadfar í a sheoladh.
letter-edit-subject = Ábhar
letter-edited = Litir athraithe. Léigh ar fad arís í, le do thoil.
problem-subject-empty = Teastaíonn ábhar ón litir.
problem-body-empty = Teastaíonn téacs ón litir faoin ábhar.
problem-placeholder = Tá sealbhóirí áite fós sa litir le {"{{"}. Scríobh amach na sonraí.
problem-too-long = Tá an litir rófhada.

## Your own letter texts.
settings-letter-texts = Téacsanna litreach
own-texts-intro = Is féidir leat do théacs féin a chur in ionad gach téacs litreach ionsuite. Úsáidtear é do gach litir nua den chineál sin; fanann litreacha atá dréachtaithe cheana mar atá. Líonann Setaright na sealbhóirí áite nuair a dhréachtaíonn sé litir.
own-text-tag = téacs féin
built-in-text-tag = ionsuite
own-text-edit = Cuir in eagar
own-text-placeholders = Sealbhóirí áite is féidir leis an litir seo a líonadh:
own-text-save = Sábháil mar mo théacs féin
own-text-reset-button = Úsáid an téacs ionsuite arís
own-text-saved = Téacs féin sábháilte. Úsáideann litreacha nua den chineál seo é.
own-text-reset = Úsáidtear an téacs ionsuite arís.
own-text-note-name = Nóta: ní úsáideann an téacs {"{{name}}"}, mar sin ní deir sé cé thú.
own-text-note-details = Nóta: ní úsáideann an téacs {"{{details}}"}; ní féidir sonraí a roghnaíonn tú do litir (seanseoladh ríomhphoist, mar shampla) a chur isteach.
own-text-note-request-date = Nóta: ní úsáideann an meabhrúchán {"{{request_date}}"}, mar sin ní deir sé cén iarraidh atá i gceist.
problem-unclosed = Tá {"{{"} sa téacs gan {"}}"} dúnta.
problem-unknown-placeholder = Ní sealbhóir áite é { $name } is féidir leis an litir seo a líonadh.
check-mail-running = Tá na boscaí poist á léamh anois díreach. Bain triail eile as i gceann nóiméid.

## Encryption and recovery key.
recovery-title = D'eochair athshlánaithe
recovery-intro = Tá do shonraí i Setaright criptithe. Coinnítear an eochair i stór focal faire an ríomhaire seo; ní gá aon rud a chlóscríobh. Scríobh na 24 focal seo ar pháipéar agus coinnigh slán iad: leo siúd amháin is féidir do shonraí a oscailt arís má chailltear stór na bhfocal faire nó má aistríonn tú chuig ríomhaire eile.
recovery-warning = Gan stór na bhfocal faire agus gan na focail seo, ní féidir do shonraí a léamh a thuilleadh. Ní féidir le aon duine iad a athshlánú ansin, ná muidne fiú. Fanann bunleaganacha do litreacha agus freagraí i do bhosca poist.
recovery-confirm-check = Scríobh mé síos na 24 focal.
recovery-continue = Lean ar aghaidh
restore-title = Díghlasáil do shonraí
restore-intro = Tá do shonraí criptithe, ach níl a eochair i stór focal faire an ríomhaire seo, mar shampla tar éis aistriú chuig ríomhaire eile. Cuir isteach do 24 focal, scartha le spásanna.
restore-button = Díghlasáil
restore-done = Díghlasáilte. Tá an eochair i stór focal faire an ríomhaire seo arís.
problem-recovery-invalid = Ní 24 focal athshlánaithe bailí iad seo. Seiceáil gach focal, le do thoil.
problem-recovery-wrong = Ní osclaíonn na focail seo na sonraí seo. An le socrú eile iad?

## Deleting stored replies.
reply-delete = Scrios an freagra seo
reply-delete-confirm = É a scriosadh? Déanann Setaright dearmad ar an bhfreagra seo agus ar a lipéad. Fanann an bunleagan i do bhosca poist.
reply-delete-yes = Tá, scrios
reply-delete-no = Cealaigh
reply-deleted = Freagra scriosta. Tá an bunleagan i do bhosca poist fós.
settings-stored-replies = Freagraí stóráilte
replies-delete-all = Scrios gach freagra stóráilte
replies-delete-all-confirm = Iad ar fad a scriosadh? Déanann Setaright dearmad ar gach freagra agus a lipéad; fanann d'iarrataí, do litreacha agus do spriocanna. Fanann na bunleaganacha i do bhoscaí poist.
replies-deleted-all = { $count ->
        [0] Ní raibh aon fhreagra stóráilte.
        [one] Freagra amháin scriosta.
        [two] { $count } fhreagra scriosta.
        [few] { $count } freagra scriosta.
        [many] { $count } bhfreagra scriosta.
       *[other] { $count } freagra scriosta.
    } Tá na bunleaganacha i do bhoscaí poist fós.
replies-keep-note = Ní scriosann Setaright aon rud leis féin. Fanann freagraí stóráilte go dtí go scriosann tú iad.
search-all-countries = Taispeáin cuideachtaí ó thíortha eile freisin

## Two more fixed labels (L3, 12 Nov 2026).
label-undeliverable = Gan seachadadh
label-undeliverable-desc = Tuairiscíonn freastalaí poist nach bhféadfaí an iarraidh a sheachadadh. B'fhéidir nach bhfuair an chuideachta riamh í.
label-portal_requested = Díríonn sé chuig foirm nó tairseach
label-portal_requested-desc = Iarrann an chuideachta go ndéanfaí an iarraidh trí fhoirm ghréasáin, trí thairseach nó trí chainéal eile.
rule-undeliverable_period_not_running = Níor seachadadh an iarraidh: ní rithfidh aon sprioc-am go dtí go seolann tú arís í.
rule-portal_requested_does_not_move_the_date = Ní athraíonn sé an sprioc-am a dhíriú chuig foirm nó tairseach.
status-undeliverable = Gan seachadadh
extra-title = Tuilleadh liostaí cuideachtaí
extra-intro = Liostaí teagmhálaithe cosanta sonraí do thíortha eile, ó fhoinsí poiblí. Ní íoslódáiltear liosta ach nuair a chliceálann tú, go díreach ón áit ina bhfuil sé foilsithe, agus coimeádtar ar an ríomhaire seo é. Níor sheiceáil Setaright a iontrálacha; nuair a bhíonn an chuideachta sa phríomh-eolaire, úsáidtear a iontráil siúd.
extra-cnil-name = An Fhrainc: eagraíochtaí a bhfuil oifigeach cosanta sonraí acu (CNIL)
extra-cnil-about = Thart ar 34 MB. Ní choimeádtar ach seoltaí feidhme, mar dpo@; fágtar seoltaí a d'fhéadfadh duine a ainmniú agus uimhreacha gutháin ar lár.
extra-mddr-name = An Ísiltír: My Data Done Right
extra-mddr-about = Thart ar 2 MB, faighte i bpíosaí beaga. As dáta go páirteach.
extra-load = Íoslódáil
extra-reload = Íoslódáil arís
extra-remove = Bain
extra-loading = Ag íoslódáil … d'fhéadfadh nóiméad a thógáil.
extra-have = Eagraíochtaí: { $count }. Foinse: { $source }
extra-loaded = Déanta. Eagraíochtaí a tógadh isteach: { $count }.
extra-removed = Baineadh an liosta den ríomhaire seo.
notices-title = Fógraí foinse oscailte
notices-intro = Tá Setaright tógtha le bogearraí foinse oscailte agus úsáideann sé sonraí oscailte. Seo a n-ainmneacha agus a gceadúnais.
notices-show = Taispeáin
rule-three_months_dsg_ekd = Trí mhí ón lá a tháinig an t-iarratas (§ 16 (3) DSG-EKD, dlí cosanta sonraí na heaglaise).
rule-extension_not_applied_dsg_ekd = Ní ríomhtar am breise faoi dhlí na heaglaise: fanann an dáta mar atá.
extra-maybe-newer = Nuashonraíonn data.gouv.fr an liosta seo gach mí; d'fhéadfadh leagan níos nuaí a bheith ann. Íoslódáil arís é chun é a fháil.
about-title = Maidir le Setaright
about-free = Tá Setaright saor in aisce agus foinse oscailte. Má chabhraíonn sé leat, is féidir leat tacú leis an obair air.
about-support = Tacaigh leis an tionscadal

## Redesigned screens.
nav-home = Baile
ask-company = + Fiafraigh de chomhlacht
ask-by-name = Cuardaigh comhlacht de réir ainm
ask-title = Fiafraigh de chomhlacht
ask-intro = Cuardaigh de réir ainm, nó
back-home = ← Baile
choose-address = Roghnaigh seoladh
connect-title = Cé na comhlachtaí a bhfuil do shonraí acu?
connect-intro = Ceangail an bosca poist a úsáideann tú le haghaidh siopadóireachta agus cuntas. Taispeánann Setaright na comhlachtaí a scríobhann chugat. Is tusa a roghnaíonn cé a gheobhaidh iarratas.
connect-privacy = Ní léitear ach seoltóir agus dáta gach teachtaireachta, riamh an téacs. Fanann gach rud ar an ríomhaire seo. Le Outlook.com agus Gmail síníonn tú isteach ar a leathanach féin; ní fheiceann Setaright do phasfhocal riamh.
connect-skip = Scipeáil: roghnóidh mé comhlachtaí de réir ainm
country-home-question = Cá bhfuil cónaí ort?
country-others = Tíortha eile ina ndéanann tú siopadóireacht nó ina bhfuil cuntais agat
find-in-mailbox = roghnaigh ó na comhlachtaí i do bhosca poist
found-heading = Comhlachtaí a scríobhann chugat: { $count }
found-scanning-note = Seoltóirí agus dátaí amháin. Tógann sé thart ar nóiméad.
found-show-all = Taispeáin tuilleadh: { $count }
found-tick = Cuir tic leo siúd ar mhaith leat ceist a chur orthu. Ní sheoltar aon rud fós.
found-wrote = an uair dheireanach { $date } · teachtaireachtaí: { $count }
goes-to = Téann sé chuig { $address }
helper-title = Cúntóir freagraí
helper-use = Úsáid an cúntóir freagraí
helper-settings-intro = Léann an cúntóir freagraí na gcomhlachtaí ar an ríomhaire seo agus molann sé cad is brí leo. Deimhníonn tusa i gcónaí. Ní fhágann aon ríomhphost an ríomhaire seo.
helper-offer-title = Tá do chéad fhreagra tagtha
helper-offer-text = Is féidir le cúntóir freagraí na gcomhlachtaí a léamh agus a insint duit cad is brí leo. Ritheann sé ar an ríomhaire seo, mar sin ní fhágann aon ríomhphost é. Íoslódáil amháin de thart ar 3 GB.
helper-by-hand = Sórtálfaidh mé féin
helper-download = Íoslódáil an cúntóir freagraí
helper-downloading = Ag íoslódáil an chúntóra freagraí …
home-empty-title = Gan iarratais fós
home-empty-intro = Aimsigh na comhlachtaí a scríobhann chugat, nó fiafraigh de cheann de réir ainm.
home-tab-all = Gach ceann
home-tab-needs = Ag fanacht leat
home-tab-wait = Ag fanacht
home-tab-done = Déanta
later = Níos déanaí
letter-included = Cad atá san áireamh
looks-like = Is cosúil gur
something-else = Ní hea, rud éigin eile
what-does-it-say = Cad a deir an freagra seo?
mailbox-other = Bosca poist eile (Eircom, Yahoo …)
no-email-has-post = Níl aon seoladh ríomhphoist ar taifead. Clóscríobh ceann, nó seol litir sa phost.
no-reply-warning = Is cosúil gur seoladh no-reply é seo. B'fhéidir nach léifidh aon duine a seolann tú ann.
prepare-requests = Ullmhaigh iarratais: { $count }
privacy-policy-tip = Leid: is gnách go luann polasaí príobháideachais an chomhlachta an seoladh ceart.
request-kept = Coinnithe mar dhréacht. Gheobhaidh tú é ar an mBaile.
request-n-of = Iarratas { $n } as { $total }
request-skip = Scipeáil
search-label = Ainm an chomhlachta
sender-choice = { $address } · teachtaireachtaí: { $count }
senders-found = Aimsithe i do bhosca poist. Roghnaigh ceann:
settings-more = Tuilleadh
setup-step-of = Céim { $step } as { $steps }
typed-example = m.sh. privacy@comhlacht.example
typed-label = Seol an t-iarratas chuig an seoladh ríomhphoist seo
welcome-title = Faigh do shonraí ar ais
welcome-intro = Fiafraíonn Setaright de chomhlachtaí cad atá ar eolas acu fút, nó iarrann sé orthu é a scriosadh, agus coinníonn sé súil ar a bhfreagraí. Ní ritheann sé ach ar an ríomhaire seo.
who-title = Cé atá ag fiafraí?
who-intro = Teastaíonn d'ainm agus do sheoladh ó chomhlachtaí chun tú a aimsiú. Clóscríobhann tú iad uair amháin; fanann siad ar an ríomhaire seo.
who-name = Ainm iomlán
who-street = Sráid agus uimhir
who-postcode = Éirchód
who-town = Baile
who-needed = Líon isteach ainm, sráid agus baile.
who-continue = Taispeáin na hiarratais
who-optional = Roghnach: cabhraigh le comhlachtaí tú a aimsiú
who-optional-note = Cuirtear iad seo i ngach iarratas nua, ionas gur féidir le comhlacht taifid níos sine a aimsiú freisin. Is féidir leat an tic a bhaint díobh in aon iarratas.
who-former = Seoladh roimhe seo
who-former-example = m.sh. 5 Sráid na Seanbhaile, Baile Átha Cliath
who-former-note = seoladh roimhe seo
who-other = Seoladh ríomhphoist eile a d'úsáid tú
who-other-example = m.sh. aoife1987@hotmail.ie
write-by-post = Seol litir sa phost ina ionad
write-to-address = Scríobh iarratas chuig an seoladh seo
who-now = D'ainm agus do sheoladh reatha
who-save = Sábháil agus seiceáil na hiarratais
who-missing = Líon isteach é seo, le do thoil.
who-email-bad = Ní seoladh ríomhphoist é seo.
who-remove = Bain
who-other-addresses = Seoltaí roimhe seo
who-add-address = Cuir seoladh roimhe seo leis
who-other-emails = Seoltaí ríomhphoist eile a d'úsáid tú
who-add-email = Cuir seoladh ríomhphoist leis
home-find-button = Aimsigh comhlachtaí i mo bhosca poist
draft-delete = Scrios an t-iarratas seo
draft-delete-confirm = Cliceáil arís chun é a scriosadh
draft-delete-note = Níor seoladh riamh é, mar sin ní fhaigheann an comhlacht aon eolas.
draft-deleted = Iarratas scriosta.
draft-delete-sent = Fanann iarratas a seoladh ar taifead agus ní féidir é a scriosadh.
address-from-directory-short = Ón eolaire { $source }
request-next-running = Tá go dtí { $date } ag an gcomhlacht le freagra a thabhairt. Nuair a thagann an freagra, taispeánann Setaright anseo é.
request-next-reply = Tá freagra tagtha. Léigh é agus deimhnigh cad a deir sé.
request-next-overdue = Tá an spriocdháta caite gan freagra iomlán. Meabhrúchán an chéad chéim eile de ghnáth.
request-next-waiting = Tá rud éigin uait ag an gcomhlacht sula bhfreagraíonn sé. Léigh an freagra is déanaí uaidh.
request-next-question = D'fhiafraigh an comhlacht ceist díot. Dréachtaigh do fhreagra, scríobh isteach sa bhfolús marcáilte é, seiceáil é agus seol é. Go dtí go bhfreagraíonn tú, ní féidir le Setaright a rá an bhfuil clog an chomhlachta ag rith.
request-next-closed = Tá an t-iarratas seo dúnta. Níl aon rud eile le déanamh.
reply-to-request = Féach ar an iarratas
provider-guide-title = Sula gceanglaíonn tú { $provider }
provider-guide-empty = Clóscríobh do sheoladh ríomhphoist thuas, agus taispeánfaidh Setaright cad atá le cur ar siúl ag do sholáthraí ar dtús.
provider-steps-gmx =
    Sínigh isteach ar gmx.net ar ríomhaire. Cliceáil an ciorcal le do chuid ceannlitreacha, ansin “E-Mail-Einstellungen”.
    Faoi “E-Mail empfangen”, oscail “POP3/IMAP” agus cuir “POP3- und IMAP-Zugriff erlauben” ar siúl.
    Le síniú isteach dhá chéim: faoi “Account verwalten”, “Login & Sicherheit”, “App-Passwörter”, cruthaigh pasfhocal aipe agus clóscríobh thíos é in ionad do phasfhocal GMX.
    Múchann GMX an rochtain seo arís tar éis tamall fada gan úsáid. Mura féidir le Setaright ceangal níos déanaí, cuir ar siúl arís í.
provider-steps-webde =
    Sínigh isteach ar web.de ar ríomhaire. Cliceáil an ciorcal le do chuid ceannlitreacha, ansin “E-Mail-Einstellungen”.
    Faoi “E-Mail empfangen”, oscail “POP3/IMAP” agus cuir “POP3- und IMAP-Zugriff erlauben” ar siúl.
    Le síniú isteach dhá chéim: faoi “Account verwalten”, “Login & Sicherheit”, “App-Passwörter”, cruthaigh pasfhocal aipe agus clóscríobh thíos é in ionad do phasfhocal WEB.DE.
    Múchann WEB.DE an rochtain seo arís tar éis tamall fada gan úsáid. Mura féidir le Setaright ceangal níos déanaí, cuir ar siúl arís í.
provider-steps-gmail =
    An bealach is éasca: úsáid an cnaipe Gmail thuas. Ní bheidh pasfhocal de dhíth anseo ansin.
    Le pasfhocal ina ionad: cuir fíorú dhá chéim ar siúl i do Chuntas Google.
    Cruthaigh pasfhocal aipe ag myaccount.google.com/apppasswords agus clóscríobh thíos é.
provider-steps-icloud =
    Sínigh isteach ag account.apple.com. Caithfidh fíordheimhniú dhá fhachtóir a bheith ar siúl.
    Faoi “Sign-In and Security”, roghnaigh “App-Specific Passwords” agus cruthaigh ceann.
    Clóscríobh an pasfhocal sin thíos, ní pasfhocal do Chuntas Apple.
provider-steps-mailbox =
    In mailbox.org, cliceáil an roth fiaclach, ansin “Alle Einstellungen”, “Sicherheit”, “E-Mail-App-Passwörter”.
    Cruthaigh pasfhocal do IMAP agus SMTP agus clóscríobh thíos é. Le síniú isteach dhá chéim tá sé riachtanach; murach sin oibríonn do ghnáthphasfhocal freisin.
provider-steps-t-online =
    Sínigh isteach in Kundencenter Telekom. Oscail “Profil verwalten”, “Login-Daten”, “Weitere Passwörter”.
    Socraigh an “Passwort für E-Mail-Programme” ansin. Níor cheart go mbeadh sé mar an gcéanna le do phasfhocal logála isteach Telekom. Clóscríobh thíos é.
    Ón gcoigríoch, ní ligeann Telekom duit ríomhphost a sheoladh ná a fháil ach ina aip Mail féin nó san E-Mail Center, mar sin b'fhéidir nach gceanglóidh Setaright agus tú ag taisteal.
provider-steps-posteo =
    I ríomhphost gréasáin Posteo, oscail na socruithe, ansin “My account”, “Password and security”.
    Faoi “App passwords”, cruthaigh ceann agus deimhnigh le do phasfhocal Posteo é. Cóipeáil láithreach é: ní thaispeánann Posteo é ach uair amháin.
    Clóscríobh thíos é. Má tá “cosaint bhreise cuntais ríomhphoist” (additional email account protection) ar siúl, tá sé de dhíth ort; seachas sin oibríonn do ghnáthphasfhocal Posteo freisin.
provider-steps-yahoo =
    Oscail leathanach slándála do chuntais Yahoo: login.yahoo.com/account/security.
    Faoi “External connections”, roghnaigh “Create app password”, tabhair ainm dó agus gin é.
    Clóscríobh an pasfhocal sin thíos.

suggest-button = Mol freagraí
suggest-intro = Is féidir leis an gcúntóir ar an ríomhaire seo freagraí a mholadh ar cheist an chomhlachta. Roghnaíonn tú ceann agus is féidir leat é a athrú fós. Ní sheoltar aon rud.
suggest-working = Tá an cúntóir ag léamh na ceiste. D'fhéadfadh nóiméad a thógáil.
suggest-pick = Úsáid an freagra seo
suggest-not-possible = Ní féidir freagraí a mholadh ach d'fhreagra gan seoladh ar cheist comhlachta.
suggest-no-helper = Níl an cúntóir freagraí ar siúl. Cuir ar siúl é sna socruithe chun freagraí molta a fháil, nó scríobh an freagra tú féin.
suggest-failed = Níorbh fhéidir leis an gcúntóir freagra a mholadh an uair seo. Scríobh féin é le do thoil.
