# Machine-translated from en.ftl on 12 November 2026; not yet reviewed by a native speaker.

app-name = Setaright

## The nine fixed labels for a company's reply, with one line each.
label-auto_reply = Automaattinen vastaus
label-auto_reply-desc = Poissaoloilmoitus tai automaattinen vastaanottokuittaus.
label-acknowledged = Vastaanotto vahvistettu
label-acknowledged-desc = Yritys on saanut pyynnön, ei muuta.
label-id_requested = Henkilöllisyystodistusta pyydetty
label-id_requested-desc = Yritys haluaa todisteen siitä, kuka olet.
label-clarification_requested = Vastakysymys
label-clarification_requested-desc = Yritys tarvitsee sinulta yhden tiedon.
label-extension_claimed = Lisäaikaa vaadittu
label-extension_claimed-desc = Yritys pidentää määräaikaa.
label-answered = Vastattu
label-answered-desc = Yritys on antanut tiedot.
label-refused = Evätty
label-refused-desc = Yritys kieltäytyy pyynnöstä.
label-deleted = Poistettu
label-deleted-desc = Yritys vahvistaa poiston.
label-unclear = Epäselvä
label-unclear-desc = Ei sovi mihinkään yllä olevista.

## Kinds of letter.
kind-access = Tietojen tarkastuspyyntö
kind-erasure = Tietojen poistopyyntö
kind-reminder = Muistutus
kind-id_reply = Vastaus henkilöllisyyspyyntöön
kind-clarification_reply = Vastaus yrityksen kysymykseen

## Where a request stands.
due-on = Määräaika { $date }
overdue-days = { $days ->
    [one] myöhässä { $days } päivän
   *[other] myöhässä { $days } päivää
}
days-left = { $days ->
    [one] { $days } päivä jäljellä
   *[other] { $days } päivää jäljellä
}
waiting-for-proof = Odottaa henkilöllisyystodistustasi
closed = Suljettu
overdue-note = "Myöhässä" kertoo, mitä kalenteri sanoo, ei sitä, että yritys olisi rikkonut lakia.

## Who decided a label.
decided-rules = Säännöt
decided-model = Paikallinen tekoäly
decided-person = Sinä
decided-nobody = Ei kukaan
confirmed-by-you = sinun vahvistamasi
not-confirmed = ei vahvistettu

## Settings.
setting-local-ai-on = Kiinteät säännöt ja paikallinen tekoäly
setting-local-ai-off = Vain kiinteät säännöt, ilman tekoälyä
setting-mail-check-on-request = Vain kun napsautan "Hae postit"
setting-mail-check-every-6-hours = Avattaessa ja 6 tunnin välein

## Sending.
send-button = Lähetä yritykselle { $company }
read-all-checkbox = Olen lukenut koko pyynnön.
nothing-sent = Mitään ei ole lähetetty.

## Dates. Months and weekdays by number (1 = January, 1 = Monday).
month-1 = tammikuu
month-2 = helmikuu
month-3 = maaliskuu
month-4 = huhtikuu
month-5 = toukokuu
month-6 = kesäkuu
month-7 = heinäkuu
month-8 = elokuu
month-9 = syyskuu
month-10 = lokakuu
month-11 = marraskuu
month-12 = joulukuu
month-name-1 = tammikuu
month-name-2 = helmikuu
month-name-3 = maaliskuu
month-name-4 = huhtikuu
month-name-5 = toukokuu
month-name-6 = kesäkuu
month-name-7 = heinäkuu
month-name-8 = elokuu
month-name-9 = syyskuu
month-name-10 = lokakuu
month-name-11 = marraskuu
month-name-12 = joulukuu
month-short-1 = tammi
month-short-2 = helmi
month-short-3 = maalis
month-short-4 = huhti
month-short-5 = touko
month-short-6 = kesä
month-short-7 = heinä
month-short-8 = elo
month-short-9 = syys
month-short-10 = loka
month-short-11 = marras
month-short-12 = joulu
weekday-1 = maanantai
weekday-2 = tiistai
weekday-3 = keskiviikko
weekday-4 = torstai
weekday-5 = perjantai
weekday-6 = lauantai
weekday-7 = sunnuntai
date-short = { $day }. { $month }
date-medium = { $day }. { $month } { $year }
date-long = { $weekday } { $day }. { $month } { $year }

## Navigation and the top bar.
nav-overview = Yleiskatsaus
nav-new = Uusi pyyntö
nav-companies = Yritykset
nav-details = Omat tietosi
nav-settings = Asetukset
check-mail = Hae postit
checked-at = Postit haettu viimeksi { $time }
checked-never = Postia ei ole vielä haettu
check-mail-done = { $count ->
    [0] Ei uusia vastauksia.
    [one] 1 uusi vastaus.
   *[other] { $count } uutta vastausta.
}

## Overview.
overview-title = { $count ->
    [0] Mikään ei tarvitse sinua tänään
    [one] Yksi asia tarvitsee sinua tänään
   *[other] { $count } asiaa tarvitsee sinua tänään
}
todo-reply = { $company } on vastannut.
todo-reply-suggest = { $company } on vastannut. Paikallinen tekoäly ehdottaa merkintää "{ $label }".
todo-reply-when = Vastaus { $date }
todo-reply-action = Lue vastaus
todo-overdue = Yrityksen { $company } määräaika päättyi { $date }.
todo-overdue-when = Viimeisin vastaus: { $label }, { $date }
todo-overdue-when-none = Ei vastausta toistaiseksi
todo-overdue-action = Laadi muistutus
todo-answer-action = Laadi vastauksesi
todo-draft = Kirjettäsi yritykselle { $company } ei ole lähetetty.
todo-draft-when = Luonnos { $date }
todo-draft-action = Tarkista ja lähetä
home-action-view = Näytä
your-requests = Pyyntösi
count-open-done = Avoimet { $open }   Valmiit { $done }
column-company = Yritys
column-status = Tila
today-marker = tänään
sub-sent = { $kind }, lähetetty { $date }
sub-draft = { $kind }, luonnos { $date }
lane-not-sent = ei vielä lähetetty
deadline-on = Määräaika { $date }
status-reply-waits = Vastaus odottaa sinua
status-not-sent = Ei lähetetty
status-answered-on = { $date }, { $who }
legend-running = Määräaika käynnissä
waiting-for-answer = Odottaa vastaustasi
legend-overdue = Määräaika ohitettu
legend-reply-confirmed = Vastaus, sinun vahvistamasi
legend-reply-waiting = Vastaus, odottaa sinua
no-requests = Ei vielä pyyntöjä. Laadi yksi kohdassa "Uusi pyyntö".

## Reply review.
reply-title = Vastaus yritykseltä { $company }
reply-meta-from = Lähettäjä
reply-meta-on = Päivämäärä
reply-meta-subject = Aihe
label-heading = Merkintä
ai-suggests = Paikallinen tekoäly ehdottaa
suggestion-basis = Perustuu merkittyyn lauseeseen. Sillä ei ole merkitystä, ennen kuin olet samaa mieltä.
accept-suggestion = Kyllä, { $label }
classify-otherwise = Valitse toinen merkintä
confirm-label = Vahvista: { $label }
set-label = Aseta tämä merkintä
marked-note = Merkintä perustuu merkittyyn lauseeseen.
quote-outside = Lainaus ei ole yllä olevassa tekstissä; se on aiheesta tai otsaketiedoista: { $quote }
quote-removed-note = Oma kirjeesi, joka on lainattu vastauksen alla, on piilotettu.
hidden-text-note = Tämä sähköposti piilottaa tekstiä, jota sähköpostiohjelma ei näyttäisi. Sitä ei ole luettu. Siinä lukee:
no-suggestion-note = Kiinteät säännöt eivät löytäneet selvää lausetta. Lue vastaus ja valitse itse.
labels-fixed-note = Vain vahvistetut merkinnät siirtävät määräaikaa tai sulkevat pyynnön. Merkinnät ovat kiinteä luettelo; Setaright ei anna neuvoja siitä, mitä tekisit seuraavaksi.
label-saved = Merkintä tallennettu.
back-to-overview = Yleiskatsaus

## Letter.
letter-not-sent = Ei vielä lähetetty
letter-sent-on = Lähetetty { $date }
field-to = Vastaanottaja
field-from = Lähettäjä
field-subject = Aihe
field-address-from = Osoite, josta
field-text = Kirjeen teksti
letter-whole = Yllä oleva teksti on koko viesti. Kirjeen tekstiin on täytetty vain nimesi, osoitteesi, yritys, päivämäärät ja valitsemasi tiedot; Setaright ei kirjoita eikä muuta lauseita.
letter-details-title = Nämä tiedot tulevat kirjeeseen
letter-details-always = Nimesi ja nykyinen osoitteesi ovat aina mukana.
letter-details-minimal = Vain se, mitä yritys tarvitsee löytääkseen sinut. Sitä, mitä et valitse, yritys ei saa tietää.
letter-details-none = Muita tietoja ei ole tallennettu. Kohdassa “Omat tietosi” voit lisätä vanhoja sähköpostiosoitteita ja aiempia osoitteita.
letter-details-sender = osoite, josta tämä kirje lähetetään
letter-details-updated = Kirjettä on muutettu. Lue se uudelleen kokonaan.
goes-via = Se lähtee postilaatikostasi { $account } ({ $host }).
goes-by-post = Tällä yrityksellä ei ole luettelossa sähköpostiosoitetta, joten kirje lähtee postitse. Setaright tallentaa sen PDF-tiedostoksi: tulosta, allekirjoita ja postita se.
pdf-button = Tallenna PDF-tiedostoksi tulostusta varten
pdf-saved = Tallennettu: { $file }. Tulosta, allekirjoita ja postita se, ja merkitse sitten postituspäivä.
posted-title = Postitettu?
posted-intro = Kuukauden määräaika lasketaan päivästä, jona postitat kirjeen.
posted-label = Postitettu
posted-button = Merkitse postitetuksi
posted-done = Merkitty: postitettu { $date }. Määräaika lasketaan siitä päivästä.
posted-date-bad = Anna päivä, jona postitit kirjeen: ei tulevaisuudessa eikä ennen kirjeen päiväystä.
by-post-short = postitse (tulostettava kirje)
by-post-note = Luettelossa ei ole sähköpostiosoitetta: kirje lähtee postitse. Setaright tekee siitä tulostettavan PDF-tiedoston.
keep-draft = Säilytä luonnoksena
must-tick = Valitse ensin ruutu: mitään ei lähetetä, ellet ole lukenut koko kirjettä.
letter-changed = Ei lähetetty: kirjettä muutettiin sen jälkeen, kun tämä näkymä avattiin. Lue se uudelleen.
letter-sent = Lähetetty. Viesti tallennetaan pyynnön yhteyteen.

## Countries (ISO codes as the company directory uses them).
country-at = Itävalta
country-be = Belgia
country-bg = Bulgaria
country-cy = Kypros
country-cz = Tšekki
country-de = Saksa
country-dk = Tanska
country-ee = Viro
country-es = Espanja
country-fi = Suomi
country-fr = Ranska
country-gr = Kreikka
country-hr = Kroatia
country-hu = Unkari
country-ie = Irlanti
country-it = Italia
country-lt = Liettua
country-lu = Luxemburg
country-lv = Latvia
country-mt = Malta
country-nl = Alankomaat
country-pl = Puola
country-pt = Portugali
country-ro = Romania
country-se = Ruotsi
country-si = Slovenia
country-sk = Slovakia
country-is = Islanti
country-li = Liechtenstein
country-no = Norja
country-ch = Sveitsi
country-gb = Yhdistynyt kuningaskunta

## Set-up.
setup-welcome = Tervetuloa Setaright-ohjelmaan
setup-intro = Sen avulla kysyt yrityksiltä, mitä tietoja ne säilyttävät sinusta, ja saat ne poistettua. Kaikki pysyy tällä tietokoneella.
setup-step-countries = Maat
setup-step-mailboxes = Postilaatikot
setup-step-details = Omat tietosi
setup-step-ai = Paikallinen tekoäly
setup-step-found = Etsi yrityksiä (valinnainen)
language-menu = Kieli
language-machine-short = konekäännös
language-machine-note = Tämä kieli on konekäännetty, eikä äidinkielinen puhuja ole vielä tarkistanut sitä.
countries-title = Missä sinulla on tilejä tai sopimuksia?
countries-intro = Ensin maa, jossa asut, sitten jokainen maa, jossa asioit, jossa sinulla on tili tai jossa olet aiemmin asunut.
country-add = Lisää maa …
country-home = kotimaa
directory-title = Yrityshakemisto
directory-none = Ei ladattu vielä. Datenanfragen.de julkaisee noin 3 000 yrityksen osoitteet tietosuojapyyntöjä varten, vapaasti uudelleenkäytettävinä (CC0), noin 2 Mt. Myöhemmin siitä hakeminen ei kerro mitään millekään palvelimelle.
directory-have-undated = { $count } yritystä maillesi (yhteensä { $total }).
directory-download = Lataa hakemisto
directory-have = { $count } yritystä maillesi (yhteensä { $total }), tilanne { $date }.
directory-local-note = Hakemisto pysyy tällä tietokoneella. Siitä hakeminen ei kerro millekään palvelimelle, mitä yrityksiä katsot.
mailboxes-title = Postilaatikkosi
mailboxes-intro = Lisää jokainen postilaatikko, jonka olet antanut yrityksille, myös vanhat. Vastaukset tulevat sinne, mistä kirjoitit.
mailboxes-reads-only = Setaright lukee vain vastauksia pyyntöihisi eikä muuta mitään: mitään ei poisteta, siirretä eikä merkitä luetuksi.
mailbox-add = Lisää postilaatikko
mailbox-email = Sähköpostiosoite
mailbox-password = Salasana tai sovellussalasana
mailbox-password-note = Tallennetaan tämän tietokoneen salasanavarastoon, ei koskaan tiedostoon.
mailbox-connect = Yhdistä ja tarkista
mailbox-hand-only = Ei yhteyttä: lähetän kirjeet omasta sähköpostiohjelmastani
mailbox-checked = Yhdistetty. Lukeminen ja lähettäminen toimivat; postilaatikossa ei muutettu mitään.
mailbox-remove = Poista
mailbox-none = Ei vielä postilaatikkoa.
mailbox-not-email = “{ $email }” ei ole sähköpostiosoite.
mailbox-email-first = Kirjoita ensin postilaatikon sähköpostiosoite yllä olevaan kenttään ja napsauta sitten uudelleen.
mailbox-exists = { $email } on jo olemassa.
mailbox-needs-name = Kirjoita ensin nimesi kohtaan “Omat tietosi”; se on jokaisen kirjeen lähettäjä.
how-password = salasana
how-browser = kirjautuminen selaimessa
how-hand-only = ei yhteyttä: kirjeet luovutetaan sähköpostiohjelmallesi
details-title = Mistä yritykset voivat tunnistaa sinut?
details-intro = Yritykset hakevat tietojaan näillä tiedoilla. Unohtunut vanha sähköpostiosoite voi olla avain koko asiakastiliin. Tallennetaan vain tänne; kirjeeseen tulee vain se, minkä valitset.
kind-name = Nimet
kind-email = Sähköpostiosoitteet
kind-address = Postiosoitteet
kind-phone = Puhelinnumerot
kind-birthdate = Syntymäaika
detail-add = Lisää
detail-note = Huomautus (valinnainen)
detail-remove = Poista
ai-title = Miten vastaukset merkitään?
ai-on-desc = Kiinteät säännöt tunnistavat selvät lauseet. Muiden osalta tällä tietokoneella toimiva kielimalli lukee vastauksen ja ehdottaa merkintää sekä lauseen, johon se perustuu. Malli (3–5 Gt) pysyy tällä tietokoneella ja on käynnissä vain vastausta lukiessaan; mikään ei poistu tietokoneelta.
ai-off-desc = Selvät lauseet tunnistetaan; kaikki muu tulee sinulle luettavaksi ja merkittäväksi. Ei ladattavaa.
setup-back = Takaisin
setup-next = Seuraava
setup-finish = Viimeistele asennus
setup-later = Voit muuttaa kaiken myöhemmin kohdassa Asetukset.

## New request.
new-title = Uusi pyyntö
new-intro = Kenelle haluat kirjoittaa?
search-company = Hae yritystä tai tuotemerkkiä
search-none = Yritystä ei löytynyt. Kokeile toista nimeä tai näytä myös muiden maiden yritykset.
search-hint = Haku kohdistuu vain tämän tietokoneen hakemistoon, maillesi.
want-title = Mitä haluat?
want-access = Kertokaa, mitä teillä on
want-access-desc = Mitä tietoja minusta on, mistä ne ovat peräisin ja mihin niitä käytetään? (tietosuoja-asetuksen 15 artikla)
want-erasure = Poistakaa tietoni
want-erasure-desc = Poistakaa tietoni. (tietosuoja-asetuksen 17 artikla)
draft-button = Kirjoita pyyntö
no-email-in-record = Tällä yrityksellä ei ole luettelossa sähköposti- eikä postiosoitetta; Setaright ei voi kirjoittaa sille.
need-mailbox = Lisää ensin postilaatikko (Asetukset), jotta kirjeellä on lähettäjä.
send-from = Lähetä osoitteesta
send-from-note = Kirje lähtee tästä postilaatikosta, ja vastaus tulee takaisin sinne. Paras on postilaatikko, jonka osoitteella yritys tuntee sinut.

## One request.
history-title = Historia
history-sent = { $kind } lähetetty
history-reply = Vastaus: { $label }
history-due = Määräaika
history-today = Tänään
how-computed = Näin se laskettiin

## Companies.
companies-title = Yritykset
companies-count = { $count } yritystä tämän tietokoneen hakemistossa.
update-check = Etsi uutta versiota
update-current = Sinulla on uusin versio. Mitään ei ladattu.
update-new = Uusi versio { $date }: { $added } uutta, { $changed } muutettua, { $removed } poistettua.
update-apply = Ota uusi versio käyttöön
update-applied = Hakemisto päivitetty. Omat korjauksesi säilytettiin.

## Finding companies in your mailboxes (optional).
found-title = Etsi yrityksiä postilaatikoistasi
found-intro = Setaright voi selvittää, mitkä hakemiston yritykset ovat kirjoittaneet sinulle. Luetaan vain jokaisen saapuneet-kansiossa olevan viestin lähettäjä ja päivämäärä: ei aihetta, ei tekstiä, ei liitteitä. Mitään ei muuteta, ja tulos pysyy tällä tietokoneella, kunnes poistat sen.
found-scan = Lue lähettäjät ja päivämäärät
found-scan-again = Lue uudelleen
found-scanning = Luetaan lähettäjiä …
found-summary = { $date } luettiin { $messages ->
        [one] yhden viestin
       *[other] { $messages } viestin
    } lähettäjä ja päivämäärä { $mailboxes ->
        [one] yhdessä postilaatikossa
       *[other] { $mailboxes } postilaatikossa
    }. { $companies ->
        [0] Mikään hakemiston yritys ei ole niiden joukossa.
        [one] Niiden joukossa on yksi hakemiston yritys.
       *[other] Niiden joukossa on { $companies } hakemiston yritystä.
    }
found-col-company = Yritys
found-col-wrote-to = Kirjoitti osoitteeseen
found-col-last = Viimeisin viesti
found-already = Pyyntö on olemassa
found-no-email = Ei sähköpostiosoitetta tiedossa
found-more = … näytä lisää
found-not-preticked = Mitään ei ole valittu valmiiksi: sinä päätät, mille yritykselle pyyntö lähetetään.
found-nothing-sent-title = Mitään ei lähetetä tässä.
found-nothing-sent = Mitään ei lähetetä vielä. Tarkistat jokaisen pyynnön ennen lähetystä.
found-draft-button = Luo luonnokset
found-none-ticked = Valitse vähintään yksi yritys.
found-not-in-result = “{ $slug }” ei ole tuloksessa.
found-drafted = { $count ->
        [0] Luonnoksia ei luotu.
        [one] Yksi luonnos luotu.
       *[other] { $count } luonnosta luotu.
    } Mitään ei lähetetty; luonnokset ovat yleiskatsauksessa.
found-skipped-no-email = Ei sähköposti- eikä postiosoitetta luettelossa, joten ei luonnosta: { $names }
found-skipped-already = Jo kysytty, joten ei luonnosta: { $names }
found-clear = Poista tulos
found-cleared = Tulos poistettu.
found-empty = Hakemiston yrityksiä ei löytynyt.
found-need-mailbox = Tämä vaatii postilaatikon, jossa on yhteys. Setaright ei voi lukea postilaatikoita ilman sitä.
found-need-directory = Lataa ensin yrityshakemisto (vaihe “Maat” tai kohdassa “Yritykset”).

## Settings.
settings-title = Asetukset
settings-language = Kieli
settings-countries = Maat
settings-ai = Vastausten merkitseminen
settings-mail-check = Uudet postit
settings-updates = Päivitykset
update-this-version = Tämä on Setaright { $version }.
update-check-now = Tarkista nyt
setting-update-check-on-request = Vain kun napsautan ”Tarkista nyt”
setting-update-check-weekly = Kerran viikossa, kun sovellus avataan
update-privacy = Setaright kysyy GitHubilta vain uusimman version numeron. Sinusta tai pyynnöistäsi ei lähetetä mitään, eikä mitään ladata tai asenneta itsestään.
update-newest = Sinulla on uusin versio ({ $version }).
update-available = Versio { $version } on julkaistu (sinulla on { $current }). Lataa se GitHubista ja asenna tämän tilalle; pyyntösi ja asetuksesi pysyvät tällä tietokoneella.
update-open-page = Avaa lataussivu
update-failed = GitHub ei vastannut. Tarkista internetyhteys ja yritä uudelleen.
settings-saved = Tallennettu.

## How a deadline was worked out, by rule.
rule-one_month_from_receipt = Yksi kuukausi pyynnön saapumispäivästä (tietosuoja-asetuksen 12 artiklan 3 kohta).
rule-moved_to_next_working_day = Viimeinen päivä osui viikonloppuun tai pyhäpäivään, joten se siirtyy seuraavaan arkipäivään.
rule-unconfirmed_replies_ignored = Vastauksia, joita et ole vahvistanut, ei lasketa.
rule-acknowledgement_does_not_move_the_date = Vastaanottokuittaus ei siirrä päivämäärää.
rule-closed_by_reply = Vahvistamasi vastaus sulkee pyynnön.
rule-overdue = Viimeinen päivä on mennyt ilman pyynnön sulkevaa vastausta.
rule-extension_notice_within_first_month_three_months_total = Yritys vaati lisäaikaa ensimmäisen kuukauden aikana: yhteensä kolme kuukautta.
rule-extension_notice_after_first_month_not_applied = Yritys vaati lisäaikaa ensimmäisen kuukauden päätyttyä; sitä ei sovelleta.
rule-extension_reasons_not_checked = Sitä, kestävätkö lisäajan perustelut, ei tarkisteta.
rule-id_requested_period_not_running = Yritys pyysi todisteen henkilöllisyydestäsi; päiviä ei lasketa, ennen kuin toimitat sen.
rule-id_requested_new_month_from_proof = Kokonainen uusi kuukausi lasketaan siitä päivästä, jona toimitit todisteen henkilöllisyydestäsi.
rule-id_request_effect_on_period_is_unsettled = Se, miten henkilöllisyyspyyntö vaikuttaa määräaikaan, ei ole lainsäädännössä selvä; Setaright noudattaa varovaista tulkintaa.
rule-clarification_waiting_for_your_answer = Yritys odottaa vastaustasi. Näytetty määräaika olettaa, että aika kuluu edelleen; ei ole selvää, keskeyttääkö vastakysymys sen.
rule-clarification_date_shown_both_ways = Lainsäädännössä ei ole selvää, keskeyttikö vastakysymys määräajan kulumisen, joten molemmat päivämäärät näytetään: ensimmäinen, jos aika kului koko ajan, toinen, jos se oli keskeytettynä siihen asti, kun vastasit. Pyyntö katsotaan myöhästyneeksi vasta myöhemmän päivämäärän jälkeen.
history-due-paused = Määräaika, jos aika keskeytyi
rule-clarification_requested_effect_on_period_not_modelled = Vastakysymys voi vaikuttaa määräaikaan; Setaright ei laske sitä.

## Texts the engine reports as fixed kinds (A0c)

note-webform = Tietueen mukaan yritys ottaa pyyntöjä vastaan verkkolomakkeellaan.
note-webform-at = Tietueen mukaan yritys ottaa pyyntöjä vastaan verkkolomakkeellaan: { $url }
note-other-medium = Tietueen mukaan yritys haluaa pyynnöt muulla tavalla kuin sähköpostilla: { $medium }.
medium-letter = kirjeenä
medium-fax = faksilla
note-id-document = Tietueen mukaan tämä yritys pyytää henkilöllisyystodistusta jokaisen pyynnön yhteydessä.
note-wants = Tietueessa luetellaan, mitä yritys tarvitsee tunnistaakseen sinut: { $list }.
note-optional = { $item } (valinnainen)
note-special-text = Tietueessa mainitaan Datenanfragen.de-hankkeen erityinen pyyntöteksti ({ $names }). Setaright ei ole sitä tekstiä; kirje on yleinen, tietosuoja-asetukseen viittaava.
note-comment = Tietueen huomautus: { $comment }
note-scraped = Tietueen laatu: koneen keräämä, ihmisen tarkistamaton.
note-imported = Tietueen laatu: otettu toisesta aineistosta.
note-from-list = Luettelosta: { $source }. Setaright ei ole tarkistanut.

address-from-directory = yrityshakemisto, tietue “{ $slug }”
address-from-directory-source = yrityshakemisto, tietue “{ $slug }” ({ $source })
address-from-typed = sinun kirjoittamasi
address-from-request = osoite, johon pyyntö lähetettiin
address-from-reply = vastauksen nro { $number } lähettäjä

text-built-in = Sisäänrakennettu teksti, { $kind }, { $language }
text-own = Oma tekstisi, { $kind }, { $language }
text-edited = { $name }, sinun muuttamasi
letter-language-de = saksa
letter-language-en = englanti
letter-language-cs = tšekki
letter-language-el = kreikka
letter-language-es = espanja
letter-language-fr = ranska
letter-language-hr = kroatia
letter-language-it = italia
letter-language-nl = hollanti
letter-language-pt = portugali
letter-language-ro = romania
letter-language-sv = ruotsi

mail-problem-unreachable = Palvelimeen ei saatu yhteyttä. Ovatko palvelimen nimi ja portti oikein, ja onko tietokone verkossa?
mail-problem-tls = Salattua yhteyttä ei saatu muodostettua.
mail-problem-login = Palveluntarjoaja hylkäsi kirjautumisen: väärä salasana, IMAP pois päältä tai sovellussalasana tarvitaan.
mail-problem-sending = Lukeminen toimii, mutta lähetyspalvelin hylkäsi kirjautumisen.
mail-problem-no-password = Tälle postilaatikolle ei ole salasanaa salasanavarastossa. Poista postilaatikko ja lisää se uudelleen.
mail-problem-no-store = Tällä tietokoneella ei ole salasanavarastoa (Linuxissa esimerkiksi GNOME Keyring tai KWallet). Ilman sitä Setaright ei voi tallentaa eikä lukea salasanaa tai kirjautumisavainta.
mail-problem-other = Postilaatikon tarkistus epäonnistui.
mail-problem-detail = Tekninen tieto: { $detail }
provider-unknown = Setaright ei tunne tämän palveluntarjoajan palvelinnimiä. Kirjoita ne kohtaan “IMAP / SMTP”.

provider-hint-gmx = Ota ensin POP3/IMAP-käyttö käyttöön GMX:n asetuksissa. GMX kytkee sen pois, jos sitä ei käytetä pitkään aikaan.
provider-hint-webde = Ota ensin POP3/IMAP-käyttö käyttöön WEB.DE:n asetuksissa. WEB.DE kytkee sen pois, jos sitä ei käytetä pitkään aikaan.
provider-hint-gmail = IMAP on aina päällä. Salasanalla kirjautuminen vaatii kaksivaiheisen vahvistuksen ja sovellussalasanan; Google ei suosittele sovellussalasanoja.
provider-hint-icloud = Luo Apple-tilillesi sovelluskohtainen salasana ja käytä sitä tässä.
provider-hint-t-online = Sähköpostiohjelmat tarvitsevat erillisen salasanan “Passwort für E-Mail-Programme”, joka asetetaan Telekomin asiakaskeskuksessa.
provider-hint-mailbox = Käyttäjätunnus on pääosoite. Kaksivaiheisessa kirjautumisessa tarvitaan sovellussalasana.
provider-hint-posteo = Käyttäjätunnus on koko Posteo-osoite. Luo sovellussalasana ja käytä sitä molemmille palvelimille.
provider-hint-microsoft = Microsoft ei enää hyväksy salasanoja sähköpostiohjelmilta (16. syyskuuta 2024 alkaen). Käytä kohtaa “Kirjaudu selaimessa”: kirjaudut Microsoftin omalla sivulla. Ota ensin Outlook.comissa käyttöön Asetukset, Sähköposti, Edelleenlähetys ja IMAP, “Salli laitteiden ja sovellusten käyttää IMAPia”.
provider-hint-yahoo = Luo sovellussalasana Yahoo- tai AOL-tilisi tietoturva-asetuksissa ja käytä sitä tässä.
provider-hint-orange = Kuulemma: ota POP/IMAP-käyttö käyttöön tilin tietoturva-asetuksissa (voi vaatia kotona Livebox-verkon) ja luo salasana kolmannen osapuolen sähköpostiohjelmille.
provider-hint-libero = Kaksivaiheisessa kirjautumisessa Libero tarvitsee sovelluskohtaisen salasanan (“Password Sicura specifica per app”). Kuulemma IMAP voi olla rajoitettu ilmaisilla tileillä.
provider-hint-wp = Kuulemma: ota IMAP käyttöön kohdassa Opcje > IMAP/POP; kaksivaiheisessa kirjautumisessa käytä sähköpostiohjelmien salasanaa.
provider-hint-onet = Kuulemma: ota IMAP käyttöön kohdassa Ustawienia > Konto; kaksivaiheisessa kirjautumisessa käytä sovellussalasanaa.
provider-hint-interia = Kuulemma: aseta “korzystam z programu pocztowego” arvoon TAK. Kaksivaiheinen kirjautuminen estää kuulemma sähköpostiohjelmat kokonaan.
provider-hint-seznam = Kaksivaiheisessa kirjautumisessa Seznam tarvitsee erillisen käyttösalasanan sähköpostiohjelmille. Selainkirjautuminen on Seznamissa olemassa, mutta ei vielä Setaright-ohjelmassa.
provider-hint-tuta = Tuta ei päästä yhtään sähköpostiohjelmaa postilaatikkoon. Valitse “Ei yhteyttä”: Setaright valmistelee jokaisen kirjeen ja lähetät sen Tutasta.
provider-hint-proton = Proton päästää sähköpostiohjelmat sisään vain Proton Bridgen kautta maksullisilla tilauksilla. Ilman sitä valitse “Ei yhteyttä”.

## What the engine refuses, in your words (A0c).
problem-other = Se ei onnistunut.
problem-detail-not-yours = Tämä tieto ei ole sinun omasi, tai se on joka tapauksessa jokaisessa kirjeessä.
problem-already-sent = Tämä kirje on jo lähetetty, eikä sitä voi muuttaa.
problem-saved-for-mail-program = Tämä kirje tallennettiin sähköpostiohjelmaasi varten, eikä sitä voi enää muuttaa. Tee uusi luonnos.
problem-details-requests-only = Tietoja voi valita vain tarkastus- ja poistopyyntöihin.
problem-draft-edited = Tämä kirje ei enää vastaa tekstiään: sitä on muokattu, tai teksti tai tietosi ovat muuttuneet sen jälkeen. Tee uusi luonnos valitaksesi tiedot.
problem-answer-gap = Kirjeessä on yhä merkitty aukko. Kirjoita vastauksesi ensin siihen; sitten kirjeen voi lähettää.
problem-no-details-place = Omassa kirjeen tekstissäsi ei ole paikkaa lisätiedoille. Kirjoita { "{{details}}" } omalle rivilleen sinne, mihin ne kuuluvat.
problem-letter-needs-name = Kirje tarvitsee nimesi. Lisää se kohdassa “Omat tietosi”.
problem-letter-needs-address = Kirje tarvitsee postiosoitteesi. Lisää se kohdassa “Omat tietosi”.
problem-letter-needs-company = Kirje tarvitsee yrityksen nimen.
problem-empty = Kirjoita ensin jotakin.
problem-detail-kind = Setaright ei tunne tällaista tietoa.
problem-not-email = “{ $value }” ei ole sähköpostiosoite.
problem-detail-exists = “{ $value }” on jo olemassa.
problem-directory-empty = Yrityshakemisto on tyhjä. Lataa se kohdassa “Yritykset”.
problem-record-no-email = Luettelossa ei ole sähköposti- eikä postiosoitetta yritykselle { $company }; Setaright ei voi kirjoittaa sille. Mitään ei laadittu.
problem-publisher-http = Datenanfragen.de vastasi virheellä HTTP { $code }. Mitään ei muutettu.
problem-directory-shrank = Uudessa versiossa on vain { $new } yritystä, kun nyt niitä on { $now }. Se vaikuttaa rikkinäiseltä, joten mitään ei muutettu.
problem-directory-unreadable = Julkaistua hakemistoa ei voitu lukea. Mitään ei muutettu.
problem-not-overdue = Tämä pyyntö ei ole vielä myöhässä. Muistutus tarjotaan, kun määräaika on päättynyt.
problem-no-connection = Postilaatikolla { $account } ei ole yhteyttä; Setaright ei voi lähettää siitä. Lähetä kirje omasta sähköpostiohjelmastasi.
directory-problem = Hakemistoa ei voitu ladata. Onko tietokone verkossa?

## Local AI in the app (A6).
ai-read = { $count ->
        [one] Paikallinen tekoäly luki yhden vastauksen, jonka kiinteät säännöt jättivät auki.
       *[other] Paikallinen tekoäly luki { $count } vastausta, jotka kiinteät säännöt jättivät auki.
    } Sen ehdotuksilla on merkitystä vasta, kun hyväksyt ne.
ai-no-model = Paikallinen tekoäly on päällä, mutta mallia ei ole otettu käyttöön (Asetukset). Se, minkä kiinteät säännöt jättävät auki, odottaa sinua ilman ehdotusta.
ai-not-started = Paikallista tekoälyä ei voitu käynnistää. Se, minkä kiinteät säännöt jättävät auki, odottaa sinua ilman ehdotusta.
ai-model-ready = Malli: { $file } ({ $size } Gt), tällä tietokoneella. Se käynnistetään vain, kun vastaus tarvitsee sitä, ja pysäytetään sen jälkeen.
ai-model-missing = Mallia ei ole vielä otettu käyttöön. Lataa malli yhdellä napsautuksella tai kirjoita mallitiedoston (.gguf) polku.
ai-no-runner = llama.cpp-ohjelmaa (“llama-server”) ei löytynyt tältä tietokoneelta.
ai-engine-packed = Tekoälyohjelma: llama.cpp { $version }, sovelluksen mukana.
ai-engine-other = Tekoälyohjelma: llama.cpp { $version }, sijainnista { $path }.
ai-model-no-file = Polussa { $path } ei ole tiedostoa.
ai-model-path = Mallitiedosto (.gguf)
ai-model-save = Tallenna

## Record notes next to a letter (A9).
letter-record-notes = Mitä yrityshakemisto kertoo
letter-record-notes-hint = Vain tiedoksesi: Setaright ei muuta kirjettä sen perusteella.

## Server settings from Thunderbird's database (M6).
mailbox-checked-ispdb = Yhdistetty. Lukeminen ja lähettäminen toimivat; postilaatikossa ei muutettu mitään. Palvelinasetukset tulevat Thunderbirdin tietokannasta ({ $provider }); äskeinen kirjautuminen vahvisti ne.
mailbox-ispdb-unchecked = Palvelinasetukset tulevat Thunderbirdin tietokannasta ({ $provider }), eikä Setaright ole tarkistanut niitä. Voit kirjoittaa muut kohtaan “IMAP / SMTP”.

## Browser sign-in in the app (M1).
signin-button = Kirjaudu selaimessa
signin-microsoft = Kirjaudu Outlook.com / Hotmail -tilillä
signin-google = Kirjaudu Gmail-tilillä
signin-no-address = Palveluntarjoaja ei kertonut, millä osoitteella kirjauduit. Mitään ei tallennettu. Kirjoita osoite yllä olevaan kenttään ja kirjaudu uudelleen.
signin-other-address = Kirjauduit osoitteella { $signed }, mutta kentässä on { $typed }. Mitään ei tallennettu. Tyhjennä kenttä tai kirjoita osoite, jolla kirjauduit.
signin-waiting = Odotetaan kirjautumista selaimessa …
signin-note = Outlook.comille, Hotmailille, Livelle ja Gmailille: kirjaudut palveluntarjoajan omalla sivulla. Setaright ei koskaan näe salasanaasi; salasanavarastossa on vain kirjautumisavain, jonka voit milloin tahansa peruuttaa palveluntarjoajalla.
signin-not-offered = Setaright ei tarjoa selainkirjautumista osoitteelle { $email }. Käytä salasanaa tai sovellussalasanaa.
signin-not-registered = Kirjautuminen palvelulla { $provider } tulee käyttöön, kun Setaright on rekisteröity siellä sovellukseksi. Valitse siihen asti “Ei yhteyttä” ja lähetä kirjeet omasta sähköpostiohjelmastasi.
signin-failed = Selainkirjautuminen ei onnistunut. Mitään ei tallennettu.
signin-no-refresh = Palveluntarjoaja ei antanut pysyvää kirjautumisavainta. Mitään ei tallennettu.
mailbox-signed-in = Kirjauduttu ({ $provider }). Lukeminen ja lähettäminen toimivat; postilaatikossa ei muutettu mitään. Setaright ei koskaan nähnyt salasanaasi.
problem-signin-timeout = Selainkirjautumista ei saatu valmiiksi 5 minuutissa. Mitään ei tallennettu.
problem-signin-mismatch = Selaimen vastaus ei kuulunut tähän kirjautumiseen. Mitään ei tallennettu.
problem-signin-refused = Palveluntarjoaja hylkäsi kirjautumisen ({ $code }). Mitään ei tallennettu.

## Downloading the model, only on a click (A6).
ai-download = Lataa malli: { $name } ({ $size } Gt)
ai-download-licence = Gemma 4, Google DeepMind, Apache License 2.0. Se ladataan vain, kun napsautat, suoraan Hugging Facesta, ja tarkistetaan ennen käyttöä. Hugging Face näkee vain tämän tietokoneen osoitteen.
ai-download-progress = { $done } / { $total } Gt ladattu
ai-download-cancel = Pysäytä
ai-download-cancelled = Pysäytetty. Seuraava napsautus jatkaa siitä, mihin jäätiin.
ai-download-done = Malli ladattu ja tarkistettu. Paikallinen tekoäly on valmis.
ai-download-failed = Mallia ei voitu ladata.
ai-download-running = Mallia ladataan jo.
ai-model-delete = Poista mallitiedosto ({ $size } Gt)
ai-model-deleted = Mallitiedosto poistettu.

## Changing a letter yourself.
letter-edit = Muuta tekstiä
letter-edit-save = Tallenna muutokset
letter-edit-cancel = Peruuta
letter-edit-note = Muutat vain tätä yhtä kirjettä; sisäänrakennettu teksti pysyy ennallaan. Sen jälkeen luet koko kirjeen uudelleen, ennen kuin se voidaan lähettää.
letter-edit-subject = Aihe
letter-edited = Kirjettä muutettu. Lue se kokonaan uudelleen.
problem-subject-empty = Kirje tarvitsee aiheen.
problem-body-empty = Kirje tarvitsee tekstin aiheen alle.
problem-placeholder = Kirjeessä on yhä paikkamerkkejä, joissa on {"{{"}. Kirjoita tiedot auki.
problem-too-long = Kirje on liian pitkä.

## Your own letter texts.
settings-letter-texts = Kirjeiden tekstit
own-texts-intro = Voit korvata jokaisen sisäänrakennetun kirjeen tekstin omallasi. Sitä käytetään kaikissa uusissa kirjeissä tästä lajista; jo laaditut kirjeet pysyvät ennallaan. Setaright täyttää paikkamerkit, kun se laatii kirjeen.
own-text-tag = oma teksti
built-in-text-tag = sisäänrakennettu
own-text-edit = Muokkaa
own-text-placeholders = Paikkamerkit, jotka tämä kirje voi täyttää:
own-text-save = Tallenna omaksi tekstikseni
own-text-reset-button = Käytä sisäänrakennettua tekstiä uudelleen
own-text-saved = Oma teksti tallennettu. Uudet tämän lajin kirjeet käyttävät sitä.
own-text-reset = Sisäänrakennettua tekstiä käytetään taas.
own-text-note-name = Huomaa: teksti ei käytä paikkamerkkiä {"{{name}}"}, joten siinä ei kerrota, kuka olet.
own-text-note-details = Huomaa: teksti ei käytä paikkamerkkiä {"{{details}}"}; tietoja, jotka valitset kirjeeseen (esimerkiksi vanha sähköpostiosoite), ei voida liittää.
own-text-note-request-date = Huomaa: muistutus ei käytä paikkamerkkiä {"{{request_date}}"}, joten siinä ei kerrota, mitä pyyntöä se tarkoittaa.
problem-unclosed = Tekstissä on {"{{"} ilman päättävää {"}}"}.
problem-unknown-placeholder = { $name } ei ole paikkamerkki, jonka tämä kirje voi täyttää.
check-mail-running = Postilaatikoita luetaan juuri nyt. Yritä hetken kuluttua uudelleen.

## Encryption and recovery key.
recovery-title = Palautusavaimesi
recovery-intro = Setaright-tietosi on salattu. Avain säilytetään tämän tietokoneen salasanavarastossa; mitään ei tarvitse kirjoittaa. Kirjoita nämä 24 sanaa paperille ja säilytä ne turvassa: vain niillä tietosi voi avata uudelleen, jos salasanavarasto katoaa tai siirryt toiselle tietokoneelle.
recovery-warning = Ilman salasanavarastoa ja ilman näitä sanoja tietojasi ei voi enää lukea. Kukaan ei voi silloin palauttaa niitä, emme mekään. Kirjeidesi ja vastaustesi alkuperäiset pysyvät postilaatikossasi.
recovery-confirm-check = Olen kirjoittanut 24 sanaa muistiin.
recovery-continue = Jatka
restore-title = Avaa tietosi
restore-intro = Tietosi on salattu, mutta avain ei ole tämän tietokoneen salasanavarastossa, esimerkiksi siirryttäessä toiselle tietokoneelle. Kirjoita 24 sanaasi välilyönneillä erotettuina.
restore-button = Avaa
restore-done = Avattu. Avain on taas tämän tietokoneen salasanavarastossa.
problem-recovery-invalid = Nämä eivät ole 24 kelvollista palautussanaa. Tarkista jokainen sana.
problem-recovery-wrong = Nämä sanat eivät avaa näitä tietoja. Kuuluvatko ne toiseen asennukseen?

## Deleting stored replies.
reply-delete = Poista tämä vastaus
reply-delete-confirm = Poistetaanko? Setaright unohtaa tämän vastauksen ja sen merkinnän. Alkuperäinen pysyy postilaatikossasi.
reply-delete-yes = Kyllä, poista
reply-delete-no = Peruuta
reply-deleted = Vastaus poistettu. Alkuperäinen on yhä postilaatikossasi.
settings-stored-replies = Tallennetut vastaukset
replies-delete-all = Poista kaikki tallennetut vastaukset
replies-delete-all-confirm = Poistetaanko kaikki? Setaright unohtaa jokaisen vastauksen ja sen merkinnän; pyyntösi, kirjeesi ja määräaikasi säilyvät. Alkuperäiset pysyvät postilaatikoissasi.
replies-deleted-all = { $count ->
        [0] Vastauksia ei ollut tallennettu.
        [one] Yksi vastaus poistettu.
       *[other] { $count } vastausta poistettu.
    } Alkuperäiset ovat yhä postilaatikoissasi.
replies-keep-note = Setaright ei poista mitään itsestään. Vastaukset pysyvät tallennettuina, kunnes poistat ne.
search-all-countries = Näytä myös muiden maiden yritykset

## Two more fixed labels (L3, 12 Nov 2026).
label-undeliverable = Ei toimitettu
label-undeliverable-desc = Sähköpostipalvelin ilmoittaa, ettei pyyntöä voitu toimittaa perille. Yritys ei ehkä koskaan saanut sitä.
label-portal_requested = Ohjaa lomakkeelle tai portaaliin
label-portal_requested-desc = Yritys pyytää tekemään pyynnön verkkolomakkeella, portaalissa tai toista kanavaa pitkin.
rule-undeliverable_period_not_running = Pyyntöä ei toimitettu perille: määräaika ei kulje, ennen kuin lähetät sen uudelleen.
rule-portal_requested_does_not_move_the_date = Lomakkeelle tai portaaliin ohjaaminen ei muuta määräaikaa.
status-undeliverable = Ei toimitettu
extra-title = Lisää yritysluetteloita
extra-intro = Muiden maiden tietosuoja-yhteystietojen luetteloita julkisista lähteistä. Luettelo ladataan vasta, kun napsautat, suoraan sieltä, missä se on julkaistu, ja se säilytetään tällä tietokoneella. Setaright ei ole tarkistanut sen tietoja; jos pääluettelossa on yritys, käytetään sen tietoa.
extra-cnil-name = Ranska: organisaatiot, joilla on tietosuojavastaava (CNIL)
extra-cnil-about = Noin 34 MB. Vain toiminnon osoitteet, kuten dpo@, säilytetään; osoitteet, jotka voivat nimetä henkilön, ja puhelinnumerot jätetään pois.
extra-mddr-name = Alankomaat: My Data Done Right
extra-mddr-about = Noin 2 MB, haetaan pieninä osina. Osittain vanhentunut.
extra-load = Lataa
extra-reload = Lataa uudelleen
extra-remove = Poista
extra-loading = Ladataan … tämä voi kestää minuutin.
extra-have = Organisaatioita: { $count }. Lähde: { $source }
extra-loaded = Valmis. Käyttöön otettuja organisaatioita: { $count }.
extra-removed = Luettelo poistettiin tältä tietokoneelta.
notices-title = Avoimen lähdekoodin tiedot
notices-intro = Setaright on tehty avoimen lähdekoodin ohjelmistoilla ja käyttää avointa dataa. Tässä niiden nimet ja lisenssit.
notices-show = Näytä
rule-three_months_dsg_ekd = Kolme kuukautta pyynnön saapumispäivästä (§ 16 kohta 3 DSG-EKD, kirkon tietosuojalaki).
rule-extension_not_applied_dsg_ekd = Kirkon lain mukaista lisäaikaa ei lasketa: päivämäärä pysyy ennallaan.
extra-maybe-newer = data.gouv.fr päivittää tämän luettelon joka kuukausi; uudempi versio voi olla saatavilla. Lataa se uudelleen.
about-title = Tietoja Setarightista
about-free = Setaright on ilmainen ja avointa lähdekoodia. Jos siitä on sinulle apua, voit tukea sen kehitystä.
about-support = Tue projektia

## Redesigned screens.
nav-home = Etusivu
ask-company = + Kysy yritykseltä
ask-by-name = Hae yritystä nimellä
ask-title = Kysy yritykseltä
ask-intro = Hae nimellä, tai
back-home = ← Etusivu
choose-address = Valitse osoite
connect-title = Millä yrityksillä on tietojasi?
connect-intro = Yhdistä sähköpostilaatikko, jota käytät ostoksiin ja tileihin. Setaright näyttää yritykset, jotka kirjoittavat sinulle. Sinä päätät, kuka saa pyynnön.
connect-privacy = Viesteistä luetaan vain lähettäjä ja päivämäärä, ei koskaan tekstiä. Kaikki pysyy tällä tietokoneella. Outlook.comissa ja Gmailissa kirjaudut niiden omalla sivulla; Setaright ei koskaan näe salasanaasi.
connect-skip = Ohita: valitsen yritykset nimellä
country-home-question = Missä asut?
country-others = Muut maat, joissa teet ostoksia tai sinulla on tilejä
find-in-mailbox = valitse postilaatikkosi yrityksistä
found-heading = Sinulle kirjoittavat yritykset: { $count }
found-scanning-note = Vain lähettäjät ja päivämäärät. Tämä kestää noin minuutin.
found-show-all = Näytä vielä { $count }
found-tick = Rastita ne, joilta haluat kysyä. Mitään ei lähetetä vielä.
found-wrote = viimeksi { $date } · viestejä: { $count }
goes-to = Menee osoitteeseen { $address }
helper-title = Vastausapu
helper-use = Käytä vastausapua
helper-settings-intro = Vastausapu lukee yritysten vastaukset tällä tietokoneella ja ehdottaa, mitä ne tarkoittavat. Sinä vahvistat aina. Mikään sähköposti ei lähde tältä tietokoneelta.
helper-offer-title = Ensimmäinen vastauksesi on tullut
helper-offer-text = Vastausapu voi lukea yritysten vastaukset ja kertoa, mitä ne tarkoittavat. Se toimii tällä tietokoneella, joten mikään sähköposti ei lähde. Noin 3 Gt:n lataus.
helper-by-hand = Lajittelen itse
helper-download = Lataa vastausapu
helper-downloading = Vastausapua ladataan …
home-empty-title = Ei vielä pyyntöjä
home-empty-intro = Etsi yritykset, jotka kirjoittavat sinulle, tai kysy yritykseltä nimellä.
home-tab-all = Kaikki
home-tab-needs = Odottaa sinua
home-tab-wait = Odottaa
home-tab-done = Valmiit
later = Myöhemmin
letter-included = Mitä mukaan tulee
looks-like = Tämä näyttää
something-else = Ei, se on jotain muuta
what-does-it-say = Mitä vastaus sanoo?
mailbox-other = Muu postilaatikko (Elisa, Telia …)
no-email-has-post = Sähköpostiosoitetta ei ole tiedossa. Kirjoita osoite tai lähetä kirje postitse.
no-reply-warning = Tämä näyttää no-reply-osoitteelta. Kukaan ei ehkä lue, mitä sinne lähetät.
prepare-requests = Valmistele pyynnöt: { $count }
privacy-policy-tip = Vinkki: yrityksen tietosuojaseloste kertoo yleensä oikean osoitteen.
request-kept = Säilytetty luonnoksena. Löydät sen etusivulta.
request-n-of = Pyyntö { $n } / { $total }
request-skip = Ohita
search-label = Yrityksen nimi
sender-choice = { $address } · viestejä: { $count }
senders-found = Löytyi postilaatikostasi. Valitse yksi:
settings-more = Lisää
setup-step-of = Vaihe { $step } / { $steps }
typed-example = esim. tietosuoja@yritys.example
typed-label = Lähetä pyyntö tähän sähköpostiosoitteeseen
welcome-title = Ota tietosi takaisin
welcome-intro = Setaright kysyy yrityksiltä, mitä ne tietävät sinusta, tai pyytää poistamaan tiedot, ja seuraa vastauksia. Se toimii vain tällä tietokoneella.
who-title = Kuka kysyy?
who-intro = Yritykset tarvitsevat nimesi ja osoitteesi löytääkseen sinut. Kirjoitat ne kerran; ne pysyvät tällä tietokoneella.
who-name = Koko nimi
who-street = Katuosoite
who-postcode = Postinumero
who-town = Paikkakunta
who-needed = Täytä nimi, katuosoite ja paikkakunta.
who-continue = Näytä pyynnöt
who-optional = Valinnainen: auta yrityksiä löytämään sinut
who-optional-note = Nämä tulevat jokaiseen uuteen pyyntöön, jotta yritys löytää myös vanhemmat tiedot. Voit poistaa valinnan mistä tahansa pyynnöstä.
who-former = Aiempi osoite
who-former-example = esim. Vanhakatu 5, 00100 Helsinki
who-former-note = aiempi osoite
who-other = Toinen käyttämäsi sähköpostiosoite
who-other-example = esim. maija1987@hotmail.fi
write-by-post = Lähetä mieluummin kirje postitse
write-to-address = Kirjoita pyyntö tähän osoitteeseen
who-now = Nimesi ja nykyinen osoitteesi
who-save = Tallenna ja tarkista pyynnöt
who-missing = Täytä tämä kenttä.
who-email-bad = Tämä ei ole sähköpostiosoite.
who-remove = Poista
who-other-addresses = Aiemmat osoitteet
who-add-address = Lisää aiempi osoite
who-other-emails = Muut käyttämäsi sähköpostiosoitteet
who-add-email = Lisää sähköpostiosoite
home-find-button = Etsi yritykset postilaatikostani
draft-delete = Poista tämä pyyntö
draft-delete-confirm = Poista napsauttamalla uudelleen
draft-delete-note = Sitä ei koskaan lähetetty, joten yritys ei saa tietää mitään.
draft-deleted = Pyyntö poistettu.
draft-delete-sent = Lähetetty pyyntö säilyy eikä sitä voi poistaa.
address-from-directory-short = Hakemistosta { $source }
request-next-running = Yrityksellä on aikaa vastata { $date } asti. Kun vastaus tulee, Setaright näyttää sen tässä.
request-next-reply = Vastaus on tullut. Lue se ja vahvista, mitä siinä sanotaan.
request-next-overdue = Määräaika on umpeutunut ilman täyttä vastausta. Tavallinen seuraava askel on muistutus.
request-next-waiting = Yritys tarvitsee sinulta jotain ennen vastaamista. Lue sen viimeisin vastaus.
request-next-question = Yritys esitti sinulle kysymyksen. Laadi vastauksesi, kirjoita se merkittyyn kohtaan, tarkista se ja lähetä. Kunnes vastaat, Setaright ei voi tietää, kuluuko yrityksen määräaika.
request-next-closed = Tämä pyyntö on suljettu. Muuta tehtävää ei ole.
reply-to-request = Näytä pyyntö
provider-guide-title = Ennen kuin yhdistät { $provider }
provider-guide-empty = Kirjoita sähköpostiosoitteesi yllä, niin Setaright näyttää, mitä palveluntarjoajalta pitää ensin kytkeä päälle.
provider-steps-gmx =
    Kirjaudu tietokoneella palveluun gmx.net. Napsauta nimikirjaimiasi näyttävää ympyrää ja sitten ”E-Mail-Einstellungen”.
    Avaa kohdassa ”E-Mail empfangen” ”POP3/IMAP” ja kytke päälle ”POP3- und IMAP-Zugriff erlauben”.
    Kaksivaiheisella kirjautumisella: luo kohdassa ”Account verwalten”, ”Login & Sicherheit”, ”App-Passwörter” sovellussalasana ja kirjoita se alle GMX-salasanan sijaan.
    GMX kytkee pääsyn pois pitkän käyttämättömyyden jälkeen. Jos Setaright ei myöhemmin saa yhteyttä, kytke se uudelleen päälle.
provider-steps-webde =
    Kirjaudu tietokoneella palveluun web.de. Napsauta nimikirjaimiasi näyttävää ympyrää ja sitten ”E-Mail-Einstellungen”.
    Avaa kohdassa ”E-Mail empfangen” ”POP3/IMAP” ja kytke päälle ”POP3- und IMAP-Zugriff erlauben”.
    Kaksivaiheisella kirjautumisella: luo kohdassa ”Account verwalten”, ”Login & Sicherheit”, ”App-Passwörter” sovellussalasana ja kirjoita se alle WEB.DE-salasanan sijaan.
    WEB.DE kytkee pääsyn pois pitkän käyttämättömyyden jälkeen. Jos Setaright ei myöhemmin saa yhteyttä, kytke se uudelleen päälle.
provider-steps-gmail =
    Helpointa: käytä yllä olevaa Gmail-painiketta. Silloin salasanaa ei tarvita.
    Salasanaa varten: ota Google-tililläsi käyttöön kaksivaiheinen vahvistus.
    Luo sovellussalasana osoitteessa myaccount.google.com/apppasswords ja kirjoita se alle.
provider-steps-icloud =
    Kirjaudu osoitteessa account.apple.com. Kaksivaiheisen todennuksen on oltava päällä.
    Valitse kohdassa ”Sign-In and Security” ”App-Specific Passwords” ja luo salasana.
    Kirjoita tämä salasana alle, ei Apple-tilisi salasanaa.
provider-steps-mailbox =
    Napsauta mailbox.orgissa ratasta ja sitten ”Alle Einstellungen”, ”Sicherheit”, ”E-Mail-App-Passwörter”.
    Luo salasana IMAPille ja SMTP:lle ja kirjoita se alle. Kaksivaiheisella kirjautumisella se on pakollinen; muuten tavallinen salasanasi toimii myös.
provider-steps-t-online =
    Kirjaudu sisään Telekomin Kundencenter-palveluun. Avaa ”Profil verwalten”, ”Login-Daten”, ”Weitere Passwörter”.
    Aseta siellä ”Passwort für E-Mail-Programme”. Sen ei pidä olla sama kuin Telekom-kirjautumissalasanasi. Kirjoita se alle.
    Ulkomailta Telekom sallii postin lähettämisen ja vastaanottamisen vain omassa Mail-sovelluksessaan tai E-Mail Center -palvelussa, joten Setaright ei välttämättä yhdistä matkustaessasi.
provider-steps-posteo =
    Avaa Posteon verkkopostin asetukset ja sitten ”My account”, ”Password and security”.
    Luo kohdassa ”App passwords” sellainen ja vahvista Posteo-salasanallasi. Kopioi se heti: Posteo näyttää sen vain kerran.
    Kirjoita se alle. Jos ”sähköpostitilin lisäsuojaus” (additional email account protection) on päällä, tarvitset sen; muuten tavallinen Posteo-salasanasi käy myös.
provider-steps-yahoo =
    Avaa Yahoo-tilisi suojaussivu: login.yahoo.com/account/security.
    Valitse kohdassa ”External connections” ”Create app password”, anna sille nimi ja luo se.
    Kirjoita tämä salasana alle.

suggest-button = Ehdota vastauksia
suggest-intro = Vastausapu tällä tietokoneella voi ehdottaa vastauksia yrityksen kysymykseen. Valitset yhden ja voit silti muokata sitä. Mitään ei lähetetä.
suggest-working = Vastausapu lukee kysymystä. Tämä voi kestää minuutin.
suggest-pick = Käytä tätä vastausta
suggest-not-possible = Vastauksia voi ehdottaa vain lähettämättömään vastaukseen yrityksen kysymykseen.
suggest-no-helper = Vastausapu ei ole päällä. Kytke se päälle asetuksissa saadaksesi ehdotuksia tai kirjoita vastaus itse.
suggest-failed = Vastausapu ei tällä kertaa pystynyt ehdottamaan vastausta. Kirjoita se itse.
