# Machine-translated from en.ftl on 12 November 2026; not yet reviewed by a native speaker.

app-name = Setaright

label-auto_reply = Odpowiedź automatyczna
label-auto_reply-desc = Informacja o nieobecności lub automatyczne potwierdzenie.
label-acknowledged = Potwierdzenie odbioru
label-acknowledged-desc = Firma otrzymała wniosek, nic więcej.
label-id_requested = Prośba o tożsamość
label-id_requested-desc = Firma chce potwierdzenia Pana/Pani tożsamości.
label-clarification_requested = Pytanie zwrotne
label-clarification_requested-desc = Firma potrzebuje od Pana/Pani jakiejś informacji.
label-extension_claimed = Przedłużenie terminu
label-extension_claimed-desc = Firma przedłuża termin.
label-answered = Udzielono odpowiedzi
label-answered-desc = Firma przekazała informacje.
label-refused = Odmowa
label-refused-desc = Firma odmawia realizacji wniosku.
label-deleted = Usunięto
label-deleted-desc = Firma potwierdza usunięcie danych.
label-unclear = Niejasne
label-unclear-desc = Nie pasuje do żadnej z powyższych.

kind-access = Wniosek o dostęp
kind-erasure = Wniosek o usunięcie danych
kind-reminder = Przypomnienie
kind-id_reply = Odpowiedź na prośbę o tożsamość
kind-clarification_reply = Odpowiedź na pytanie firmy

due-on = Termin: { $date }
overdue-days = { $days ->
    [one] po terminie o { $days } dzień
    [few] po terminie o { $days } dni
    [many] po terminie o { $days } dni
   *[other] po terminie o { $days } dnia
}
days-left = { $days ->
    [one] pozostał { $days } dzień
    [few] pozostały { $days } dni
    [many] pozostało { $days } dni
   *[other] pozostało { $days } dnia
}
waiting-for-proof = Oczekiwanie na potwierdzenie Pana/Pani tożsamości
closed = Zamknięty
overdue-note = „Po terminie” oznacza tylko to, co wynika z kalendarza, a nie że firma naruszyła prawo.

decided-rules = Reguły
decided-model = Lokalna AI
decided-person = Pan/Pani
decided-nobody = Nikt
confirmed-by-you = potwierdzone przez Pana/Panią
not-confirmed = niepotwierdzone

setting-local-ai-on = Stałe reguły i lokalna AI
setting-local-ai-off = Tylko stałe reguły, bez AI
setting-mail-check-on-request = Tylko po kliknięciu „Sprawdź pocztę”
setting-mail-check-every-6-hours = Przy otwarciu i co 6 godzin

send-button = Wyślij do: { $company }
read-all-checkbox = Przeczytałem całe żądanie.
nothing-sent = Nic nie zostało wysłane.

month-1 = stycznia
month-2 = lutego
month-3 = marca
month-4 = kwietnia
month-5 = maja
month-6 = czerwca
month-7 = lipca
month-8 = sierpnia
month-9 = września
month-10 = października
month-11 = listopada
month-12 = grudnia
month-name-1 = styczeń
month-name-2 = luty
month-name-3 = marzec
month-name-4 = kwiecień
month-name-5 = maj
month-name-6 = czerwiec
month-name-7 = lipiec
month-name-8 = sierpień
month-name-9 = wrzesień
month-name-10 = październik
month-name-11 = listopad
month-name-12 = grudzień
month-short-1 = sty
month-short-2 = lut
month-short-3 = mar
month-short-4 = kwi
month-short-5 = maj
month-short-6 = cze
month-short-7 = lip
month-short-8 = sie
month-short-9 = wrz
month-short-10 = paź
month-short-11 = lis
month-short-12 = gru
weekday-1 = poniedziałek
weekday-2 = wtorek
weekday-3 = środa
weekday-4 = czwartek
weekday-5 = piątek
weekday-6 = sobota
weekday-7 = niedziela
date-short = { $day } { $month }
date-medium = { $day } { $month } { $year }
date-long = { $weekday }, { $day } { $month } { $year }

nav-overview = Przegląd
nav-new = Nowy wniosek
nav-companies = Firmy
nav-details = Pana/Pani dane
nav-settings = Ustawienia
check-mail = Sprawdź pocztę
checked-at = Poczta ostatnio sprawdzona o { $time }
checked-never = Poczta jeszcze nie była sprawdzana
check-mail-done = { $count ->
    [0] Brak nowych odpowiedzi.
    [one] 1 nowa odpowiedź.
    [few] { $count } nowe odpowiedzi.
    [many] { $count } nowych odpowiedzi.
   *[other] { $count } nowej odpowiedzi.
}

overview-title = { $count ->
    [0] Dziś nic nie wymaga Pana/Pani uwagi
    [one] Dziś jedna sprawa wymaga Pana/Pani uwagi
    [few] Dziś { $count } sprawy wymagają Pana/Pani uwagi
    [many] Dziś { $count } spraw wymaga Pana/Pani uwagi
   *[other] Dziś { $count } sprawy wymaga Pana/Pani uwagi
}
todo-reply = Firma { $company } odpowiedziała.
todo-reply-suggest = Firma { $company } odpowiedziała. Lokalna AI sugeruje „{ $label }”.
todo-reply-when = Odpowiedź z dnia { $date }
todo-reply-action = Przeczytaj odpowiedź
todo-overdue = Termin u firmy { $company } minął dnia { $date }.
todo-overdue-when = Ostatnia odpowiedź: { $label }, { $date }
todo-overdue-when-none = Dotąd brak odpowiedzi
todo-overdue-action = Przygotuj przypomnienie
todo-answer-action = Napisz odpowiedź
todo-draft = List do firmy { $company } nie został wysłany.
todo-draft-when = Szkic z dnia { $date }
todo-draft-action = Sprawdź i wyślij
home-action-view = Pokaż
your-requests = Pana/Pani wnioski
count-open-done = Otwarte { $open }   Zakończone { $done }
column-company = Firma
column-status = Status
today-marker = dziś
sub-sent = { $kind }, wysłano { $date }
sub-draft = { $kind }, szkic z dnia { $date }
lane-not-sent = jeszcze niewysłany
deadline-on = Termin { $date }
status-reply-waits = Odpowiedź czeka na Pana/Panią
status-not-sent = Niewysłany
status-answered-on = dnia { $date }, { $who }
legend-running = Termin biegnie
waiting-for-answer = Czeka na Pana/Pani odpowiedź
legend-overdue = Termin minął
legend-reply-confirmed = Odpowiedź, potwierdzona przez Pana/Panią
legend-reply-waiting = Odpowiedź, czeka na Pana/Panią
no-requests = Nie ma jeszcze wniosków. Proszę przygotować pierwszy w „Nowy wniosek”.

reply-title = Odpowiedź od: { $company }
reply-meta-from = Od
reply-meta-on = Dnia
reply-meta-subject = Temat
label-heading = Etykieta
ai-suggests = Lokalna AI sugeruje
suggestion-basis = Na podstawie zaznaczonego zdania. Nie ma to żadnego znaczenia, dopóki Pan/Pani się nie zgodzi.
accept-suggestion = Tak, { $label }
classify-otherwise = Wybierz inną etykietę
confirm-label = Potwierdź: { $label }
set-label = Nadaj tę etykietę
marked-note = Etykieta opiera się na zaznaczonym zdaniu.
quote-outside = Cytatu nie ma w powyższym tekście; pochodzi z tematu lub nagłówka: { $quote }
quote-removed-note = Pana/Pani własny list zacytowany pod odpowiedzią jest ukryty.
hidden-text-note = Ta wiadomość ukrywa tekst, którego program pocztowy by nie pokazał. Nie został on odczytany. Brzmi tak:
no-suggestion-note = Stałe reguły nie znalazły wyraźnego zdania. Proszę przeczytać odpowiedź i wybrać etykietę.
labels-fixed-note = Tylko potwierdzone etykiety przesuwają termin lub zamykają wniosek. Etykiety to stała lista; Setaright nie doradza, co robić dalej.
label-saved = Etykieta zapisana.
back-to-overview = Przegląd

letter-not-sent = Jeszcze niewysłany
letter-sent-on = Wysłano dnia { $date }
field-to = Do
field-from = Od
field-subject = Temat
field-address-from = Adres nadawcy
field-text = Treść listu
letter-whole = Powyższy tekst to cała wiadomość. W treść listu wpisano tylko Pana/Pani imię i nazwisko, adres, firmę, daty i zaznaczone dane; Setaright nie pisze ani nie zmienia zdań.
letter-details-title = Te dane trafiają do listu
letter-details-always = Pana/Pani imię i nazwisko oraz aktualny adres są w nim zawsze.
letter-details-minimal = Tylko tyle, ile firma potrzebuje, by Pana/Panią znaleźć. Czego Pan/Pani nie zaznaczy, tego firma się nie dowie.
letter-details-none = Brak zapisanych dodatkowych danych. W „Pana/Pani dane” można dodać dawne adresy e-mail i dawne adresy zamieszkania.
letter-details-sender = adres, z którego wysyłany jest ten list
letter-details-updated = List się zmienił. Proszę przeczytać go ponownie w całości.
goes-via = Zostanie wysłany z Pana/Pani skrzynki { $account } ({ $host }).
goes-by-post = Ta firma nie ma w katalogu adresu e-mail, więc list idzie pocztą. Setaright zapisuje go jako PDF: wydrukuj go, podpisz i wyślij.
pdf-button = Zapisz jako PDF do wydruku
pdf-saved = Zapisano jako { $file }. Wydrukuj, podpisz i wyślij, a potem wpisz dzień wysłania.
posted-title = Wysłany?
posted-intro = Miesięczny termin liczy się od dnia wysłania listu.
posted-label = Wysłany dnia
posted-button = Zapisz jako wysłany
posted-done = Zapisano: wysłany { $date }. Termin liczy się od tego dnia.
posted-date-bad = Podaj dzień wysłania listu: nie w przyszłości i nie przed datą listu.
by-post-short = pocztą (list do wydruku)
by-post-note = Brak adresu e-mail w katalogu: list idzie pocztą. Setaright robi z niego PDF do wydruku.
keep-draft = Zachowaj jako szkic
must-tick = Najpierw zaznacz pole: nic nie zostanie wysłane, jeśli cały list nie został przeczytany.
letter-changed = Nie wysłano: list zmienił się po otwarciu tego ekranu. Proszę przeczytać go ponownie.
letter-sent = Wysłano. Wiadomość została zapisana przy wniosku.

country-at = Austria
country-be = Belgia
country-bg = Bułgaria
country-cy = Cypr
country-cz = Czechy
country-de = Niemcy
country-dk = Dania
country-ee = Estonia
country-es = Hiszpania
country-fi = Finlandia
country-fr = Francja
country-gr = Grecja
country-hr = Chorwacja
country-hu = Węgry
country-ie = Irlandia
country-it = Włochy
country-lt = Litwa
country-lu = Luksemburg
country-lv = Łotwa
country-mt = Malta
country-nl = Holandia
country-pl = Polska
country-pt = Portugalia
country-ro = Rumunia
country-se = Szwecja
country-si = Słowenia
country-sk = Słowacja
country-is = Islandia
country-li = Liechtenstein
country-no = Norwegia
country-ch = Szwajcaria
country-gb = Wielka Brytania

setup-welcome = Witamy w Setaright
setup-intro = Za jego pomocą zapyta Pan/Pani firmy, jakie dane o Panu/Pani posiadają, i zażąda ich usunięcia. Wszystko pozostaje na tym komputerze.
setup-step-countries = Kraje
setup-step-mailboxes = Skrzynki pocztowe
setup-step-details = Pana/Pani dane
setup-step-ai = Lokalna AI
setup-step-found = Znajdź firmy (opcjonalnie)
language-menu = Język
language-machine-short = tłumaczenie maszynowe
language-machine-note = Ten język został przetłumaczony maszynowo i nie został jeszcze sprawdzony przez rodzimego użytkownika.
countries-title = W jakich krajach ma Pan/Pani konta lub umowy?
countries-intro = Najpierw kraj, w którym Pan/Pani mieszka, potem każdy kraj, w którym Pan/Pani robi zakupy, ma konto lub dawniej mieszkał(a).
country-add = Dodaj kraj …
country-home = kraj zamieszkania
directory-title = Katalog firm
directory-none = Jeszcze nie pobrano. Datenanfragen.de publikuje adresy około 3000 firm do wniosków o ochronę danych, do swobodnego wykorzystania (CC0), około 2 MB. Późniejsze wyszukiwanie nie informuje żadnego serwera.
directory-have-undated = { $count } firm z Pana/Pani krajów (łącznie { $total }).
directory-download = Pobierz katalog
directory-have = { $count } firm z Pana/Pani krajów (łącznie { $total }), stan na { $date }.
directory-local-note = Katalog pozostaje na tym komputerze. Wyszukiwanie nie informuje żadnego serwera, jakie firmy Pan/Pani przegląda.
mailboxes-title = Pana/Pani skrzynki pocztowe
mailboxes-intro = Proszę dodać każdą skrzynkę, którą podał(a) Pan/Pani firmom, także dawne. Odpowiedzi przychodzą tam, skąd Pan/Pani pisał(a).
mailboxes-reads-only = Setaright czyta tylko odpowiedzi na Pana/Pani wnioski i niczego nie zmienia: nic nie jest usuwane, przenoszone ani oznaczane jako przeczytane.
mailbox-add = Dodaj skrzynkę
mailbox-email = Adres e-mail
mailbox-password = Hasło lub hasło aplikacji
mailbox-password-note = Przechowywane w magazynie haseł tego komputera, nigdy w pliku.
mailbox-connect = Połącz i sprawdź
mailbox-hand-only = Bez połączenia: listy wysyłam z własnego programu pocztowego
mailbox-checked = Połączono. Odczyt i wysyłanie działają; w skrzynce nic nie zmieniono.
mailbox-remove = Usuń
mailbox-none = Brak skrzynki pocztowej.
mailbox-not-email = „{ $email }” nie jest adresem e-mail.
mailbox-email-first = Najpierw wpisz powyżej adres e-mail skrzynki, a potem kliknij ponownie.
mailbox-exists = { $email } już istnieje.
mailbox-needs-name = Najpierw proszę wpisać imię i nazwisko w „Pana/Pani dane”; jest to nadawca każdego listu.
how-password = hasło
how-browser = logowanie w przeglądarce
how-hand-only = bez połączenia: listy są przekazywane do programu pocztowego
details-title = Po czym firmy mogą Pana/Panią rozpoznać?
details-intro = Firmy przeszukują swoje dane według tych informacji. Dawny, zapomniany adres e-mail może być kluczem do całego konta klienta. Przechowywane tylko tutaj; list zawiera tylko to, co Pan/Pani wybierze.
kind-name = Imiona i nazwiska
kind-email = Adresy e-mail
kind-address = Adresy pocztowe
kind-phone = Numery telefonów
kind-birthdate = Data urodzenia
detail-add = Dodaj
detail-note = Notatka (opcjonalnie)
detail-remove = Usuń
ai-title = Jak mają być oznaczane odpowiedzi?
ai-on-desc = Stałe reguły rozpoznają wyraźne zdania. W pozostałych przypadkach model językowy na tym komputerze czyta odpowiedź i proponuje etykietę wraz ze zdaniem, na którym się opiera. Model (3 do 5 GB) pozostaje na tym komputerze i działa tylko podczas czytania odpowiedzi; nic nie opuszcza komputera.
ai-off-desc = Wyraźne zdania są rozpoznawane; wszystko inne trafia do Pana/Pani, aby przeczytać i oznaczyć. Nic do pobrania.
setup-back = Wstecz
setup-next = Dalej
setup-finish = Zakończ konfigurację
setup-later = Wszystko można później zmienić w Ustawieniach.

new-title = Nowy wniosek
new-intro = Do kogo chce Pan/Pani napisać?
search-company = Szukaj firmy lub marki
search-none = Nie znaleziono firmy. Spróbuj innej nazwy lub pokaż też firmy z innych krajów.
search-hint = Wyszukiwanie tylko w katalogu na tym komputerze, dla Pana/Pani krajów.
want-title = Czego Pan/Pani chce?
want-access = Powiedzcie mi, co macie
want-access-desc = Jakie dane o mnie Państwo posiadają, skąd i w jakim celu? (art. 15 RODO)
want-erasure = Usuńcie moje dane
want-erasure-desc = Proszę usunąć moje dane. (art. 17 RODO)
draft-button = Napisz żądanie
no-email-in-record = Ta firma nie ma w katalogu ani adresu e-mail, ani adresu pocztowego; Setaright nie może do niej napisać.
need-mailbox = Najpierw proszę dodać skrzynkę pocztową (Ustawienia), aby list miał nadawcę.
send-from = Wyślij z
send-from-note = List zostanie wysłany z tej skrzynki i tam wróci odpowiedź. Najlepiej skrzynka z adresem, pod którym firma Pana/Panią zna.

history-title = Historia
history-sent = Wysłano: { $kind }
history-reply = Odpowiedź: { $label }
history-due = Termin
history-today = Dziś
how-computed = Jak to obliczono

companies-title = Firmy
companies-count = { $count } firm w katalogu na tym komputerze.
update-check = Szukaj nowej wersji
update-current = Ma Pan/Pani aktualną wersję. Nic nie pobrano.
update-new = Nowa wersja z dnia { $date }: { $added } nowych, { $changed } zmienionych, { $removed } usuniętych.
update-apply = Zastosuj nową wersję
update-applied = Katalog zaktualizowany. Pana/Pani własne poprawki zostały zachowane.

found-title = Znajdź firmy w skrzynkach pocztowych
found-intro = Setaright może sprawdzić, które firmy z katalogu do Pana/Pani pisały. Odczytywani są tylko nadawca i data każdej wiadomości w skrzynce odbiorczej: bez tematu, tekstu i załączników. Nic nie jest zmieniane, a wynik pozostaje na tym komputerze, dopóki go Pan/Pani nie usunie.
found-scan = Odczytaj nadawców i daty
found-scan-again = Odczytaj ponownie
found-scanning = Odczytywanie nadawców …
found-summary = Dnia { $date } odczytano nadawcę i datę { $messages ->
        [one] jednej wiadomości
        [few] { $messages } wiadomości
        [many] { $messages } wiadomości
       *[other] { $messages } wiadomości
    } w { $mailboxes ->
        [one] jednej skrzynce
        [few] { $mailboxes } skrzynkach
        [many] { $mailboxes } skrzynkach
       *[other] { $mailboxes } skrzynki
    }. { $companies ->
        [0] Wśród nich nie ma żadnej firmy z katalogu.
        [one] Wśród nich jest jedna firma z katalogu.
        [few] Wśród nich są { $companies } firmy z katalogu.
        [many] Wśród nich jest { $companies } firm z katalogu.
       *[other] Wśród nich jest { $companies } firmy z katalogu.
    }
found-col-company = Firma
found-col-wrote-to = Pisała do
found-col-last = Ostatnia wiadomość
found-already = Wniosek istnieje
found-no-email = Brak zapisanego adresu e-mail
found-more = … pokaż więcej
found-not-preticked = Nic nie jest zaznaczone z góry: Pan/Pani decyduje, która firma otrzyma wniosek.
found-nothing-sent-title = Nic tu nie jest wysyłane.
found-nothing-sent = Nic nie jest jeszcze wysyłane. Przed wysłaniem sprawdza Pan/Pani każde żądanie.
found-draft-button = Utwórz szkice
found-none-ticked = Proszę zaznaczyć co najmniej jedną firmę.
found-not-in-result = „{ $slug }” nie ma w wyniku.
found-drafted = { $count ->
        [0] Nie utworzono żadnego szkicu.
        [one] Utworzono jeden szkic.
        [few] Utworzono { $count } szkice.
        [many] Utworzono { $count } szkiców.
       *[other] Utworzono { $count } szkicu.
    } Nic nie zostało wysłane; szkice są w przeglądzie.
found-skipped-no-email = Brak adresu e-mail i pocztowego w katalogu, więc bez szkicu: { $names }
found-skipped-already = Wniosek już złożono, więc bez szkicu: { $names }
found-clear = Usuń wynik
found-cleared = Wynik usunięty.
found-empty = Nie znaleziono żadnej firmy z katalogu.
found-need-mailbox = Wymaga to skrzynki z połączeniem. Setaright nie może czytać skrzynek bez połączenia.
found-need-directory = Najpierw proszę załadować katalog firm (krok „Kraje” lub w „Firmy”).

settings-title = Ustawienia
settings-language = Język
settings-countries = Kraje
settings-ai = Oznaczanie odpowiedzi
settings-mail-check = Nowa poczta
settings-updates = Aktualizacje
update-this-version = To jest Setaright { $version }.
update-check-now = Sprawdź teraz
setting-update-check-on-request = Tylko gdy kliknę „Sprawdź teraz”
setting-update-check-weekly = Raz w tygodniu, przy otwarciu aplikacji
update-privacy = Setaright pyta GitHub tylko o numer najnowszej wersji. Nic o Panu/Pani ani Pana/Pani żądaniach nie jest wysyłane i nic nie jest samo pobierane ani instalowane.
update-newest = Masz najnowszą wersję ({ $version }).
update-available = Wyszła wersja { $version } (obecna: { $current }). Proszę pobrać ją z GitHub i zainstalować zamiast tej; Pana/Pani żądania i ustawienia zostają na tym komputerze.
update-open-page = Otwórz stronę pobierania
update-failed = Nie udało się połączyć z GitHub. Sprawdź połączenie z internetem i spróbuj ponownie.
settings-saved = Zapisano.

rule-one_month_from_receipt = Miesiąc od dnia, w którym wniosek dotarł (art. 12 ust. 3 RODO).
rule-moved_to_next_working_day = Ostatni dzień przypadł na weekend lub święto, więc przesuwa się na następny dzień roboczy.
rule-unconfirmed_replies_ignored = Odpowiedzi niepotwierdzone przez Pana/Panią nie są liczone.
rule-acknowledgement_does_not_move_the_date = Potwierdzenie odbioru nie przesuwa terminu.
rule-closed_by_reply = Odpowiedź potwierdzona przez Pana/Panią zamyka wniosek.
rule-overdue = Ostatni dzień minął bez odpowiedzi, która zamyka wniosek.
rule-extension_notice_within_first_month_three_months_total = Firma zgłosiła potrzebę dodatkowego czasu w pierwszym miesiącu: łącznie trzy miesiące.
rule-extension_notice_after_first_month_not_applied = Firma zgłosiła potrzebę dodatkowego czasu po upływie pierwszego miesiąca; nie jest to uwzględniane.
rule-extension_reasons_not_checked = Nie sprawdza się, czy powody przedłużenia są uzasadnione.
rule-id_requested_period_not_running = Firma poprosiła o potwierdzenie tożsamości; żaden termin nie jest liczony, dopóki Pan/Pani go nie przedstawi.
rule-id_requested_new_month_from_proof = Pełny nowy miesiąc liczy się od dnia, w którym przedstawiono potwierdzenie tożsamości.
rule-id_request_effect_on_period_is_unsettled = To, jak prośba o dokument tożsamości wpływa na termin, nie jest przesądzone prawnie; Setaright przyjmuje ostrożną wykładnię.
rule-clarification_waiting_for_your_answer = Firma czeka na Pana/Pani odpowiedź. Pokazany termin zakłada, że czas biegnie dalej; czy pytanie zwrotne go wstrzymuje, nie zostało rozstrzygnięte.
rule-clarification_date_shown_both_ways = Nie jest prawnie przesądzone, czy pytanie zwrotne wstrzymało bieg terminu, dlatego pokazano obie daty: pierwszą, jeśli termin biegł dalej, drugą, jeśli był wstrzymany do czasu Pana/Pani odpowiedzi. Wniosek uznaje się za przeterminowany dopiero po późniejszej z nich.
history-due-paused = Termin, jeśli bieg został wstrzymany
rule-clarification_requested_effect_on_period_not_modelled = Pytanie zwrotne może wpływać na termin; Setaright tego nie uwzględnia.

note-webform = Rekord podaje, że firma przyjmuje wnioski przez swój formularz internetowy.
note-webform-at = Rekord podaje, że firma przyjmuje wnioski przez swój formularz internetowy: { $url }
note-other-medium = Rekord podaje, że firma chce otrzymywać wnioski w formie: { $medium }, a nie e-mailem.
medium-letter = list
medium-fax = faks
note-id-document = Rekord podaje, że ta firma przy każdym wniosku żąda dokumentu tożsamości.
note-wants = Rekord wymienia, czego firma potrzebuje, by Pana/Panią zidentyfikować: { $list }.
note-optional = { $item } (opcjonalnie)
note-special-text = Rekord wskazuje specjalny tekst wniosku projektu Datenanfragen.de ({ $names }). Setaright nie ma tego tekstu; list jest ogólny i powołuje się na RODO.
note-comment = Komentarz w rekordzie: { $comment }
note-scraped = Jakość rekordu: zebrany maszynowo, nie sprawdzony przez człowieka.
note-imported = Jakość rekordu: przejęty z innego zbioru danych.
note-from-list = Z listy: { $source }. Nie sprawdzone przez Setaright.

address-from-directory = katalog firm, rekord „{ $slug }”
address-from-directory-source = katalog firm, rekord „{ $slug }” ({ $source })
address-from-typed = wpisany przez Pana/Panią
address-from-request = adres, na który wysłano wniosek
address-from-reply = nadawca odpowiedzi nr { $number }

text-built-in = Tekst wbudowany, { $kind }, { $language }
text-own = Pana/Pani własny tekst, { $kind }, { $language }
text-edited = { $name }, zmieniony przez Pana/Panią
letter-language-de = niemiecki
letter-language-en = angielski
letter-language-cs = czeski
letter-language-el = grecki
letter-language-es = hiszpański
letter-language-fr = francuski
letter-language-hr = chorwacki
letter-language-it = włoski
letter-language-nl = niderlandzki
letter-language-pt = portugalski
letter-language-ro = rumuński
letter-language-sv = szwedzki

mail-problem-unreachable = Nie udało się połączyć z serwerem. Czy nazwa serwera i port są poprawne i czy komputer jest online?
mail-problem-tls = Nie udało się nawiązać szyfrowanego połączenia.
mail-problem-login = Dostawca odrzucił logowanie: złe hasło, wyłączony IMAP lub wymagane hasło aplikacji.
mail-problem-sending = Odczyt działa, ale serwer wysyłania odrzucił logowanie.
mail-problem-no-password = W magazynie haseł nie ma hasła do tej skrzynki. Proszę usunąć skrzynkę i dodać ją ponownie.
mail-problem-no-store = Na tym komputerze nie ma dostępnego magazynu haseł (w systemie Linux np. GNOME Keyring lub KWallet). Bez niego Setaright nie może przechowywać ani odczytywać hasła czy klucza logowania.
mail-problem-other = Sprawdzenie skrzynki nie powiodło się.
mail-problem-detail = Szczegóły techniczne: { $detail }
provider-unknown = Setaright nie zna nazw serwerów tego dostawcy. Proszę je wpisać w „IMAP / SMTP”.

provider-hint-gmx = Najpierw proszę włączyć dostęp POP3/IMAP w ustawieniach GMX. GMX wyłącza go ponownie po długim nieużywaniu.
provider-hint-webde = Najpierw proszę włączyć dostęp POP3/IMAP w ustawieniach WEB.DE. WEB.DE wyłącza go ponownie po długim nieużywaniu.
provider-hint-gmail = IMAP jest zawsze włączony. Logowanie hasłem wymaga weryfikacji dwuetapowej i hasła aplikacji; Google nie zaleca haseł aplikacji.
provider-hint-icloud = Proszę utworzyć hasło do konkretnej aplikacji dla swojego konta Apple i użyć go tutaj.
provider-hint-t-online = Programy pocztowe wymagają osobnego „Passwort für E-Mail-Programme”, ustawianego w centrum obsługi klienta Telekom.
provider-hint-mailbox = Nazwa użytkownika to główny adres. Przy logowaniu dwuskładnikowym potrzebne jest hasło aplikacji.
provider-hint-posteo = Nazwa użytkownika to pełny adres Posteo. Proszę utworzyć hasło aplikacji i użyć go dla obu serwerów.
provider-hint-microsoft = Microsoft nie przyjmuje już haseł z programów pocztowych (od 16 września 2024). Proszę użyć „Zaloguj się w przeglądarce”: loguje się Pan/Pani na stronie samego Microsoftu. Najpierw w Outlook.com proszę włączyć Ustawienia, Poczta, Przesyłanie dalej i IMAP, „Zezwalaj urządzeniom i aplikacjom na korzystanie z IMAP”.
provider-hint-yahoo = Proszę utworzyć hasło aplikacji w ustawieniach zabezpieczeń konta Yahoo lub AOL i użyć go tutaj.
provider-hint-orange = Podobno: proszę włączyć dostęp POP/IMAP w ustawieniach zabezpieczeń konta (może być potrzebna domowa sieć Livebox) i utworzyć hasło dla zewnętrznych programów pocztowych.
provider-hint-libero = Przy logowaniu dwuetapowym Libero wymaga hasła do konkretnej aplikacji („Password Sicura specifica per app”). Podobno IMAP może być ograniczony w kontach bezpłatnych.
provider-hint-wp = Podobno: proszę włączyć IMAP w Opcje > IMAP/POP; przy logowaniu dwuetapowym użyć hasła dla programów pocztowych.
provider-hint-onet = Podobno: proszę włączyć IMAP w Ustawienia > Konto; przy logowaniu dwuetapowym użyć hasła aplikacji.
provider-hint-interia = Podobno: proszę ustawić „korzystam z programu pocztowego” na TAK. Logowanie dwuetapowe podobno całkowicie blokuje programy pocztowe.
provider-hint-seznam = Przy logowaniu dwuetapowym Seznam wymaga osobnego hasła dostępu dla programów pocztowych. Logowanie w przeglądarce istnieje w Seznam, ale nie ma go jeszcze w Setaright.
provider-hint-tuta = Tuta nie wpuszcza żadnego programu pocztowego do skrzynki. Proszę wybrać „Bez połączenia”: Setaright przygotowuje każdy list, a Pan/Pani wysyła go z Tuta.
provider-hint-proton = Proton wpuszcza programy pocztowe tylko przez Proton Bridge w planach płatnych. Bez niego proszę wybrać „Bez połączenia”.

problem-other = To się nie udało.
problem-detail-not-yours = Ta informacja nie należy do Pana/Pani danych albo i tak jest w każdym liście.
problem-already-sent = Ten list został już wysłany i nie można go zmienić.
problem-saved-for-mail-program = Ten list został zapisany dla Pana/Pani programu pocztowego i nie można go już zmienić. Proszę przygotować nowy szkic.
problem-details-requests-only = Dane można wybierać tylko dla wniosków o dostęp i o usunięcie danych.
problem-draft-edited = Ten list nie zgadza się już ze swoim tekstem: został edytowany albo tekst lub Pana/Pani dane zmieniły się od tego czasu. Proszę przygotować nowy szkic, aby wybrać dane.
problem-answer-gap = W liście nadal jest oznaczone puste miejsce. Najpierw proszę wpisać tam swoją odpowiedź; potem można go wysłać.
problem-no-details-place = Pana/Pani własny tekst listu nie ma miejsca na dodatkowe dane. Proszę wstawić { "{{details}}" } w osobnym wierszu tam, gdzie mają się znaleźć.
problem-letter-needs-name = List wymaga Pana/Pani imienia i nazwiska. Proszę dodać je w „Pana/Pani dane”.
problem-letter-needs-address = List wymaga Pana/Pani adresu pocztowego. Proszę dodać go w „Pana/Pani dane”.
problem-letter-needs-company = List wymaga nazwy firmy.
problem-empty = Proszę najpierw coś wpisać.
problem-detail-kind = Setaright nie zna tego rodzaju danych.
problem-not-email = „{ $value }” nie jest adresem e-mail.
problem-detail-exists = „{ $value }” już istnieje.
problem-directory-empty = Katalog firm jest pusty. Proszę załadować go w „Firmy”.
problem-record-no-email = Katalog nie ma ani adresu e-mail, ani adresu pocztowego dla: { $company }; Setaright nie może do niej napisać. Nic nie przygotowano.
problem-publisher-http = Datenanfragen.de odpowiedziało błędem HTTP { $code }. Nic nie zmieniono.
problem-directory-shrank = Nowa wersja ma tylko { $new } firm wobec obecnych { $now }. Wygląda to na błąd, więc nic nie zmieniono.
problem-directory-unreadable = Nie udało się odczytać opublikowanego katalogu. Nic nie zmieniono.
problem-not-overdue = Ten wniosek nie jest jeszcze po terminie. Przypomnienie jest dostępne po upływie terminu.
problem-no-connection = Skrzynka { $account } nie ma połączenia; Setaright nie może z niej wysyłać. Proszę wysłać list z własnego programu pocztowego.
directory-problem = Nie udało się załadować katalogu. Czy komputer jest online?

ai-read = { $count ->
        [one] Lokalna AI przeczytała jedną odpowiedź, której stałe reguły nie rozstrzygnęły.
        [few] Lokalna AI przeczytała { $count } odpowiedzi, których stałe reguły nie rozstrzygnęły.
        [many] Lokalna AI przeczytała { $count } odpowiedzi, których stałe reguły nie rozstrzygnęły.
       *[other] Lokalna AI przeczytała { $count } odpowiedzi, których stałe reguły nie rozstrzygnęły.
    } Jej sugestie liczą się dopiero po Pana/Pani akceptacji.
ai-no-model = Lokalna AI jest włączona, ale nie skonfigurowano modelu (Ustawienia). To, czego stałe reguły nie rozstrzygnęły, czeka na Pana/Panią bez sugestii.
ai-not-started = Nie udało się uruchomić lokalnej AI. To, czego stałe reguły nie rozstrzygnęły, czeka na Pana/Panią bez sugestii.
ai-model-ready = Model: { $file } ({ $size } GB), na tym komputerze. Jest uruchamiany tylko wtedy, gdy odpowiedź tego wymaga, i potem zatrzymywany.
ai-model-missing = Nie skonfigurowano jeszcze modelu. Proszę pobrać go jednym kliknięciem lub wpisać ścieżkę do pliku modelu (.gguf).
ai-no-runner = Na tym komputerze nie znaleziono programu llama.cpp („llama-server”).
ai-engine-packed = Program AI: llama.cpp { $version }, wbudowany w aplikację.
ai-engine-other = Program AI: llama.cpp { $version }, z { $path }.
ai-model-no-file = Pod ścieżką { $path } nie ma pliku.
ai-model-path = Plik modelu (.gguf)
ai-model-save = Zapisz

letter-record-notes = Co mówi katalog firm
letter-record-notes-hint = Tylko do Pana/Pani wiadomości: Setaright niczego w liście z tego powodu nie zmienia.

mailbox-checked-ispdb = Połączono. Odczyt i wysyłanie działają; w skrzynce nic nie zmieniono. Ustawienia serwera pochodzą z bazy danych Thunderbirda ({ $provider }); właśnie wykonane logowanie je potwierdziło.
mailbox-ispdb-unchecked = Ustawienia serwera pochodzą z bazy danych Thunderbirda ({ $provider }) i nie zostały sprawdzone przez Setaright. Można wpisać inne w „IMAP / SMTP”.

signin-button = Zaloguj się w przeglądarce
signin-microsoft = Zaloguj się przez Outlook.com / Hotmail
signin-google = Zaloguj się przez Gmail
signin-no-address = Dostawca nie podał, jakim adresem się zalogowano. Nic nie zostało zapisane. Wpisz adres powyżej i zaloguj się ponownie.
signin-other-address = Zalogowano jako { $signed }, ale powyżej wpisano { $typed }. Nic nie zostało zapisane. Wyczyść pole albo wpisz adres, którym się zalogowano.
signin-waiting = Oczekiwanie na zalogowanie w przeglądarce …
signin-note = Dla Outlook.com, Hotmail, Live i Gmail: loguje się Pan/Pani na stronie samego dostawcy. Setaright nigdy nie widzi hasła; magazyn haseł przechowuje tylko klucz logowania, który w każdej chwili można cofnąć u dostawcy.
signin-not-offered = Setaright nie ma logowania w przeglądarce dla { $email }. Proszę użyć hasła lub hasła aplikacji.
signin-not-registered = Logowanie przez { $provider } pojawi się, gdy Setaright zostanie tam zarejestrowany jako aplikacja. Do tego czasu proszę wybrać „Bez połączenia” i wysyłać listy z własnego programu pocztowego.
signin-failed = Logowanie w przeglądarce się nie powiodło. Nic nie zapisano.
signin-no-refresh = Dostawca nie wydał trwałego klucza logowania. Nic nie zapisano.
mailbox-signed-in = Zalogowano ({ $provider }). Odczyt i wysyłanie działają; w skrzynce nic nie zmieniono. Setaright nigdy nie widział Pana/Pani hasła.
problem-signin-timeout = Logowanie w przeglądarce nie zostało zakończone w ciągu 5 minut. Nic nie zapisano.
problem-signin-mismatch = Odpowiedź z przeglądarki nie należała do tego logowania. Nic nie zapisano.
problem-signin-refused = Dostawca odrzucił logowanie ({ $code }). Nic nie zapisano.

ai-download = Pobierz model: { $name } ({ $size } GB)
ai-download-licence = Gemma 4 od Google DeepMind, licencja Apache 2.0. Pobierany jest tylko po kliknięciu, prosto z Hugging Face, i sprawdzany przed użyciem. Hugging Face widzi tylko adres tego komputera.
ai-download-progress = Pobrano { $done } z { $total } GB
ai-download-cancel = Zatrzymaj
ai-download-cancelled = Zatrzymano. Następne kliknięcie wznawia pobieranie od miejsca zatrzymania.
ai-download-done = Model pobrany i sprawdzony. Lokalna AI jest gotowa.
ai-download-failed = Nie udało się pobrać modelu.
ai-download-running = Model jest już pobierany.
ai-model-delete = Usuń plik modelu ({ $size } GB)
ai-model-deleted = Plik modelu usunięty.

letter-edit = Zmień tekst
letter-edit-save = Zapisz zmiany
letter-edit-cancel = Anuluj
letter-edit-note = Zmienia Pan/Pani tylko ten jeden list; tekst wbudowany pozostaje bez zmian. Potem przed wysłaniem trzeba przeczytać cały list jeszcze raz.
letter-edit-subject = Temat
letter-edited = List zmieniony. Proszę przeczytać go ponownie w całości.
problem-subject-empty = List wymaga tematu.
problem-body-empty = List wymaga tekstu pod tematem.
problem-placeholder = List nadal zawiera symbole zastępcze z {"{{"}. Proszę wpisać dane wprost.
problem-too-long = List jest zbyt długi.

settings-letter-texts = Teksty listów
own-texts-intro = Każdy wbudowany tekst listu można zastąpić własnym. Jest używany dla wszystkich nowych listów tego rodzaju; listy już przygotowane pozostają bez zmian. Setaright uzupełnia symbole zastępcze podczas przygotowywania listu.
own-text-tag = własny tekst
built-in-text-tag = wbudowany
own-text-edit = Edytuj
own-text-placeholders = Symbole zastępcze, które ten list może uzupełnić:
own-text-save = Zapisz jako mój własny tekst
own-text-reset-button = Użyj ponownie tekstu wbudowanego
own-text-saved = Własny tekst zapisany. Używają go nowe listy tego rodzaju.
own-text-reset = Ponownie używany jest tekst wbudowany.
own-text-note-name = Uwaga: tekst nie zawiera {"{{name}}"}, więc nie podaje, kim Pan/Pani jest.
own-text-note-details = Uwaga: tekst nie zawiera {"{{details}}"}; dane wybrane dla listu (np. dawny adres e-mail) nie mogą się w nim znaleźć.
own-text-note-request-date = Uwaga: przypomnienie nie zawiera {"{{request_date}}"}, więc nie podaje, którego wniosku dotyczy.
problem-unclosed = W tekście jest {"{{"} bez zamykającego {"}}"}.
problem-unknown-placeholder = { $name } nie jest symbolem zastępczym, który ten list może uzupełnić.
check-mail-running = Skrzynki są właśnie odczytywane. Proszę spróbować za chwilę.

recovery-title = Pana/Pani klucz odzyskiwania
recovery-intro = Pana/Pani dane w Setaright są zaszyfrowane. Klucz jest przechowywany w magazynie haseł tego komputera; nie trzeba niczego wpisywać. Proszę zapisać te 24 słowa na papierze i dobrze je przechowywać: tylko z nimi dane można ponownie otworzyć, jeśli magazyn haseł zostanie utracony lub Pan/Pani przejdzie na inny komputer.
recovery-warning = Bez magazynu haseł i bez tych słów Pana/Pani dane nie będą mogły być już odczytane. Nikt nie jest ich wtedy w stanie przywrócić, także my. Oryginały Pana/Pani listów i odpowiedzi pozostają w skrzynce pocztowej.
recovery-confirm-check = Zapisałem(-am) te 24 słowa.
recovery-continue = Dalej
restore-title = Odblokuj dane
restore-intro = Pana/Pani dane są zaszyfrowane, ale ich klucza nie ma w magazynie haseł tego komputera, np. po przejściu na inny komputer. Proszę wpisać 24 słowa, oddzielone spacjami.
restore-button = Odblokuj
restore-done = Odblokowano. Klucz znów jest w magazynie haseł tego komputera.
problem-recovery-invalid = To nie jest 24 prawidłowych słów odzyskiwania. Proszę sprawdzić każde słowo.
problem-recovery-wrong = Te słowa nie otwierają tych danych. Czy należą do innej konfiguracji?

reply-delete = Usuń tę odpowiedź
reply-delete-confirm = Usunąć? Setaright zapomni tę odpowiedź i jej etykietę. Oryginał pozostaje w skrzynce pocztowej.
reply-delete-yes = Tak, usuń
reply-delete-no = Anuluj
reply-deleted = Odpowiedź usunięta. Oryginał nadal jest w skrzynce pocztowej.
settings-stored-replies = Zapisane odpowiedzi
replies-delete-all = Usuń wszystkie zapisane odpowiedzi
replies-delete-all-confirm = Usunąć wszystkie? Setaright zapomni każdą odpowiedź i jej etykietę; wnioski, listy i terminy pozostają. Oryginały pozostają w skrzynkach pocztowych.
replies-deleted-all = { $count ->
        [0] Nie zapisano żadnych odpowiedzi.
        [one] Usunięto jedną odpowiedź.
        [few] Usunięto { $count } odpowiedzi.
        [many] Usunięto { $count } odpowiedzi.
       *[other] Usunięto { $count } odpowiedzi.
    } Oryginały nadal są w skrzynkach pocztowych.
replies-keep-note = Setaright niczego nie usuwa samodzielnie. Odpowiedzi pozostają zapisane, dopóki Pan/Pani ich nie usunie.
search-all-countries = Pokaż także firmy z innych krajów

label-undeliverable = Niedostarczone
label-undeliverable-desc = Serwer pocztowy zgłasza, że wniosku nie można było dostarczyć. Firma mogła go nigdy nie otrzymać.
label-portal_requested = Odsyła do formularza lub portalu
label-portal_requested-desc = Firma prosi o złożenie wniosku przez formularz internetowy, portal lub inny kanał.
rule-undeliverable_period_not_running = Wniosek nie został dostarczony: żaden termin nie biegnie, dopóki Pan/Pani nie wyśle go ponownie.
rule-portal_requested_does_not_move_the_date = Odesłanie do formularza lub portalu nie zmienia terminu.
status-undeliverable = Niedostarczone
extra-title = Więcej list firm
extra-intro = Listy kontaktów w sprawie ochrony danych dla innych krajów, z publicznych źródeł. Lista jest pobierana dopiero po kliknięciu, prosto z miejsca, w którym jest opublikowana, i pozostaje na tym komputerze. Setaright nie sprawdziła jej wpisów; jeśli główny katalog zawiera firmę, używany jest jego wpis.
extra-cnil-name = Francja: organizacje z inspektorem ochrony danych (CNIL)
extra-cnil-about = Około 34 MB. Zachowywane są tylko adresy funkcji, takie jak dpo@; adresy, które mogą wskazywać osobę, oraz numery telefonów są pomijane.
extra-mddr-name = Holandia: My Data Done Right
extra-mddr-about = Około 2 MB, pobierane w małych częściach. Częściowo nieaktualne.
extra-load = Pobierz
extra-reload = Pobierz ponownie
extra-remove = Usuń
extra-loading = Pobieranie … może to potrwać minutę.
extra-have = Organizacje: { $count }. Źródło: { $source }
extra-loaded = Gotowe. Przejęte organizacje: { $count }.
extra-removed = Lista została usunięta z tego komputera.
notices-title = Informacje o oprogramowaniu open source
notices-intro = Setaright powstał z użyciem oprogramowania open source i korzysta z otwartych danych. Oto ich nazwy i licencje.
notices-show = Pokaż
rule-three_months_dsg_ekd = Trzy miesiące od dnia otrzymania wniosku (§ 16 ust. 3 DSG-EKD, kościelna ustawa o ochronie danych).
rule-extension_not_applied_dsg_ekd = Przedłużenie według prawa kościelnego nie jest obliczane: data pozostaje bez zmian.
extra-maybe-newer = data.gouv.fr aktualizuje tę listę co miesiąc; może być dostępna nowsza wersja. Pobierz ją ponownie.
about-title = O Setaright
about-free = Setaright jest bezpłatny i ma otwarty kod źródłowy. Jeśli jest pomocny, można wesprzeć prace nad nim.
about-support = Wesprzyj projekt

## Redesigned screens.
nav-home = Start
ask-company = + Zapytaj firmę
ask-by-name = Szukaj firmy po nazwie
ask-title = Zapytaj firmę
ask-intro = Szukaj po nazwie albo
back-home = ← Start
choose-address = Wybierz adres
connect-title = Które firmy mają Pana/Pani dane?
connect-intro = Połącz skrzynkę używaną do zakupów i kont. Setaright pokaże firmy, które do Pana/Pani piszą. To Pan/Pani wybiera, kto dostanie żądanie.
connect-privacy = Czytane są tylko nadawca i data każdej wiadomości, nigdy treść. Wszystko zostaje na tym komputerze. W Outlook.com i Gmailu logowanie odbywa się na ich stronie; Setaright nigdy nie widzi Pana/Pani hasła.
connect-skip = Pomiń: wybiorę firmy po nazwie
country-home-question = Gdzie Pan/Pani mieszka?
country-others = Inne kraje, w których robi Pan/Pani zakupy lub ma konta
find-in-mailbox = wybierz z firm w swojej skrzynce
found-heading = Firmy, które do Pana/Pani piszą: { $count }
found-scanning-note = Tylko nadawcy i daty. To potrwa około minuty.
found-show-all = Pokaż więcej: { $count }
found-tick = Zaznacz firmy do zapytania. Nic nie jest jeszcze wysyłane.
found-wrote = ostatnio { $date } · wiadomości: { $count }
goes-to = Trafia do { $address }
helper-title = Pomocnik odpowiedzi
helper-use = Używaj pomocnika odpowiedzi
helper-settings-intro = Pomocnik odpowiedzi czyta odpowiedzi firm na tym komputerze i podpowiada, co znaczą. Zawsze potwierdza to Pan/Pani. Żaden e-mail nie opuszcza tego komputera.
helper-offer-title = Przyszła pierwsza odpowiedź
helper-offer-text = Pomocnik może czytać odpowiedzi firm i mówić, co znaczą. Działa na tym komputerze, więc żaden e-mail go nie opuszcza. Jednorazowe pobranie ok. 3 GB.
helper-by-hand = Posortuję sam
helper-download = Pobierz pomocnika odpowiedzi
helper-downloading = Pobieranie pomocnika odpowiedzi …
home-empty-title = Jeszcze brak żądań
home-empty-intro = Znajdź firmy, które do Pana/Pani piszą, albo zapytaj którąś po nazwie.
home-tab-all = Wszystkie
home-tab-needs = Do zrobienia
home-tab-wait = Oczekujące
home-tab-done = Gotowe
later = Później
letter-included = Co jest dołączone
looks-like = To wygląda na
something-else = Nie, to coś innego
what-does-it-say = Co mówi ta odpowiedź?
mailbox-other = Inna skrzynka (WP, Onet, Interia …)
no-email-has-post = Brak zapisanego adresu e-mail. Wpisz adres albo wyślij list pocztą.
no-reply-warning = To wygląda na adres no-reply. Być może nikt nie przeczyta wysłanej tam wiadomości.
prepare-requests = Przygotuj żądania: { $count }
privacy-policy-tip = Wskazówka: polityka prywatności firmy zwykle podaje właściwy adres.
request-kept = Zachowano jako szkic. Szkic jest na stronie Start.
request-n-of = Żądanie { $n } z { $total }
request-skip = Pomiń
search-label = Nazwa firmy
sender-choice = { $address } · wiadomości: { $count }
senders-found = Znalezione w Pana/Pani skrzynce. Wybierz jeden:
settings-more = Więcej
setup-step-of = Krok { $step } z { $steps }
typed-example = np. rodo@firma.example
typed-label = Wyślij żądanie na ten adres e-mail
welcome-title = Odzyskaj swoje dane
welcome-intro = Setaright pyta firmy, co o Panu/Pani wiedzą, albo prosi o usunięcie danych, i pilnuje odpowiedzi. Działa tylko na tym komputerze.
who-title = Kto pyta?
who-intro = Firmy potrzebują imienia, nazwiska i adresu, by znaleźć Pana/Pani dane. Wpisuje się je raz; zostają na tym komputerze.
who-name = Imię i nazwisko
who-street = Ulica i numer
who-postcode = Kod pocztowy
who-town = Miejscowość
who-needed = Wypełnij imię i nazwisko, ulicę i miejscowość.
who-continue = Pokaż żądania
who-optional = Opcjonalnie: dodatkowe dane ułatwiające firmom wyszukanie
who-optional-note = Te dane trafiają do każdego nowego żądania, aby firma mogła znaleźć także starsze wpisy. W każdym żądaniu można je odznaczyć.
who-former = Poprzedni adres
who-former-example = np. ul. Stara 5, 00-001 Warszawa
who-former-note = poprzedni adres
who-other = Inny używany adres e-mail
who-other-example = np. anna1987@wp.pl
write-by-post = Zamiast tego wyślij list pocztą
write-to-address = Napisz żądanie na ten adres
who-now = Imię i nazwisko oraz obecny adres
who-save = Zapisz i sprawdź żądania
who-missing = Uzupełnij to pole.
who-email-bad = To nie jest adres e-mail.
who-remove = Usuń
who-other-addresses = Poprzednie adresy
who-add-address = Dodaj poprzedni adres
who-other-emails = Inne używane adresy e-mail
who-add-email = Dodaj adres e-mail
home-find-button = Znajdź firmy w mojej skrzynce
draft-delete = Usuń to żądanie
draft-delete-confirm = Kliknij ponownie, aby usunąć
draft-delete-note = Nigdy nie zostało wysłane, więc firma o niczym się nie dowie.
draft-deleted = Żądanie usunięte.
draft-delete-sent = Wysłane żądanie zostaje zapisane i nie można go usunąć.
address-from-directory-short = Z katalogu { $source }
request-next-running = Firma ma czas na odpowiedź do { $date }. Gdy odpowiedź nadejdzie, Setaright pokaże ją tutaj.
request-next-reply = Przyszła odpowiedź. Przeczytaj ją i potwierdź, co mówi.
request-next-overdue = Termin minął bez pełnej odpowiedzi. Zwykle następnym krokiem jest przypomnienie.
request-next-waiting = Firma potrzebuje czegoś od Pana/Pani, zanim odpowie. Proszę przeczytać jej ostatnią odpowiedź.
request-next-question = Firma zadała Panu/Pani pytanie. Proszę wpisać odpowiedź w oznaczone miejsce, sprawdzić ją i wysłać. Dopóki nie ma odpowiedzi, Setaright nie może stwierdzić, czy termin firmy biegnie.
request-next-closed = To żądanie jest zamknięte. Nie trzeba nic więcej robić.
reply-to-request = Zobacz żądanie
provider-guide-title = Przed połączeniem: { $provider }
provider-guide-empty = Wpisz powyżej swój adres e-mail, a Setaright pokaże, co najpierw włączyć u dostawcy.
provider-steps-gmx =
    Zaloguj się na komputerze w gmx.net. Kliknij kółko ze swoimi inicjałami, a potem „E-Mail-Einstellungen”.
    W sekcji „E-Mail empfangen” otwórz „POP3/IMAP” i włącz „POP3- und IMAP-Zugriff erlauben”.
    Przy logowaniu dwuetapowym: w „Account verwalten”, „Login & Sicherheit”, „App-Passwörter” utwórz hasło aplikacji i wpisz je poniżej zamiast hasła GMX.
    GMX wyłącza ten dostęp po długim nieużywaniu. Jeśli Setaright później nie może się połączyć, włącz go ponownie.
provider-steps-webde =
    Zaloguj się na komputerze w web.de. Kliknij kółko ze swoimi inicjałami, a potem „E-Mail-Einstellungen”.
    W sekcji „E-Mail empfangen” otwórz „POP3/IMAP” i włącz „POP3- und IMAP-Zugriff erlauben”.
    Przy logowaniu dwuetapowym: w „Account verwalten”, „Login & Sicherheit”, „App-Passwörter” utwórz hasło aplikacji i wpisz je poniżej zamiast hasła WEB.DE.
    WEB.DE wyłącza ten dostęp po długim nieużywaniu. Jeśli Setaright później nie może się połączyć, włącz go ponownie.
provider-steps-gmail =
    Najprościej: użyj przycisku Gmail powyżej. Wtedy hasło nie jest tu potrzebne.
    Aby użyć hasła: włącz weryfikację dwuetapową na koncie Google.
    Utwórz hasło aplikacji na myaccount.google.com/apppasswords i wpisz je poniżej.
provider-steps-icloud =
    Zaloguj się na account.apple.com. Uwierzytelnianie dwupoziomowe musi być włączone.
    W „Sign-In and Security” wybierz „App-Specific Passwords” i utwórz hasło.
    Wpisz to hasło poniżej, a nie hasło do konta Apple.
provider-steps-mailbox =
    W mailbox.org kliknij koło zębate, potem „Alle Einstellungen”, „Sicherheit”, „E-Mail-App-Passwörter”.
    Utwórz hasło dla IMAP i SMTP i wpisz je poniżej. Przy logowaniu dwuetapowym jest wymagane; bez niego działa też zwykłe hasło.
provider-steps-t-online =
    Zaloguj się w Telekom Kundencenter. Otwórz „Profil verwalten”, „Login-Daten”, „Weitere Passwörter”.
    Ustaw tam „Passwort für E-Mail-Programme”. Nie powinno być takie samo jak hasło logowania do Telekom. Wpisz je poniżej.
    Za granicą Telekom pozwala wysyłać i odbierać pocztę tylko we własnej aplikacji Mail lub w E-Mail Center, więc Setaright może się nie połączyć podczas podróży.
provider-steps-posteo =
    W poczcie internetowej Posteo otwórz ustawienia, potem „My account”, „Password and security”.
    W „App passwords” utwórz hasło i potwierdź je hasłem Posteo. Skopiuj je od razu: Posteo pokazuje je tylko raz.
    Wpisz je poniżej. Jeśli włączona jest „dodatkowa ochrona konta e-mail” („additional email account protection”), to hasło jest wymagane; w przeciwnym razie działa też zwykłe hasło Posteo.
provider-steps-yahoo =
    Otwórz stronę zabezpieczeń konta Yahoo: login.yahoo.com/account/security.
    W „External connections” wybierz „Create app password”, nadaj nazwę i wygeneruj hasło.
    Wpisz to hasło poniżej.

suggest-button = Zaproponuj odpowiedzi
suggest-intro = Pomocnik odpowiedzi na tym komputerze może zaproponować odpowiedzi na pytanie firmy. Wybiera Pan/Pani jedną i nadal może ją zmienić. Nic nie jest wysyłane.
suggest-working = Pomocnik czyta pytanie. Może to potrwać minutę.
suggest-pick = Użyj tej odpowiedzi
suggest-not-possible = Odpowiedzi można proponować tylko do niewysłanej odpowiedzi na pytanie firmy.
suggest-no-helper = Pomocnik odpowiedzi jest wyłączony. Aby dostawać propozycje odpowiedzi, proszę włączyć go w ustawieniach albo napisać odpowiedź samodzielnie.
suggest-failed = Tym razem pomocnik nie zdołał zaproponować odpowiedzi. Proszę napisać ją samodzielnie.
