# Machine-translated from en.ftl on 12 November 2026; not yet reviewed by a native speaker.

app-name = Setaright

label-auto_reply = Automatická odpověď
label-auto_reply-desc = Oznámení o nepřítomnosti nebo automatické potvrzení přijetí.
label-acknowledged = Přijetí potvrzeno
label-acknowledged-desc = Firma žádost přijala, nic dalšího.
label-id_requested = Žádost o ověření totožnosti
label-id_requested-desc = Firma chce doklad o tom, kdo jste.
label-clarification_requested = Doplňující dotaz
label-clarification_requested-desc = Firma od vás potřebuje upřesnění.
label-extension_claimed = Požadována delší lhůta
label-extension_claimed-desc = Firma prodlužuje lhůtu.
label-answered = Zodpovězeno
label-answered-desc = Firma poskytla informace.
label-refused = Odmítnuto
label-refused-desc = Firma žádost odmítá.
label-deleted = Smazáno
label-deleted-desc = Firma potvrzuje smazání.
label-unclear = Nejasné
label-unclear-desc = Nehodí se žádná z uvedených možností.

kind-access = Žádost o přístup
kind-erasure = Žádost o výmaz
kind-reminder = Upomínka
kind-id_reply = Odpověď na žádost o ověření totožnosti
kind-clarification_reply = Odpověď na otázku firmy

due-on = Termín { $date }
overdue-days = { $days ->
    [one] po termínu o { $days } den
    [few] po termínu o { $days } dny
    [many] po termínu o { $days } dne
   *[other] po termínu o { $days } dnů
}
days-left = { $days ->
    [one] zbývá { $days } den
    [few] zbývají { $days } dny
    [many] zbývá { $days } dne
   *[other] zbývá { $days } dnů
}
waiting-for-proof = Čeká se na váš doklad totožnosti
closed = Uzavřeno
overdue-note = „Po termínu“ říká jen to, co ukazuje kalendář, ne že firma porušila zákon.

decided-rules = Pravidla
decided-model = Lokální AI
decided-person = Vy
decided-nobody = Nikdo
confirmed-by-you = potvrzeno vámi
not-confirmed = nepotvrzeno

setting-local-ai-on = Pevná pravidla a lokální AI
setting-local-ai-off = Jen pevná pravidla, bez AI
setting-mail-check-on-request = Jen když kliknu na „Zkontrolovat poštu“
setting-mail-check-every-6-hours = Při otevření a každých 6 hodin

send-button = Odeslat firmě { $company }
read-all-checkbox = Přečetl jsem celou žádost.
nothing-sent = Nic nebylo odesláno.

month-1 = ledna
month-2 = února
month-3 = března
month-4 = dubna
month-5 = května
month-6 = června
month-7 = července
month-8 = srpna
month-9 = září
month-10 = října
month-11 = listopadu
month-12 = prosince
month-name-1 = leden
month-name-2 = únor
month-name-3 = březen
month-name-4 = duben
month-name-5 = květen
month-name-6 = červen
month-name-7 = červenec
month-name-8 = srpen
month-name-9 = září
month-name-10 = říjen
month-name-11 = listopad
month-name-12 = prosinec
month-short-1 = led
month-short-2 = úno
month-short-3 = bře
month-short-4 = dub
month-short-5 = kvě
month-short-6 = čvn
month-short-7 = čvc
month-short-8 = srp
month-short-9 = zář
month-short-10 = říj
month-short-11 = lis
month-short-12 = pro
weekday-1 = pondělí
weekday-2 = úterý
weekday-3 = středa
weekday-4 = čtvrtek
weekday-5 = pátek
weekday-6 = sobota
weekday-7 = neděle
date-short = { $day }. { $month }
date-medium = { $day }. { $month } { $year }
date-long = { $weekday }, { $day }. { $month } { $year }

nav-overview = Přehled
nav-new = Nová žádost
nav-companies = Firmy
nav-details = Vaše údaje
nav-settings = Nastavení
check-mail = Zkontrolovat poštu
checked-at = Pošta naposledy zkontrolována v { $time }
checked-never = Pošta ještě nebyla zkontrolována
check-mail-done = { $count ->
    [0] Žádné nové odpovědi.
    [one] 1 nová odpověď.
    [few] { $count } nové odpovědi.
    [many] { $count } nové odpovědi.
   *[other] { $count } nových odpovědí.
}

overview-title = { $count ->
    [0] Dnes nic nevyžaduje vaši pozornost
    [one] Dnes jedna věc vyžaduje vaši pozornost
    [few] Dnes { $count } věci vyžadují vaši pozornost
    [many] Dnes { $count } věci vyžaduje vaši pozornost
   *[other] Dnes { $count } věcí vyžaduje vaši pozornost
}
todo-reply = Firma { $company } odpověděla.
todo-reply-suggest = Firma { $company } odpověděla. Lokální AI navrhuje „{ $label }“.
todo-reply-when = Odpověď z { $date }
todo-reply-action = Přečíst odpověď
todo-overdue = Lhůta u firmy { $company } uplynula { $date }.
todo-overdue-when = Poslední odpověď: { $label }, { $date }
todo-overdue-when-none = Zatím žádná odpověď
todo-overdue-action = Připravit upomínku
todo-answer-action = Sepsat odpověď
todo-draft = Váš dopis firmě { $company } nebyl odeslán.
todo-draft-when = Koncept z { $date }
todo-draft-action = Zkontrolovat a odeslat
home-action-view = Zobrazit
your-requests = Vaše žádosti
count-open-done = Otevřené { $open }   Hotové { $done }
column-company = Firma
column-status = Stav
today-marker = dnes
sub-sent = { $kind }, odesláno { $date }
sub-draft = { $kind }, koncept z { $date }
lane-not-sent = ještě neodesláno
deadline-on = Termín { $date }
status-reply-waits = Odpověď čeká na vás
status-not-sent = Neodesláno
status-answered-on = dne { $date }, { $who }
legend-running = Lhůta běží
waiting-for-answer = Čeká na vaši odpověď
legend-overdue = Lhůta uplynula
legend-reply-confirmed = Odpověď, potvrzená vámi
legend-reply-waiting = Odpověď, čeká na vás
no-requests = Zatím žádné žádosti. Připravte první v části „Nová žádost“.

reply-title = Odpověď od firmy { $company }
reply-meta-from = Od
reply-meta-on = Dne
reply-meta-subject = Předmět
label-heading = Štítek
ai-suggests = Lokální AI navrhuje
suggestion-basis = Vychází z označené věty. Nic neznamená, dokud nesouhlasíte.
accept-suggestion = Ano, { $label }
classify-otherwise = Vybrat jiný štítek
confirm-label = Potvrdit: { $label }
set-label = Nastavit tento štítek
marked-note = Štítek se opírá o označenou větu.
quote-outside = Citát není ve výše uvedeném textu; pochází z předmětu nebo hlavičky: { $quote }
quote-removed-note = Váš vlastní dopis citovaný pod odpovědí je skrytý.
hidden-text-note = Tento e-mail skrývá text, který by poštovní program nezobrazil. Nebyl přečten. Zní takto:
no-suggestion-note = Pevná pravidla nenašla žádnou jasnou větu. Přečtěte si odpověď a vyberte štítek.
labels-fixed-note = Jen potvrzené štítky posouvají lhůtu nebo uzavírají žádost. Štítky jsou pevný seznam; Setaright neradí, co dělat dál.
label-saved = Štítek uložen.
back-to-overview = Přehled

letter-not-sent = Ještě neodesláno
letter-sent-on = Odesláno { $date }
field-to = Komu
field-from = Od
field-subject = Předmět
field-address-from = Adresa odesílatele
field-text = Text dopisu
letter-whole = Text výše je celá zpráva. Do textu dopisu bylo doplněno jen vaše jméno, vaše adresa, firma, data a údaje, které jste zaškrtli; Setaright nepíše ani nemění věty.
letter-details-title = Tyto údaje půjdou do dopisu
letter-details-always = Vaše jméno a současná adresa jsou v něm vždy.
letter-details-minimal = Jen tolik, kolik firma potřebuje, aby vás našla. Co nezaškrtnete, to se firma nedozví.
letter-details-none = Žádné další údaje nejsou uloženy. V části „Vaše údaje“ můžete přidat staré e-mailové adresy a dřívější adresy.
letter-details-sender = adresa, ze které se tento dopis odesílá
letter-details-updated = Dopis se změnil. Přečtěte si ho prosím znovu celý.
goes-via = Odejde z vaší schránky { $account } ({ $host }).
goes-by-post = Tato firma nemá v adresáři e-mailovou adresu, proto dopis půjde poštou. Setaright ho uloží jako PDF: vytiskněte ho, podepište a odešlete.
pdf-button = Uložit jako PDF k tisku
pdf-saved = Uloženo jako { $file }. Vytiskněte, podepište a odešlete, pak zapište den odeslání.
posted-title = Odesláno?
posted-intro = Měsíční lhůta běží ode dne, kdy dopis odešlete.
posted-label = Odesláno dne
posted-button = Zapsat jako odeslané
posted-done = Zapsáno: odesláno { $date }. Lhůta běží od tohoto dne.
posted-date-bad = Zadejte den, kdy jste dopis odeslali: ne v budoucnu a ne před datem dopisu.
by-post-short = poštou (dopis k tisku)
by-post-note = V adresáři není e-mailová adresa: dopis půjde poštou. Setaright z něj udělá PDF k tisku.
keep-draft = Ponechat jako koncept
must-tick = Nejdřív zaškrtněte políčko: nic se neodešle, dokud jste nepřečetli celý dopis.
letter-changed = Neodesláno: dopis se změnil po otevření této obrazovky. Přečtěte si ho znovu.
letter-sent = Odesláno. Zpráva je uložena u své žádosti.

country-at = Rakousko
country-be = Belgie
country-bg = Bulharsko
country-cy = Kypr
country-cz = Česko
country-de = Německo
country-dk = Dánsko
country-ee = Estonsko
country-es = Španělsko
country-fi = Finsko
country-fr = Francie
country-gr = Řecko
country-hr = Chorvatsko
country-hu = Maďarsko
country-ie = Irsko
country-it = Itálie
country-lt = Litva
country-lu = Lucembursko
country-lv = Lotyšsko
country-mt = Malta
country-nl = Nizozemsko
country-pl = Polsko
country-pt = Portugalsko
country-ro = Rumunsko
country-se = Švédsko
country-si = Slovinsko
country-sk = Slovensko
country-is = Island
country-li = Lichtenštejnsko
country-no = Norsko
country-ch = Švýcarsko
country-gb = Spojené království

setup-welcome = Vítejte v Setaright
setup-intro = Pomocí něj se ptáte firem, jaké údaje o vás mají, a necháváte je smazat. Všechno zůstává v tomto počítači.
setup-step-countries = Země
setup-step-mailboxes = Schránky
setup-step-details = Vaše údaje
setup-step-ai = Lokální AI
setup-step-found = Najít firmy (volitelné)
language-menu = Jazyk
language-machine-short = strojový překlad
language-machine-note = Tento jazyk přeložil stroj a ještě ho nezkontroloval rodilý mluvčí.
countries-title = Kde máte účty nebo smlouvy?
countries-intro = Nejdřív zemi, kde bydlíte, pak každou zemi, kde nakupujete, máte účet nebo jste dříve bydleli.
country-add = Přidat zemi …
country-home = domov
directory-title = Adresář firem
directory-none = Zatím nestažen. Datenanfragen.de zveřejňuje adresy asi 3 000 firem pro žádosti o ochranu údajů, k volnému použití (CC0), asi 2 MB. Pozdější vyhledávání neprozradí žádnému serveru nic.
directory-have-undated = { $count } firem pro vaše země (celkem { $total }).
directory-download = Stáhnout adresář
directory-have = { $count } firem pro vaše země (celkem { $total }), stav k { $date }.
directory-local-note = Adresář zůstává v tomto počítači. Vyhledávání neprozradí žádnému serveru, které firmy si prohlížíte.
mailboxes-title = Vaše schránky
mailboxes-intro = Přidejte každou schránku, kterou jste firmám dali, i staré. Odpovědi přicházejí tam, odkud jste psali.
mailboxes-reads-only = Setaright čte jen odpovědi na vaše žádosti a nic nemění: nic se nemaže, nepřesouvá ani neoznačuje jako přečtené.
mailbox-add = Přidat schránku
mailbox-email = E-mailová adresa
mailbox-password = Heslo nebo heslo aplikace
mailbox-password-note = Uloženo v úložišti hesel tohoto počítače, nikdy v souboru.
mailbox-connect = Připojit a zkontrolovat
mailbox-hand-only = Bez připojení: dopisy odesílám ze svého poštovního programu
mailbox-checked = Připojeno. Čtení i odesílání funguje; ve schránce nebylo nic změněno.
mailbox-remove = Odebrat
mailbox-none = Zatím žádná schránka.
mailbox-not-email = „{ $email }“ není e-mailová adresa.
mailbox-email-first = Nejdřív výše zadejte e-mailovou adresu schránky a pak klikněte znovu.
mailbox-exists = { $email } už existuje.
mailbox-needs-name = Nejdřív zadejte své jméno v části „Vaše údaje“; je odesílatelem každého dopisu.
how-password = heslo
how-browser = přihlášení v prohlížeči
how-hand-only = bez připojení: dopisy se předávají vašemu poštovnímu programu
details-title = Podle čeho vás mohou firmy znát?
details-intro = Firmy v těchto údajích hledají svá data. Stará zapomenutá e-mailová adresa může být klíčem k celému zákaznickému účtu. Uloženo jen zde; dopis obsahuje jen to, co vyberete.
kind-name = Jména
kind-email = E-mailové adresy
kind-address = Poštovní adresy
kind-phone = Telefonní čísla
kind-birthdate = Datum narození
detail-add = Přidat
detail-note = Poznámka (volitelná)
detail-remove = Odebrat
ai-title = Jak se mají odpovědi označovat?
ai-on-desc = Pevná pravidla rozpoznají jasné věty. U ostatních jazykový model v tomto počítači přečte odpověď a navrhne štítek spolu s větou, o kterou se opírá. Model (3 až 5 GB) zůstává v tomto počítači a běží jen během čtení odpovědi; nic neopouští počítač.
ai-off-desc = Jasné věty se rozpoznají; vše ostatní přijde k vám, abyste si to přečetli a označili. Nic ke stažení.
setup-back = Zpět
setup-next = Další
setup-finish = Dokončit nastavení
setup-later = Vše můžete později změnit v Nastavení.

new-title = Nová žádost
new-intro = Komu chcete psát?
search-company = Hledat firmu nebo značku
search-none = Žádná firma nenalezena. Zkuste jiný název nebo zobrazte i firmy z jiných zemí.
search-hint = Hledá se jen v adresáři v tomto počítači, pro vaše země.
want-title = Co chcete?
want-access = Řekněte mi, co máte
want-access-desc = Jaké údaje o mně máte, odkud a k čemu? (čl. 15 GDPR)
want-erasure = Smažte moje údaje
want-erasure-desc = Smažte moje údaje. (čl. 17 GDPR)
draft-button = Napsat žádost
no-email-in-record = Tato firma nemá v adresáři ani e-mailovou, ani poštovní adresu; Setaright jí nemůže napsat.
need-mailbox = Nejdřív přidejte schránku (Nastavení), aby dopis měl odesílatele.
send-from = Odeslat z
send-from-note = Dopis odejde z této schránky a odpověď se vrátí tam. Nejlepší je schránka s adresou, pod kterou vás firma zná.

history-title = Historie
history-sent = Odesláno: { $kind }
history-reply = Odpověď: { $label }
history-due = Termín
history-today = Dnes
how-computed = Jak se to spočítalo

companies-title = Firmy
companies-count = { $count } firem v adresáři v tomto počítači.
update-check = Hledat novou verzi
update-current = Máte aktuální verzi. Nic nebylo staženo.
update-new = Nová verze z { $date }: { $added } nových, { $changed } změněných, { $removed } odebraných.
update-apply = Převzít novou verzi
update-applied = Adresář aktualizován. Vaše vlastní opravy zůstaly zachovány.

found-title = Najít firmy ve vašich schránkách
found-intro = Setaright může vyhledat, které firmy z adresáře vám psaly. Čte se jen odesílatel a datum každé zprávy v doručené poště: žádný předmět, žádný text, žádné přílohy. Nic se nemění a výsledek zůstává v tomto počítači, dokud ho nesmažete.
found-scan = Přečíst odesílatele a data
found-scan-again = Přečíst znovu
found-scanning = Čtou se odesílatelé …
found-summary = Dne { $date } byl přečten odesílatel a datum { $messages ->
        [one] jedné zprávy
        [few] { $messages } zpráv
        [many] { $messages } zprávy
       *[other] { $messages } zpráv
    } v { $mailboxes ->
        [one] jedné schránce
        [few] { $mailboxes } schránkách
        [many] { $mailboxes } schránky
       *[other] { $mailboxes } schránkách
    }. { $companies ->
        [0] Mezi nimi není žádná firma z adresáře.
        [one] Mezi nimi je jedna firma z adresáře.
        [few] Mezi nimi jsou { $companies } firmy z adresáře.
        [many] Mezi nimi je { $companies } firmy z adresáře.
       *[other] Mezi nimi je { $companies } firem z adresáře.
    }
found-col-company = Firma
found-col-wrote-to = Psala na
found-col-last = Poslední e-mail
found-already = Žádost existuje
found-no-email = Žádná uložená e-mailová adresa
found-more = … zobrazit další
found-not-preticked = Předem není nic zaškrtnuto: rozhodujete vy, která firma dostane žádost.
found-nothing-sent-title = Nic se zde neodesílá.
found-nothing-sent = Zatím se nic neodesílá. Každou žádost před odesláním zkontrolujete.
found-draft-button = Vytvořit koncepty
found-none-ticked = Zaškrtněte prosím alespoň jednu firmu.
found-not-in-result = „{ $slug }“ není ve výsledku.
found-drafted = { $count ->
        [0] Nevytvořen žádný koncept.
        [one] Vytvořen jeden koncept.
        [few] Vytvořeny { $count } koncepty.
        [many] Vytvořeno { $count } konceptu.
       *[other] Vytvořeno { $count } konceptů.
    } Nic nebylo odesláno; koncepty jsou v přehledu.
found-skipped-no-email = V adresáři chybí e-mailová i poštovní adresa, proto žádný koncept: { $names }
found-skipped-already = Už jste se ptali, proto žádný koncept: { $names }
found-clear = Smazat výsledek
found-cleared = Výsledek smazán.
found-empty = Nenalezena žádná firma z adresáře.
found-need-mailbox = Potřebuje to schránku s připojením. Setaright bez něj schránky číst nemůže.
found-need-directory = Nejdřív načtěte adresář firem (krok „Země“ nebo v části „Firmy“).

settings-title = Nastavení
settings-language = Jazyk
settings-countries = Země
settings-ai = Označování odpovědí
settings-mail-check = Nová pošta
settings-updates = Aktualizace
update-this-version = Toto je Setaright { $version }.
update-check-now = Zkontrolovat nyní
setting-update-check-on-request = Jen když kliknu na „Zkontrolovat nyní“
setting-update-check-weekly = Jednou týdně při otevření aplikace
update-privacy = Setaright se na GitHub ptá jen na číslo nejnovější verze. Nic o vás ani o vašich žádostech se neodesílá a nic se samo nestahuje ani neinstaluje.
update-newest = Máte nejnovější verzi ({ $version }).
update-available = Vyšla verze { $version } (máte { $current }). Stáhněte ji ze GitHub a nainstalujte místo této; vaše žádosti a nastavení zůstanou v tomto počítači.
update-open-page = Otevřít stránku ke stažení
update-failed = GitHub není dostupný. Zkontrolujte připojení k internetu a zkuste to znovu.
settings-saved = Uloženo.

rule-one_month_from_receipt = Jeden měsíc ode dne, kdy žádost došla (čl. 12 odst. 3 GDPR).
rule-moved_to_next_working_day = Poslední den připadl na víkend nebo svátek, proto se posouvá na další pracovní den.
rule-unconfirmed_replies_ignored = Odpovědi, které jste nepotvrdili, se nepočítají.
rule-acknowledgement_does_not_move_the_date = Potvrzení přijetí datum neposouvá.
rule-closed_by_reply = Odpověď, kterou jste potvrdili, žádost uzavírá.
rule-overdue = Poslední den uplynul bez odpovědi, která by žádost uzavřela.
rule-extension_notice_within_first_month_three_months_total = Firma požadovala delší lhůtu během prvního měsíce: celkem tři měsíce.
rule-extension_notice_after_first_month_not_applied = Firma požadovala delší lhůtu až po skončení prvního měsíce; to se neuplatní.
rule-extension_reasons_not_checked = Zda jsou důvody pro delší lhůtu opodstatněné, se nekontroluje.
rule-id_requested_period_not_running = Firma požádala o doklad totožnosti; žádné datum se nepočítá, dokud ho nedodáte.
rule-id_requested_new_month_from_proof = Celý nový měsíc se počítá ode dne, kdy jste dodali doklad totožnosti.
rule-id_request_effect_on_period_is_unsettled = Jak žádost o doklad totožnosti ovlivňuje lhůtu, není právně ustáleno; Setaright vychází z opatrnějšího výkladu.
rule-clarification_waiting_for_your_answer = Firma čeká na vaši odpověď. Zobrazený termín počítá s tím, že lhůta běží dál; zda ji zpětná otázka zastavuje, není právně ustáleno.
rule-clarification_date_shown_both_ways = Zda zpětná otázka lhůtu zastavila, není právně ustáleno, proto se zobrazují obě data: první, pokud lhůta běžela dál, druhé, pokud byla zastavena do vaší odpovědi. Žádost se považuje za zpožděnou až po pozdějším z nich.
history-due-paused = Termín, pokud lhůta byla zastavena
rule-clarification_requested_effect_on_period_not_modelled = Doplňující dotaz může lhůtu ovlivnit; Setaright to nezapočítává.

note-webform = Záznam uvádí, že firma přijímá žádosti přes svůj webový formulář.
note-webform-at = Záznam uvádí, že firma přijímá žádosti přes svůj webový formulář: { $url }
note-other-medium = Záznam uvádí, že firma chce žádosti formou: { $medium }, ne e-mailem.
medium-letter = dopis
medium-fax = fax
note-id-document = Záznam uvádí, že tato firma u každé žádosti vyžaduje doklad totožnosti.
note-wants = Záznam uvádí, co firma potřebuje k vaší identifikaci: { $list }.
note-optional = { $item } (volitelné)
note-special-text = Záznam uvádí zvláštní text žádosti projektu Datenanfragen.de ({ $names }). Setaright tento text nemá; dopis je obecný a odkazuje na GDPR.
note-comment = Komentář v záznamu: { $comment }
note-scraped = Kvalita záznamu: sesbíráno strojově, nezkontrolováno člověkem.
note-imported = Kvalita záznamu: převzato z jiného souboru dat.
note-from-list = Ze seznamu: { $source }. Setaright to nezkontroloval.

address-from-directory = adresář firem, záznam „{ $slug }“
address-from-directory-source = adresář firem, záznam „{ $slug }“ ({ $source })
address-from-typed = zadáno vámi
address-from-request = adresa, na kterou byla žádost odeslána
address-from-reply = odesílatel odpovědi č. { $number }

text-built-in = Vestavěný text, { $kind }, { $language }
text-own = Váš vlastní text, { $kind }, { $language }
text-edited = { $name }, změněno vámi
letter-language-de = německy
letter-language-en = anglicky
letter-language-cs = česky
letter-language-el = řecky
letter-language-es = španělsky
letter-language-fr = francouzsky
letter-language-hr = chorvatsky
letter-language-it = italsky
letter-language-nl = nizozemsky
letter-language-pt = portugalsky
letter-language-ro = rumunsky
letter-language-sv = švédsky

mail-problem-unreachable = Server se nepodařilo zastihnout. Je správný název serveru a port a je počítač online?
mail-problem-tls = Šifrované spojení se nepodařilo navázat.
mail-problem-login = Poskytovatel odmítl přihlášení: špatné heslo, vypnuté IMAP nebo je potřeba heslo aplikace.
mail-problem-sending = Čtení funguje, ale server pro odesílání odmítl přihlášení.
mail-problem-no-password = V úložišti hesel není pro tuto schránku žádné heslo. Odeberte schránku a přidejte ji znovu.
mail-problem-no-store = V tomto počítači není k dispozici úložiště hesel (v systému Linux například GNOME Keyring nebo KWallet). Bez něj Setaright nemůže heslo ani přihlašovací klíč uložit ani přečíst.
mail-problem-other = Kontrola schránky se nezdařila.
mail-problem-detail = Technický detail: { $detail }
provider-unknown = Setaright nezná názvy serverů tohoto poskytovatele. Zadejte je v části „IMAP / SMTP“.

provider-hint-gmx = Nejdřív v nastavení GMX zapněte přístup POP3/IMAP. GMX jej po dlouhém nepoužívání zase vypne.
provider-hint-webde = Nejdřív v nastavení WEB.DE zapněte přístup POP3/IMAP. WEB.DE jej po dlouhém nepoužívání zase vypne.
provider-hint-gmail = IMAP je vždy zapnuté. Přihlášení heslem vyžaduje dvoufázové ověření a heslo aplikace; Google heslo aplikace nedoporučuje.
provider-hint-icloud = Vytvořte pro svůj účet Apple heslo pro konkrétní aplikaci a použijte je zde.
provider-hint-t-online = Poštovní programy potřebují samostatné heslo „Passwort für E-Mail-Programme“, které se nastavuje v zákaznickém centru Telekom.
provider-hint-mailbox = Uživatelské jméno je hlavní adresa. Při dvoufázovém přihlášení je potřeba heslo aplikace.
provider-hint-posteo = Uživatelské jméno je celá adresa Posteo. Vytvořte heslo aplikace a použijte je pro oba servery.
provider-hint-microsoft = Microsoft už od poštovních programů hesla nepřijímá (od 16. září 2024). Použijte „Přihlásit se v prohlížeči“: přihlásíte se na stránce samotného Microsoftu. Nejdřív v Outlook.com zapněte Nastavení, Pošta, Přeposílání a IMAP, „Povolit zařízením a aplikacím používat IMAP“.
provider-hint-yahoo = Vytvořte heslo aplikace v nastavení zabezpečení účtu Yahoo nebo AOL a použijte je zde.
provider-hint-orange = Údajně: zapněte přístup POP/IMAP v nastavení zabezpečení účtu (může být potřeba domácí síť Livebox) a vytvořte heslo pro poštovní programy třetích stran.
provider-hint-libero = Při dvoufázovém přihlášení Libero potřebuje heslo pro konkrétní aplikaci („Password Sicura specifica per app“). Údajně může být IMAP u bezplatných účtů omezeno.
provider-hint-wp = Údajně: zapněte IMAP v Opcje > IMAP/POP; při dvoufázovém přihlášení použijte heslo pro poštovní programy.
provider-hint-onet = Údajně: zapněte IMAP v Ustawienia > Konto; při dvoufázovém přihlášení použijte heslo aplikace.
provider-hint-interia = Údajně: nastavte „korzystam z programu pocztowego“ na TAK. Dvoufázové přihlášení údajně poštovní programy zcela blokuje.
provider-hint-seznam = Při dvoufázovém přihlášení Seznam potřebuje samostatné přístupové heslo pro poštovní programy. Přihlášení v prohlížeči u Seznamu existuje, ale v Setaright zatím není.
provider-hint-tuta = Tuta žádný poštovní program do schránky nepustí. Zvolte „Bez připojení“: Setaright každý dopis připraví a vy ho odešlete z Tuty.
provider-hint-proton = Proton pouští poštovní programy jen přes Proton Bridge v placených tarifech. Bez něj zvolte „Bez připojení“.

problem-other = To se nepodařilo.
problem-detail-not-yours = Tento údaj není jedním z vašich, nebo je v každém dopise tak jako tak.
problem-already-sent = Tento dopis už byl odeslán a nelze ho změnit.
problem-saved-for-mail-program = Tento dopis byl uložen pro váš poštovní program a už ho nelze změnit. Vytvořte nový koncept.
problem-details-requests-only = Údaje lze vybírat jen u žádostí o přístup a o výmaz.
problem-draft-edited = Tento dopis už neodpovídá svému textu: byl upraven, nebo se od té doby změnil text či vaše údaje. Vytvořte nový koncept, abyste mohli vybrat údaje.
problem-answer-gap = V dopise je stále označené prázdné místo. Nejdřív tam napište svou odpověď; potom ho lze odeslat.
problem-no-details-place = Váš vlastní text dopisu nemá místo pro další údaje. Vložte { "{{details}}" } na samostatný řádek tam, kam patří.
problem-letter-needs-name = Dopis potřebuje vaše jméno. Přidejte je v části „Vaše údaje“.
problem-letter-needs-address = Dopis potřebuje vaši poštovní adresu. Přidejte ji v části „Vaše údaje“.
problem-letter-needs-company = Dopis potřebuje název firmy.
problem-empty = Nejdřív prosím něco napište.
problem-detail-kind = Setaright tento druh údaje nezná.
problem-not-email = „{ $value }“ není e-mailová adresa.
problem-detail-exists = „{ $value }“ už existuje.
problem-directory-empty = Adresář firem je prázdný. Načtěte ho v části „Firmy“.
problem-record-no-email = Adresář nemá pro { $company } ani e-mailovou, ani poštovní adresu; Setaright jí nemůže napsat. Nic nebylo připraveno.
problem-publisher-http = Datenanfragen.de odpovědělo chybou HTTP { $code }. Nic nebylo změněno.
problem-directory-shrank = Nová verze má jen { $new } firem oproti nynějším { $now }. To vypadá chybně, proto nebylo nic změněno.
problem-directory-unreadable = Zveřejněný adresář se nepodařilo přečíst. Nic nebylo změněno.
problem-not-overdue = Tato žádost ještě není po termínu. Upomínka se nabízí, až lhůta uplyne.
problem-no-connection = Schránka { $account } nemá připojení; Setaright z ní nemůže odesílat. Odešlete dopis ze svého poštovního programu.
directory-problem = Adresář se nepodařilo načíst. Je počítač online?

ai-read = { $count ->
        [one] Lokální AI přečetla jednu odpověď, kterou pevná pravidla nechala otevřenou.
        [few] Lokální AI přečetla { $count } odpovědi, které pevná pravidla nechala otevřené.
        [many] Lokální AI přečetla { $count } odpovědi, které pevná pravidla nechala otevřené.
       *[other] Lokální AI přečetla { $count } odpovědí, které pevná pravidla nechala otevřené.
    } Její návrhy se počítají, až když je přijmete.
ai-no-model = Lokální AI je zapnutá, ale není nastaven žádný model (Nastavení). Co pevná pravidla nechala otevřené, čeká na vás bez návrhu.
ai-not-started = Lokální AI se nepodařilo spustit. Co pevná pravidla nechala otevřené, čeká na vás bez návrhu.
ai-model-ready = Model: { $file } ({ $size } GB), v tomto počítači. Spouští se jen tehdy, když ho odpověď potřebuje, a poté se zastaví.
ai-model-missing = Zatím není nastaven žádný model. Stáhněte jej jedním kliknutím, nebo zadejte cestu k souboru modelu (.gguf).
ai-no-runner = Program llama.cpp („llama-server“) nebyl v tomto počítači nalezen.
ai-engine-packed = Program AI: llama.cpp { $version }, součást aplikace.
ai-engine-other = Program AI: llama.cpp { $version }, z { $path }.
ai-model-no-file = Na cestě { $path } není žádný soubor.
ai-model-path = Soubor modelu (.gguf)
ai-model-save = Uložit

letter-record-notes = Co říká adresář firem
letter-record-notes-hint = Jen pro vaši informaci: Setaright kvůli tomu v dopise nic nemění.

mailbox-checked-ispdb = Připojeno. Čtení i odesílání funguje; ve schránce nebylo nic změněno. Nastavení serveru pochází z databáze Thunderbirdu ({ $provider }); právě provedené přihlášení je potvrdilo.
mailbox-ispdb-unchecked = Nastavení serveru pochází z databáze Thunderbirdu ({ $provider }) a Setaright je nekontroloval. Jiné můžete zadat v části „IMAP / SMTP“.

signin-button = Přihlásit se v prohlížeči
signin-microsoft = Přihlásit přes Outlook.com / Hotmail
signin-google = Přihlásit přes Gmail
signin-no-address = Poskytovatel nesdělil, s jakou adresou jste se přihlásili. Nic nebylo uloženo. Zadejte adresu výše a přihlaste se znovu.
signin-other-address = Přihlásili jste se jako { $signed }, ale výše je zadáno { $typed }. Nic nebylo uloženo. Vyprázdněte pole nebo zadejte adresu, se kterou jste se přihlásili.
signin-waiting = Čeká se na přihlášení v prohlížeči …
signin-note = Pro Outlook.com, Hotmail, Live a Gmail: přihlašujete se na stránce samotného poskytovatele. Setaright nikdy nevidí vaše heslo; úložiště hesel uchovává jen přihlašovací klíč, který můžete u poskytovatele kdykoli odvolat.
signin-not-offered = Setaright nemá pro { $email } přihlášení v prohlížeči. Použijte heslo nebo heslo aplikace.
signin-not-registered = Přihlášení přes { $provider } přijde, až bude Setaright tam zaregistrován jako aplikace. Do té doby zvolte „Bez připojení“ a odesílejte dopisy ze svého poštovního programu.
signin-failed = Přihlášení v prohlížeči se nepovedlo. Nic nebylo uloženo.
signin-no-refresh = Poskytovatel nevydal trvalý přihlašovací klíč. Nic nebylo uloženo.
mailbox-signed-in = Přihlášeno ({ $provider }). Čtení i odesílání funguje; ve schránce nebylo nic změněno. Setaright vaše heslo nikdy neviděl.
problem-signin-timeout = Přihlášení v prohlížeči nebylo dokončeno do 5 minut. Nic nebylo uloženo.
problem-signin-mismatch = Odpověď z prohlížeče nepatřila k tomuto přihlášení. Nic nebylo uloženo.
problem-signin-refused = Poskytovatel přihlášení odmítl ({ $code }). Nic nebylo uloženo.

ai-download = Stáhnout model: { $name } ({ $size } GB)
ai-download-licence = Gemma 4 od Google DeepMind, licence Apache 2.0. Stahuje se jen po kliknutí, přímo z Hugging Face, a před použitím se zkontroluje. Hugging Face vidí jen adresu tohoto počítače.
ai-download-progress = Staženo { $done } z { $total } GB
ai-download-cancel = Zastavit
ai-download-cancelled = Zastaveno. Další kliknutí pokračuje tam, kde se přestalo.
ai-download-done = Model stažen a zkontrolován. Lokální AI je připravena.
ai-download-failed = Model se nepodařilo stáhnout.
ai-download-running = Model se už stahuje.
ai-model-delete = Smazat soubor modelu ({ $size } GB)
ai-model-deleted = Soubor modelu smazán.

letter-edit = Změnit text
letter-edit-save = Uložit změny
letter-edit-cancel = Zrušit
letter-edit-note = Měníte jen tento jeden dopis; vestavěný text zůstává, jak je. Poté si před odesláním přečtete celý dopis znovu.
letter-edit-subject = Předmět
letter-edited = Dopis změněn. Přečtěte si ho prosím znovu celý.
problem-subject-empty = Dopis potřebuje předmět.
problem-body-empty = Dopis potřebuje text pod předmětem.
problem-placeholder = Dopis ještě obsahuje zástupné symboly s {"{{"}. Vypište údaje přímo.
problem-too-long = Dopis je příliš dlouhý.

settings-letter-texts = Texty dopisů
own-texts-intro = Každý vestavěný text dopisu můžete nahradit vlastním. Použije se pro všechny nové dopisy daného druhu; už připravené dopisy zůstanou, jak jsou. Setaright zástupné symboly doplní při přípravě dopisu.
own-text-tag = vlastní text
built-in-text-tag = vestavěný
own-text-edit = Upravit
own-text-placeholders = Zástupné symboly, které tento dopis může doplnit:
own-text-save = Uložit jako můj vlastní text
own-text-reset-button = Znovu použít vestavěný text
own-text-saved = Vlastní text uložen. Nové dopisy tohoto druhu ho používají.
own-text-reset = Znovu se používá vestavěný text.
own-text-note-name = Poznámka: text nepoužívá {"{{name}}"}, takže neříká, kdo jste.
own-text-note-details = Poznámka: text nepoužívá {"{{details}}"}; údaje, které pro dopis vyberete (například starou e-mailovou adresu), se do něj nedostanou.
own-text-note-request-date = Poznámka: upomínka nepoužívá {"{{request_date}}"}, takže neříká, kterou žádost má na mysli.
problem-unclosed = Text obsahuje {"{{"} bez uzavírajícího {"}}"}.
problem-unknown-placeholder = { $name } není zástupný symbol, který tento dopis může doplnit.
check-mail-running = Schránky se právě čtou. Zkuste to za chvilku znovu.

recovery-title = Váš obnovovací klíč
recovery-intro = Vaše data v Setaright jsou šifrovaná. Klíč je uložen v úložišti hesel tohoto počítače; nic se nemusí zadávat. Zapište si těchto 24 slov na papír a dobře je uschovejte: jen s nimi lze data znovu otevřít, pokud se úložiště hesel ztratí nebo přejdete na jiný počítač.
recovery-warning = Bez úložiště hesel a bez těchto slov už vaše data nelze přečíst. Nikdo je pak nemůže obnovit, ani my. Originály vašich dopisů a odpovědí zůstávají ve vaší schránce.
recovery-confirm-check = Zapsal(a) jsem si těchto 24 slov.
recovery-continue = Pokračovat
restore-title = Odemknout vaše data
restore-intro = Vaše data jsou šifrovaná, ale jejich klíč není v úložišti hesel tohoto počítače, například po přechodu na jiný počítač. Zadejte svých 24 slov oddělených mezerami.
restore-button = Odemknout
restore-done = Odemčeno. Klíč je opět v úložišti hesel tohoto počítače.
problem-recovery-invalid = Není to 24 platných obnovovacích slov. Zkontrolujte prosím každé slovo.
problem-recovery-wrong = Tato slova tato data neotevřou. Patří k jinému nastavení?

reply-delete = Smazat tuto odpověď
reply-delete-confirm = Smazat? Setaright zapomene tuto odpověď i její štítek. Originál zůstává ve vaší schránce.
reply-delete-yes = Ano, smazat
reply-delete-no = Zrušit
reply-deleted = Odpověď smazána. Originál je stále ve vaší schránce.
settings-stored-replies = Uložené odpovědi
replies-delete-all = Smazat všechny uložené odpovědi
replies-delete-all-confirm = Smazat všechny? Setaright zapomene každou odpověď i její štítek; vaše žádosti, dopisy a lhůty zůstanou. Originály zůstávají ve vašich schránkách.
replies-deleted-all = { $count ->
        [0] Žádné odpovědi nebyly uloženy.
        [one] Jedna odpověď smazána.
        [few] { $count } odpovědi smazány.
        [many] { $count } odpovědi smazány.
       *[other] { $count } odpovědí smazáno.
    } Originály jsou stále ve vašich schránkách.
replies-keep-note = Setaright sám nic nemaže. Odpovědi zůstávají uložené, dokud je nesmažete.
search-all-countries = Zobrazit také firmy z jiných zemí

label-undeliverable = Nedoručeno
label-undeliverable-desc = Poštovní server hlásí, že žádost nebylo možné doručit. Firma ji možná nikdy nedostala.
label-portal_requested = Odkazuje na formulář nebo portál
label-portal_requested-desc = Firma žádá, aby se žádost podala přes webový formulář, portál nebo jiný kanál.
rule-undeliverable_period_not_running = Žádost nebyla doručena: žádná lhůta neběží, dokud ji znovu neodešlete.
rule-portal_requested_does_not_move_the_date = Odkaz na formulář nebo portál lhůtu nemění.
status-undeliverable = Nedoručeno
extra-title = Další seznamy firem
extra-intro = Seznamy kontaktů pro ochranu osobních údajů pro jiné země z veřejných zdrojů. Seznam se stáhne až po vašem kliknutí, přímo z místa, kde je zveřejněn, a uloží se do tohoto počítače. Setaright jeho záznamy nezkontrolovala; pokud firmu obsahuje hlavní adresář, použije se jeho záznam.
extra-cnil-name = Francie: organizace s pověřencem pro ochranu osobních údajů (CNIL)
extra-cnil-about = Asi 34 MB. Uchovávají se jen adresy funkce, například dpo@; adresy, které mohou uvádět jméno osoby, a telefonní čísla se vynechávají.
extra-mddr-name = Nizozemsko: My Data Done Right
extra-mddr-about = Asi 2 MB, stahuje se po malých částech. Částečně zastaralé.
extra-load = Stáhnout
extra-reload = Stáhnout znovu
extra-remove = Odebrat
extra-loading = Stahuje se … může to trvat minutu.
extra-have = Organizace: { $count }. Zdroj: { $source }
extra-loaded = Hotovo. Převzaté organizace: { $count }.
extra-removed = Seznam byl z tohoto počítače odebrán.
notices-title = Oznámení o open-source softwaru
notices-intro = Setaright je vytvořen s open-source softwarem a používá otevřená data. Zde jsou jejich názvy a licence.
notices-show = Zobrazit
rule-three_months_dsg_ekd = Tři měsíce ode dne doručení žádosti (§ 16 odst. 3 DSG-EKD, církevní zákon o ochraně údajů).
rule-extension_not_applied_dsg_ekd = Prodloužení podle církevního zákona se nepočítá: datum zůstává beze změny.
extra-maybe-newer = data.gouv.fr tento seznam aktualizuje každý měsíc; může existovat novější verze. Stáhněte jej znovu.
about-title = O aplikaci Setaright
about-free = Setaright je zdarma a má otevřený zdrojový kód. Pokud vám pomáhá, můžete jeho vývoj podpořit.
about-support = Podpořit projekt

## Redesigned screens.
nav-home = Domů
ask-company = + Zeptat se firmy
ask-by-name = Hledat firmu podle názvu
ask-title = Zeptat se firmy
ask-intro = Hledejte podle názvu, nebo
back-home = ← Domů
choose-address = Vybrat adresu
connect-title = Které firmy mají vaše údaje?
connect-intro = Připojte schránku, kterou používáte pro nákupy a účty. Setaright ukáže firmy, které vám píší. Vy rozhodnete, kdo dostane žádost.
connect-privacy = Čte se jen odesílatel a datum každé zprávy, nikdy text. Vše zůstává na tomto počítači. U Outlook.com a Gmailu se přihlašujete na jejich vlastní stránce; Setaright vaše heslo nikdy nevidí.
connect-skip = Přeskočit: firmy vyberu podle názvu
country-home-question = Kde bydlíte?
country-others = Další země, kde nakupujete nebo máte účty
find-in-mailbox = vyberte z firem ve své schránce
found-heading = Firmy, které vám píší: { $count }
found-scanning-note = Jen odesílatelé a data. Trvá to asi minutu.
found-show-all = Zobrazit další: { $count }
found-tick = Zaškrtněte, koho se chcete zeptat. Zatím se nic neodesílá.
found-wrote = naposledy { $date } · zpráv: { $count }
goes-to = Jde na { $address }
helper-title = Pomocník s odpověďmi
helper-use = Používat pomocníka s odpověďmi
helper-settings-intro = Pomocník čte odpovědi firem na tomto počítači a navrhne, co znamenají. Vždy potvrzujete vy. Žádný e-mail neopustí tento počítač.
helper-offer-title = Přišla vaše první odpověď
helper-offer-text = Pomocník umí číst odpovědi firem a říct, co znamenají. Běží na tomto počítači, takže žádný e-mail ho neopustí. Jednorázové stažení asi 3 GB.
helper-by-hand = Roztřídím sám
helper-download = Stáhnout pomocníka
helper-downloading = Stahuje se pomocník s odpověďmi …
home-empty-title = Zatím žádné žádosti
home-empty-intro = Najděte firmy, které vám píší, nebo se nějaké zeptejte podle názvu.
home-tab-all = Vše
home-tab-needs = Čeká na vás
home-tab-wait = Čeká se
home-tab-done = Hotovo
later = Později
letter-included = Co je přiloženo
looks-like = Vypadá to jako
something-else = Ne, je to něco jiného
what-does-it-say = Co říká tato odpověď?
mailbox-other = Jiná schránka (Seznam, Centrum …)
no-email-has-post = Není uložena žádná e-mailová adresa. Zadejte ji, nebo pošlete dopis poštou.
no-reply-warning = Vypadá to jako adresa no-reply. Možná nikdo nepřečte, co tam pošlete.
prepare-requests = Připravit žádosti: { $count }
privacy-policy-tip = Tip: zásady ochrany osobních údajů firmy obvykle uvádějí správnou adresu.
request-kept = Uloženo jako koncept. Najdete ho na úvodní stránce.
request-n-of = Žádost { $n } z { $total }
request-skip = Přeskočit
search-label = Název firmy
sender-choice = { $address } · zpráv: { $count }
senders-found = Nalezeno ve vaší schránce. Vyberte jednu:
settings-more = Další
setup-step-of = Krok { $step } z { $steps }
typed-example = např. gdpr@firma.example
typed-label = Poslat žádost na tuto e-mailovou adresu
welcome-title = Získejte svá data zpět
welcome-intro = Setaright se ptá firem, co o vás vědí, nebo je žádá o výmaz, a hlídá jejich odpovědi. Běží jen na tomto počítači.
who-title = Kdo se ptá?
who-intro = Firmy potřebují vaše jméno a adresu, aby vás našly. Zadáte je jednou; zůstanou na tomto počítači.
who-name = Celé jméno
who-street = Ulice a číslo
who-postcode = PSČ
who-town = Obec
who-needed = Vyplňte jméno, ulici a obec.
who-continue = Zobrazit žádosti
who-optional = Volitelné: pomozte firmám vás najít
who-optional-note = Tyto údaje se vloží do každé nové žádosti, aby firma našla i starší záznamy. U každé žádosti je můžete odškrtnout.
who-former = Dřívější adresa
who-former-example = např. Stará 5, 110 00 Praha
who-former-note = dřívější adresa
who-other = Jiná e-mailová adresa, kterou jste používali
who-other-example = např. jana1987@seznam.cz
write-by-post = Raději poslat dopis poštou
write-to-address = Napsat žádost na tuto adresu
who-now = Vaše jméno a současná adresa
who-save = Uložit a zkontrolovat žádosti
who-missing = Vyplňte prosím.
who-email-bad = Toto není e-mailová adresa.
who-remove = Odebrat
who-other-addresses = Dřívější adresy
who-add-address = Přidat dřívější adresu
who-other-emails = Další e-mailové adresy, které jste používali
who-add-email = Přidat e-mailovou adresu
home-find-button = Najít firmy v mé schránce
draft-delete = Smazat tuto žádost
draft-delete-confirm = Klikněte znovu pro smazání
draft-delete-note = Nikdy nebyla odeslána, firma se tedy nic nedozví.
draft-deleted = Žádost smazána.
draft-delete-sent = Odeslaná žádost zůstává zaznamenaná a nelze ji smazat.
address-from-directory-short = Z adresáře { $source }
request-next-running = Firma má na odpověď čas do { $date }. Až odpověď přijde, Setaright ji ukáže zde.
request-next-reply = Přišla odpověď. Přečtěte si ji a potvrďte, co říká.
request-next-overdue = Lhůta uplynula bez úplné odpovědi. Obvyklým dalším krokem je upomínka.
request-next-waiting = Firma od vás před odpovědí něco potřebuje. Přečtěte si její poslední odpověď.
request-next-question = Firma vám položila otázku. Sepište odpověď, napište ji do označeného místa, zkontrolujte ji a odešlete. Dokud neodpovíte, Setaright nemůže poznat, zda lhůta firmy běží.
request-next-closed = Tato žádost je uzavřená. Už není co dělat.
reply-to-request = Zobrazit žádost
provider-guide-title = Než připojíte { $provider }
provider-guide-empty = Napište nahoře svou e-mailovou adresu a Setaright ukáže, co je třeba u poskytovatele nejprve zapnout.
provider-steps-gmx =
    Přihlaste se na počítači na gmx.net. Klikněte na kroužek se svými iniciálami a pak na „E-Mail-Einstellungen“.
    V části „E-Mail empfangen“ otevřete „POP3/IMAP“ a zapněte „POP3- und IMAP-Zugriff erlauben“.
    S dvoufázovým přihlášením: v „Account verwalten“, „Login & Sicherheit“, „App-Passwörter“ vytvořte heslo aplikace a napište ho níže místo hesla GMX.
    GMX tento přístup po dlouhém nepoužívání vypne. Pokud se Setaright později nepřipojí, zapněte ho znovu.
provider-steps-webde =
    Přihlaste se na počítači na web.de. Klikněte na kroužek se svými iniciálami a pak na „E-Mail-Einstellungen“.
    V části „E-Mail empfangen“ otevřete „POP3/IMAP“ a zapněte „POP3- und IMAP-Zugriff erlauben“.
    S dvoufázovým přihlášením: v „Account verwalten“, „Login & Sicherheit“, „App-Passwörter“ vytvořte heslo aplikace a napište ho níže místo hesla WEB.DE.
    WEB.DE tento přístup po dlouhém nepoužívání vypne. Pokud se Setaright později nepřipojí, zapněte ho znovu.
provider-steps-gmail =
    Nejjednodušší: použijte tlačítko Gmail nahoře. Pak tu heslo nepotřebujete.
    Chcete-li heslo: zapněte v účtu Google dvoufázové ověření.
    Vytvořte heslo aplikace na myaccount.google.com/apppasswords a napište ho níže.
provider-steps-icloud =
    Přihlaste se na account.apple.com. Dvoufázové ověření musí být zapnuté.
    V „Sign-In and Security“ zvolte „App-Specific Passwords“ a jedno vytvořte.
    Napište toto heslo níže, ne heslo k účtu Apple.
provider-steps-mailbox =
    V mailbox.org klikněte na ozubené kolo, pak „Alle Einstellungen“, „Sicherheit“, „E-Mail-App-Passwörter“.
    Vytvořte heslo pro IMAP a SMTP a napište ho níže. S dvoufázovým přihlášením je nutné, jinak funguje i běžné heslo.
provider-steps-t-online =
    Přihlaste se do Kundencenter společnosti Telekom. Otevřete „Profil verwalten“, „Login-Daten“, „Weitere Passwörter“.
    Nastavte tam „Passwort für E-Mail-Programme“. Nemělo by být stejné jako vaše přihlašovací heslo k Telekomu. Napište ho níže.
    Z ciziny Telekom umožňuje odesílat a přijímat poštu jen ve své vlastní aplikaci Mail nebo v E-Mail Center, takže se Setaright při cestování nemusí připojit.
provider-steps-posteo =
    Ve webové poště Posteo otevřete nastavení, pak „My account“, „Password and security“.
    V části „App passwords“ jedno vytvořte a potvrďte heslem k Posteo. Hned si ho zkopírujte: Posteo ho ukáže jen jednou.
    Napište ho níže. Pokud je zapnuté „dodatečné zabezpečení e-mailového účtu“ (additional email account protection), potřebujete ho; jinak funguje i vaše běžné heslo k Posteo.
provider-steps-yahoo =
    Otevřete stránku zabezpečení účtu Yahoo: login.yahoo.com/account/security.
    V „External connections“ zvolte „Create app password“, pojmenujte ho a vygenerujte.
    Napište toto heslo níže.

suggest-button = Navrhnout odpovědi
suggest-intro = Pomocník v tomto počítači může navrhnout odpovědi na otázku firmy. Jednu vyberete a stále ji můžete upravit. Nic se neodesílá.
suggest-working = Pomocník čte otázku. Může to trvat minutu.
suggest-pick = Použít tuto odpověď
suggest-not-possible = Odpovědi lze navrhovat jen k neodeslané odpovědi na otázku firmy.
suggest-no-helper = Pomocník s odpověďmi není zapnutý. Zapněte ho v nastavení, abyste dostávali návrhy odpovědí, nebo odpověď napište sami.
suggest-failed = Pomocník tentokrát nedokázal odpověď navrhnout. Napište ji prosím sami.
