# Machine-translated from en.ftl on 12 November 2026; not yet reviewed by a native speaker.
# Setaright, French. Message IDs are shared by all languages.

app-name = Setaright

## The nine fixed labels for a company's reply, with one line each.
label-auto_reply = Réponse automatique
label-auto_reply-desc = Message d'absence ou accusé de réception automatique.
label-acknowledged = Réception confirmée
label-acknowledged-desc = L'entreprise a reçu la demande, rien de plus.
label-id_requested = Pièce d'identité demandée
label-id_requested-desc = L'entreprise veut une preuve de votre identité.
label-clarification_requested = Question en retour
label-clarification_requested-desc = L'entreprise a besoin d'une précision de votre part.
label-extension_claimed = Délai supplémentaire invoqué
label-extension_claimed-desc = L'entreprise prolonge le délai.
label-answered = Réponse donnée
label-answered-desc = L'entreprise a fourni les informations.
label-refused = Refusée
label-refused-desc = L'entreprise refuse la demande.
label-deleted = Supprimé
label-deleted-desc = L'entreprise confirme la suppression.
label-unclear = Pas clair
label-unclear-desc = Ne correspond à aucune des catégories ci-dessus.

## Kinds of letter.
kind-access = Demande d'accès
kind-erasure = Demande d'effacement
kind-reminder = Relance
kind-id_reply = Réponse à la demande de pièce d'identité
kind-clarification_reply = Réponse à la question de l’entreprise

## Where a request stands.
due-on = Échéance : { $date }
overdue-days = { $days ->
    [one] en retard de { $days } jour
   *[other] en retard de { $days } jours
}
days-left = { $days ->
    [one] { $days } jour restant
   *[other] { $days } jours restants
}
waiting-for-proof = En attente de votre justificatif d'identité
closed = Clôturée
overdue-note = « En retard » indique ce que dit le calendrier, non qu'une entreprise a enfreint la loi.

## Who decided a label.
decided-rules = Règles
decided-model = IA locale
decided-person = Vous
decided-nobody = Personne
confirmed-by-you = confirmé par vous
not-confirmed = non confirmé

## Settings.
setting-local-ai-on = Règles fixes et IA locale
setting-local-ai-off = Règles fixes uniquement, sans IA
setting-mail-check-on-request = Seulement quand je clique sur « Relever le courrier »
setting-mail-check-every-6-hours = À l'ouverture et toutes les 6 heures

## Sending.
send-button = Envoyer à { $company }
read-all-checkbox = J'ai lu toute la demande.
nothing-sent = Rien n'a été envoyé.

## Dates. Months and weekdays by number (1 = January, 1 = Monday).
month-1 = janvier
month-2 = février
month-3 = mars
month-4 = avril
month-5 = mai
month-6 = juin
month-7 = juillet
month-8 = août
month-9 = septembre
month-10 = octobre
month-11 = novembre
month-12 = décembre
month-name-1 = janvier
month-name-2 = février
month-name-3 = mars
month-name-4 = avril
month-name-5 = mai
month-name-6 = juin
month-name-7 = juillet
month-name-8 = août
month-name-9 = septembre
month-name-10 = octobre
month-name-11 = novembre
month-name-12 = décembre
month-short-1 = janv.
month-short-2 = févr.
month-short-3 = mars
month-short-4 = avr.
month-short-5 = mai
month-short-6 = juin
month-short-7 = juil.
month-short-8 = août
month-short-9 = sept.
month-short-10 = oct.
month-short-11 = nov.
month-short-12 = déc.
weekday-1 = lundi
weekday-2 = mardi
weekday-3 = mercredi
weekday-4 = jeudi
weekday-5 = vendredi
weekday-6 = samedi
weekday-7 = dimanche
date-short = { $day } { $month }
date-medium = { $day } { $month } { $year }
date-long = { $weekday } { $day } { $month } { $year }

## Navigation and the top bar.
nav-overview = Vue d'ensemble
nav-new = Nouvelle demande
nav-companies = Entreprises
nav-details = Vos informations
nav-settings = Réglages
check-mail = Relever le courrier
checked-at = Courrier relevé pour la dernière fois à { $time }
checked-never = Courrier pas encore relevé
check-mail-done = { $count ->
    [0] Aucune nouvelle réponse.
    [one] 1 nouvelle réponse.
   *[other] { $count } nouvelles réponses.
}

## Overview.
overview-title = { $count ->
    [0] Rien ne vous attend aujourd'hui
    [one] Une chose vous attend aujourd'hui
   *[other] { $count } choses vous attendent aujourd'hui
}
todo-reply = { $company } a répondu.
todo-reply-suggest = { $company } a répondu. L'IA locale suggère « { $label } ».
todo-reply-when = Réponse du { $date }
todo-reply-action = Lire la réponse
todo-overdue = Le délai chez { $company } est passé le { $date }.
todo-overdue-when = Dernière réponse : { $label }, { $date }
todo-overdue-when-none = Aucune réponse jusqu'ici
todo-overdue-action = Rédiger une relance
todo-answer-action = Rédiger votre réponse
todo-draft = Votre lettre à { $company } n'a pas été envoyée.
todo-draft-when = Brouillon du { $date }
todo-draft-action = Vérifier et envoyer
home-action-view = Voir
your-requests = Vos demandes
count-open-done = En cours { $open }   Terminées { $done }
column-company = Entreprise
column-status = État
today-marker = aujourd'hui
sub-sent = { $kind }, envoyée le { $date }
sub-draft = { $kind }, brouillon du { $date }
lane-not-sent = pas encore envoyée
deadline-on = Échéance : { $date }
status-reply-waits = Une réponse vous attend
status-not-sent = Non envoyée
status-answered-on = le { $date }, { $who }
legend-running = Délai en cours
waiting-for-answer = Attend votre réponse
legend-overdue = Délai dépassé
legend-reply-confirmed = Réponse, confirmée par vous
legend-reply-waiting = Réponse, vous attend
no-requests = Aucune demande pour l'instant. Rédigez-en une sous « Nouvelle demande ».

## Reply review.
reply-title = Réponse de { $company }
reply-meta-from = De
reply-meta-on = Le
reply-meta-subject = Objet
label-heading = Catégorie
ai-suggests = L'IA locale suggère
suggestion-basis = Fondé sur la phrase marquée. Cela ne compte pour rien tant que vous n'êtes pas d'accord.
accept-suggestion = Oui, { $label }
classify-otherwise = Choisir une autre catégorie
confirm-label = Confirmer : { $label }
set-label = Attribuer cette catégorie
marked-note = La phrase marquée est ce sur quoi repose la catégorie.
quote-outside = La citation ne figure pas dans le texte ci-dessus ; elle provient de l'objet ou d'un en-tête : { $quote }
quote-removed-note = Votre propre lettre citée sous la réponse est masquée.
hidden-text-note = Ce courriel cache du texte qu'un logiciel de messagerie n'afficherait pas. Il n'a pas été lu. Il dit :
no-suggestion-note = Les règles fixes n'ont trouvé aucune phrase claire. Veuillez lire la réponse et choisir.
labels-fixed-note = Seules les catégories confirmées déplacent un délai ou clôturent une demande. Les catégories forment une liste fixe ; Setaright ne donne aucun conseil sur la suite à donner.
label-saved = Catégorie enregistrée.
back-to-overview = Vue d'ensemble

## Letter.
letter-not-sent = Pas encore envoyée
letter-sent-on = Envoyée le { $date }
field-to = À
field-from = De
field-subject = Objet
field-address-from = Adresse d'expédition
field-text = Texte de la lettre
letter-whole = Le texte ci-dessus est le message entier. Seuls votre nom, votre adresse, l'entreprise, les dates et les informations que vous avez cochées ont été insérés dans le texte de la lettre ; Setaright n'écrit ni ne modifie aucune phrase.
letter-details-title = Ces informations figurent dans la lettre
letter-details-always = Votre nom et votre adresse actuelle y figurent toujours.
letter-details-minimal = Seulement ce dont l'entreprise a besoin pour vous retrouver. Ce que vous ne cochez pas, elle ne l'apprend pas.
letter-details-none = Aucune autre information enregistrée. Sous « Vos informations », vous pouvez ajouter d'anciennes adresses e-mail et d'anciennes adresses postales.
letter-details-sender = l'adresse à partir de laquelle cette lettre est envoyée
letter-details-updated = La lettre a changé. Veuillez la relire en entier.
goes-via = Elle part de votre boîte aux lettres { $account } ({ $host }).
goes-by-post = Cette entreprise n'a pas d'adresse e-mail dans l'annuaire : la lettre part donc par la poste. Setaright l'enregistre en PDF : imprimez-la, signez-la et postez-la.
pdf-button = Enregistrer en PDF pour l'imprimer
pdf-saved = Enregistrée sous { $file }. Imprimez-la, signez-la et postez-la, puis indiquez le jour de l'envoi.
posted-title = Envoyée ?
posted-intro = Le délai d'un mois court à partir du jour où vous postez la lettre.
posted-label = Postée le
posted-button = Indiquer comme postée
posted-done = Enregistré : postée le { $date }. Le délai court à partir de ce jour.
posted-date-bad = Indiquez le jour où vous avez posté la lettre : pas dans le futur, et pas avant la date de la lettre.
by-post-short = par la poste (lettre à imprimer)
by-post-note = Pas d'adresse e-mail dans l'annuaire : la lettre part par la poste. Setaright en fait un PDF à imprimer.
keep-draft = Garder comme brouillon
must-tick = Cochez d'abord la case : rien n'est envoyé tant que vous n'avez pas lu toute la lettre.
letter-changed = Non envoyée : la lettre a changé après l'ouverture de cet écran. Relisez-la.
letter-sent = Envoyée. Le message est enregistré avec sa demande.

## Countries (ISO codes as the company directory uses them).
country-at = Autriche
country-be = Belgique
country-bg = Bulgarie
country-cy = Chypre
country-cz = Tchéquie
country-de = Allemagne
country-dk = Danemark
country-ee = Estonie
country-es = Espagne
country-fi = Finlande
country-fr = France
country-gr = Grèce
country-hr = Croatie
country-hu = Hongrie
country-ie = Irlande
country-it = Italie
country-lt = Lituanie
country-lu = Luxembourg
country-lv = Lettonie
country-mt = Malte
country-nl = Pays-Bas
country-pl = Pologne
country-pt = Portugal
country-ro = Roumanie
country-se = Suède
country-si = Slovénie
country-sk = Slovaquie
country-is = Islande
country-li = Liechtenstein
country-no = Norvège
country-ch = Suisse
country-gb = Royaume-Uni

## Set-up.
setup-welcome = Bienvenue dans Setaright
setup-intro = Avec lui, vous demandez aux entreprises quelles données elles détiennent sur vous, et vous les faites supprimer. Tout reste sur cet ordinateur.
setup-step-countries = Pays
setup-step-mailboxes = Boîtes aux lettres
setup-step-details = Vos informations
setup-step-ai = IA locale
setup-step-found = Trouver des entreprises (facultatif)
language-menu = Langue
language-machine-short = traduit automatiquement
language-machine-note = Cette langue a été traduite automatiquement et n'a pas encore été vérifiée par un locuteur natif.
countries-title = Où avez-vous des comptes ou des contrats ?
countries-intro = D'abord le pays où vous vivez, puis chaque pays où vous faites des achats, avez un compte ou avez habité.
country-add = Ajouter un pays …
country-home = domicile
directory-title = Annuaire des entreprises
directory-none = Pas encore téléchargé. Datenanfragen.de publie les adresses d'environ 3 000 entreprises pour les demandes relatives à la protection des données, en réutilisation libre (CC0), environ 2 Mo. Le consulter ensuite n'apprend rien à aucun serveur.
directory-have-undated = { $count } entreprises pour vos pays ({ $total } au total).
directory-download = Télécharger l'annuaire
directory-have = { $count } entreprises pour vos pays ({ $total } au total), en date du { $date }.
directory-local-note = L'annuaire reste sur cet ordinateur. Le consulter n'apprend à aucun serveur quelles entreprises vous regardez.
mailboxes-title = Vos boîtes aux lettres
mailboxes-intro = Ajoutez chaque boîte aux lettres que vous avez donnée à des entreprises, y compris les anciennes. Les réponses arrivent là d'où vous avez écrit.
mailboxes-reads-only = Setaright ne lit que les réponses à vos demandes et ne modifie rien : rien n'est supprimé, déplacé ni marqué comme lu.
mailbox-add = Ajouter une boîte aux lettres
mailbox-email = Adresse e-mail
mailbox-password = Mot de passe ou mot de passe d'application
mailbox-password-note = Conservé dans le trousseau de mots de passe de cet ordinateur, jamais dans un fichier.
mailbox-connect = Connecter et vérifier
mailbox-hand-only = Pas de connexion : j'envoie les lettres depuis mon propre logiciel de messagerie
mailbox-checked = Connecté. La lecture et l'envoi fonctionnent ; rien n'a été modifié dans la boîte aux lettres.
mailbox-remove = Retirer
mailbox-none = Aucune boîte aux lettres pour l'instant.
mailbox-not-email = « { $email } » n'est pas une adresse e-mail.
mailbox-email-first = Saisissez d’abord ci-dessus l’adresse e-mail de la boîte, puis cliquez à nouveau.
mailbox-exists = { $email } existe déjà.
mailbox-needs-name = Saisissez d'abord votre nom sous « Vos informations » ; c'est l'expéditeur de chaque lettre.
how-password = mot de passe
how-browser = connexion par le navigateur
how-hand-only = pas de connexion : les lettres sont transmises à votre logiciel de messagerie
details-title = À quoi les entreprises pourraient-elles vous reconnaître ?
details-intro = Les entreprises recherchent dans leurs données à l'aide de ces informations. Une ancienne adresse e-mail oubliée peut être la clé de tout un compte client. Conservées ici uniquement ; une lettre ne contient que ce que vous choisissez.
kind-name = Noms
kind-email = Adresses e-mail
kind-address = Adresses postales
kind-phone = Numéros de téléphone
kind-birthdate = Date de naissance
detail-add = Ajouter
detail-note = Note (facultative)
detail-remove = Retirer
ai-title = Comment classer les réponses ?
ai-on-desc = Les règles fixes reconnaissent les phrases claires. Pour le reste, un modèle de langage sur cet ordinateur lit la réponse et suggère une catégorie, avec la phrase sur laquelle elle repose. Le modèle (3 à 5 Go) reste sur cet ordinateur et ne fonctionne que pendant la lecture d'une réponse ; rien ne quitte l'ordinateur.
ai-off-desc = Les phrases claires sont reconnues ; tout le reste vous est soumis pour lecture et classement. Rien à télécharger.
setup-back = Retour
setup-next = Suivant
setup-finish = Terminer la configuration
setup-later = Vous pouvez tout modifier plus tard sous Réglages.

## New request.
new-title = Nouvelle demande
new-intro = À qui voulez-vous écrire ?
search-company = Rechercher une entreprise ou une marque
search-none = Aucune entreprise trouvée. Essayez un autre nom, ou affichez aussi les entreprises d'autres pays.
search-hint = Recherche uniquement dans l'annuaire de cet ordinateur, pour vos pays.
want-title = Que souhaitez-vous ?
want-access = Dites-moi ce que vous avez
want-access-desc = Quelles données détenez-vous sur moi, d'où viennent-elles et à quoi servent-elles ? (art. 15 du RGPD)
want-erasure = Effacez mes données
want-erasure-desc = Supprimez mes données. (art. 17 du RGPD)
draft-button = Rédiger la demande
no-email-in-record = Cette entreprise n'a ni adresse e-mail ni adresse postale dans l'annuaire ; Setaright ne peut pas lui écrire.
need-mailbox = Ajoutez d'abord une boîte aux lettres (Réglages), afin que la lettre ait un expéditeur.
send-from = Envoyer depuis
send-from-note = La lettre part de cette boîte aux lettres, et la réponse y revient. Le mieux est la boîte dont l'adresse est celle sous laquelle l'entreprise vous connaît.

## One request.
history-title = Historique
history-sent = { $kind } envoyée
history-reply = Réponse : { $label }
history-due = Échéance
history-today = Aujourd'hui
how-computed = Comment cela a été calculé

## Companies.
companies-title = Entreprises
companies-count = { $count } entreprises dans l'annuaire de cet ordinateur.
update-check = Rechercher une nouvelle version
update-current = Vous avez la version actuelle. Rien n'a été téléchargé.
update-new = Nouvelle version du { $date } : { $added } nouvelles, { $changed } modifiées, { $removed } retirées.
update-apply = Prendre la nouvelle version
update-applied = Annuaire mis à jour. Vos propres corrections ont été conservées.

## Finding companies in your mailboxes (optional).
found-title = Trouver des entreprises dans vos boîtes aux lettres
found-intro = Setaright peut chercher quelles entreprises de l'annuaire vous ont écrit. Seuls l'expéditeur et la date de chaque message de la boîte de réception sont lus : ni objet, ni texte, ni pièces jointes. Rien n'est modifié, et le résultat reste sur cet ordinateur jusqu'à ce que vous le supprimiez.
found-scan = Lire les expéditeurs et les dates
found-scan-again = Relire
found-scanning = Lecture des expéditeurs …
found-summary = Le { $date }, l'expéditeur et la date de { $messages ->
        [one] { $messages } message
       *[other] { $messages } messages
    } dans { $mailboxes ->
        [one] une boîte aux lettres
       *[other] { $mailboxes } boîtes aux lettres
    } ont été lus. { $companies ->
        [0] Aucune entreprise de l'annuaire n'en fait partie.
        [one] Parmi eux figure une entreprise de l'annuaire.
       *[other] Parmi eux figurent { $companies } entreprises de l'annuaire.
    }
found-col-company = Entreprise
found-col-wrote-to = A écrit à
found-col-last = Dernier courriel
found-already = Demande existante
found-no-email = Aucune adresse e-mail enregistrée
found-more = … en afficher plus
found-not-preticked = Rien n'est coché à l'avance : vous décidez quelle entreprise reçoit une demande.
found-nothing-sent-title = Rien n'est envoyé ici.
found-nothing-sent = Rien n'est encore envoyé. Vous vérifiez chaque demande avant son envoi.
found-draft-button = Créer les brouillons
found-none-ticked = Veuillez cocher au moins une entreprise.
found-not-in-result = « { $slug } » ne figure pas dans le résultat.
found-drafted = { $count ->
        [0] Aucun brouillon créé.
        [one] Un brouillon créé.
       *[other] { $count } brouillons créés.
    } Rien n'a été envoyé ; les brouillons se trouvent dans la vue d'ensemble.
found-skipped-no-email = Ni adresse e-mail ni adresse postale dans l'annuaire, donc pas de brouillon : { $names }
found-skipped-already = Déjà demandé, donc pas de brouillon : { $names }
found-clear = Supprimer le résultat
found-cleared = Résultat supprimé.
found-empty = Aucune entreprise de l'annuaire trouvée.
found-need-mailbox = Il faut une boîte aux lettres avec une connexion. Setaright ne peut pas lire les boîtes aux lettres sans cela.
found-need-directory = Chargez d'abord l'annuaire des entreprises (étape « Pays », ou sous « Entreprises »).

## Settings.
settings-title = Réglages
settings-language = Langue
settings-countries = Pays
settings-ai = Classement des réponses
settings-mail-check = Nouveau courrier
settings-updates = Mises à jour
update-this-version = Ceci est Setaright { $version }.
update-check-now = Vérifier maintenant
setting-update-check-on-request = Seulement quand je clique sur « Vérifier maintenant »
setting-update-check-weekly = Une fois par semaine, à l’ouverture de l’application
update-privacy = Setaright demande à GitHub uniquement le numéro de la version la plus récente. Rien sur vous ni sur vos demandes n’est envoyé, et rien n’est téléchargé ni installé tout seul.
update-newest = Vous avez la version la plus récente ({ $version }).
update-available = La version { $version } est disponible (vous avez la { $current }). Téléchargez-la sur GitHub et installez-la à la place de celle-ci ; vos demandes et vos réglages restent sur cet ordinateur.
update-open-page = Ouvrir la page de téléchargement
update-failed = GitHub n’a pas pu être joint. Vérifiez la connexion internet et réessayez.
settings-saved = Enregistré.

## How a deadline was worked out, by rule.
rule-one_month_from_receipt = Un mois à partir du jour où la demande est arrivée (art. 12, par. 3, du RGPD).
rule-moved_to_next_working_day = Le dernier jour tombait un week-end ou un jour férié ; il est donc reporté au jour ouvré suivant.
rule-unconfirmed_replies_ignored = Les réponses que vous n'avez pas confirmées ne sont pas prises en compte.
rule-acknowledgement_does_not_move_the_date = Un accusé de réception ne déplace pas la date.
rule-closed_by_reply = Une réponse que vous avez confirmée clôture la demande.
rule-overdue = Le dernier jour est passé sans réponse qui clôture la demande.
rule-extension_notice_within_first_month_three_months_total = L'entreprise a invoqué un délai supplémentaire dans le premier mois : trois mois au total.
rule-extension_notice_after_first_month_not_applied = L'entreprise a invoqué un délai supplémentaire après la fin du premier mois ; cela n'est pas appliqué.
rule-extension_reasons_not_checked = Le bien-fondé des raisons invoquées pour un délai supplémentaire n'est pas vérifié.
rule-id_requested_period_not_running = L'entreprise a demandé une preuve d'identité ; aucune date n'est comptée tant que vous ne l'avez pas fournie.
rule-id_requested_new_month_from_proof = Un nouveau mois complet est compté à partir du jour où vous avez fourni la preuve d'identité.
rule-id_request_effect_on_period_is_unsettled = L'effet d'une demande de pièce d'identité sur le délai n'est pas tranché en droit ; Setaright retient la lecture la plus prudente.
rule-clarification_waiting_for_your_answer = L’entreprise attend votre réponse. Le délai affiché suppose qu’il continue de courir ; il n’est pas tranché en droit si une question en retour le suspend.
rule-clarification_date_shown_both_ways = Il n’est pas tranché en droit si une question en retour a suspendu le délai ; les deux dates sont donc affichées : la première si le délai a continué de courir, la seconde s’il a été suspendu jusqu’à votre réponse. La demande n’est considérée en retard qu’après la plus tardive.
history-due-paused = Échéance si le délai a été suspendu
rule-clarification_requested_effect_on_period_not_modelled = Une question en retour peut avoir un effet sur le délai ; Setaright ne le prend pas en compte.

## Texts the engine reports as fixed kinds (A0c)

note-webform = La fiche indique que l'entreprise reçoit les demandes par son formulaire web.
note-webform-at = La fiche indique que l'entreprise reçoit les demandes par son formulaire web : { $url }
note-other-medium = La fiche indique que l'entreprise souhaite les demandes par { $medium }, et non par e-mail.
medium-letter = courrier postal
medium-fax = télécopie
note-id-document = La fiche indique que cette entreprise demande une pièce d'identité pour chaque demande.
note-wants = La fiche énumère ce dont l'entreprise a besoin pour vous identifier : { $list }.
note-optional = { $item } (facultatif)
note-special-text = La fiche mentionne un texte de demande spécial du projet Datenanfragen.de ({ $names }). Setaright ne dispose pas de ce texte ; la lettre est la lettre générale qui cite le RGPD.
note-comment = Commentaire dans la fiche : { $comment }
note-scraped = Qualité de la fiche : collectée par une machine, non vérifiée par une personne.
note-imported = Qualité de la fiche : reprise d'un autre jeu de données.
note-from-list = Issue de la liste : { $source }. Non vérifiée par Setaright.

address-from-directory = annuaire des entreprises, fiche « { $slug } »
address-from-directory-source = annuaire des entreprises, fiche « { $slug } » ({ $source })
address-from-typed = saisie par vous
address-from-request = l'adresse à laquelle la demande a été envoyée
address-from-reply = expéditeur de la réponse n° { $number }

text-built-in = Texte intégré, { $kind }, { $language }
text-own = Votre propre texte, { $kind }, { $language }
text-edited = { $name }, modifié par vous
letter-language-de = allemand
letter-language-en = anglais
letter-language-cs = tchèque
letter-language-el = grec
letter-language-es = espagnol
letter-language-fr = français
letter-language-hr = croate
letter-language-it = italien
letter-language-nl = néerlandais
letter-language-pt = portugais
letter-language-ro = roumain
letter-language-sv = suédois

mail-problem-unreachable = Le serveur n'a pas pu être joint. Le nom du serveur et le port sont-ils corrects, et l'ordinateur est-il en ligne ?
mail-problem-tls = La connexion chiffrée n'a pas pu être établie.
mail-problem-login = Le fournisseur a refusé la connexion : mot de passe erroné, IMAP désactivé, ou mot de passe d'application nécessaire.
mail-problem-sending = La lecture fonctionne, mais le serveur d'envoi a refusé la connexion.
mail-problem-no-password = Il n'y a pas de mot de passe pour cette boîte aux lettres dans le trousseau de mots de passe. Retirez la boîte aux lettres et ajoutez-la de nouveau.
mail-problem-no-store = Aucun trousseau de mots de passe n'est disponible sur cet ordinateur (sous Linux, par exemple GNOME Keyring ou KWallet). Sans lui, Setaright ne peut ni conserver ni lire un mot de passe ou une clé de connexion.
mail-problem-other = La vérification de la boîte aux lettres a échoué.
mail-problem-detail = Détail technique : { $detail }
provider-unknown = Setaright ne connaît pas les noms de serveurs de ce fournisseur. Saisissez-les sous « IMAP / SMTP ».

provider-hint-gmx = Activez d'abord l'accès POP3/IMAP dans les réglages de GMX. GMX le désactive de nouveau après une longue période sans utilisation.
provider-hint-webde = Activez d'abord l'accès POP3/IMAP dans les réglages de WEB.DE. WEB.DE le désactive de nouveau après une longue période sans utilisation.
provider-hint-gmail = IMAP est toujours activé. Se connecter avec un mot de passe nécessite la validation en deux étapes et un mot de passe d'application ; Google indique que les mots de passe d'application ne sont pas recommandés.
provider-hint-icloud = Créez un mot de passe spécifique à l'application pour votre compte Apple et utilisez-le ici.
provider-hint-t-online = Les logiciels de messagerie ont besoin du mot de passe distinct « Passwort für E-Mail-Programme », défini dans l'espace client Telekom.
provider-hint-mailbox = Le nom d'utilisateur est l'adresse principale. Avec une connexion à deux facteurs, un mot de passe d'application est nécessaire.
provider-hint-posteo = Le nom d'utilisateur est l'adresse Posteo complète. Créez un mot de passe d'application et utilisez-le pour les deux serveurs.
provider-hint-microsoft = Microsoft n'accepte plus les mots de passe des logiciels de messagerie (depuis le 16 septembre 2024). Utilisez « Se connecter par le navigateur » : vous vous connectez sur la page de Microsoft elle-même. D'abord, dans Outlook.com, activez Paramètres, Courrier, Transfert et IMAP, « Autoriser les appareils et applications à utiliser IMAP ».
provider-hint-yahoo = Créez un mot de passe d'application dans les paramètres de sécurité de votre compte Yahoo ou AOL et utilisez-le ici.
provider-hint-orange = D'après les informations disponibles : activez l'accès POP/IMAP dans les paramètres de sécurité du compte (le réseau de votre Livebox à domicile peut être nécessaire) et créez le mot de passe pour les logiciels de messagerie tiers.
provider-hint-libero = Avec la connexion en deux étapes, Libero demande un mot de passe spécifique à l'application (« Password Sicura specifica per app »). D'après les informations disponibles, IMAP peut être limité sur les comptes gratuits.
provider-hint-wp = D'après les informations disponibles : activez IMAP sous Opcje > IMAP/POP ; avec la connexion en deux étapes, utilisez le mot de passe pour les logiciels de messagerie.
provider-hint-onet = D'après les informations disponibles : activez IMAP sous Ustawienia > Konto ; avec la connexion en deux étapes, utilisez un mot de passe d'application.
provider-hint-interia = D'après les informations disponibles : réglez « korzystam z programu pocztowego » sur TAK. D'après les informations disponibles, la connexion en deux étapes bloque complètement les logiciels de messagerie.
provider-hint-seznam = Avec la connexion en deux étapes, Seznam demande un mot de passe d'accès distinct pour les logiciels de messagerie. La connexion par navigateur existe chez Seznam mais n'est pas encore dans Setaright.
provider-hint-tuta = Tuta ne laisse aucun logiciel de messagerie accéder à la boîte aux lettres. Choisissez « Pas de connexion » : Setaright prépare chaque lettre et vous l'envoyez depuis Tuta.
provider-hint-proton = Proton n'autorise les logiciels de messagerie que via Proton Bridge, avec les offres payantes. Sans lui, choisissez « Pas de connexion ».

## What the engine refuses, in your words (A0c).
problem-other = Cela n'a pas fonctionné.
problem-detail-not-yours = Cette information n'est pas l'une des vôtres, ou elle figure de toute façon dans chaque lettre.
problem-already-sent = Cette lettre a déjà été envoyée et ne peut plus être modifiée.
problem-saved-for-mail-program = Cette lettre a été enregistrée pour votre logiciel de messagerie et ne peut plus être modifiée. Faites un nouveau brouillon.
problem-details-requests-only = Les informations ne peuvent être choisies que pour les demandes d'accès et d'effacement.
problem-draft-edited = Cette lettre ne correspond plus à son texte : elle a été modifiée, ou le texte ou vos informations ont changé depuis. Faites un nouveau brouillon pour choisir des informations.
problem-answer-gap = La lettre contient encore l’espace marqué. Écrivez-y d’abord votre réponse ; elle pourra ensuite être envoyée.
problem-no-details-place = Votre propre texte de lettre n'a pas d'emplacement pour d'autres informations. Mettez { "{{details}}" } sur une ligne à part là où elles doivent figurer.
problem-letter-needs-name = La lettre a besoin de votre nom. Ajoutez-le sous « Vos informations ».
problem-letter-needs-address = La lettre a besoin de votre adresse postale. Ajoutez-la sous « Vos informations ».
problem-letter-needs-company = La lettre a besoin du nom de l'entreprise.
problem-empty = Veuillez d'abord saisir quelque chose.
problem-detail-kind = Setaright ne connaît pas ce type d'information.
problem-not-email = « { $value } » n'est pas une adresse e-mail.
problem-detail-exists = « { $value } » existe déjà.
problem-directory-empty = L'annuaire des entreprises est vide. Chargez-le sous « Entreprises ».
problem-record-no-email = L'annuaire n'a ni adresse e-mail ni adresse postale pour { $company } ; Setaright ne peut pas lui écrire. Aucun brouillon n'a été rédigé.
problem-publisher-http = Datenanfragen.de a répondu par l'erreur HTTP { $code }. Rien n'a été modifié.
problem-directory-shrank = La nouvelle version ne compte que { $new } entreprises contre { $now } actuellement. Cela semble défectueux ; rien n'a donc été modifié.
problem-directory-unreadable = L'annuaire publié n'a pas pu être lu. Rien n'a été modifié.
problem-not-overdue = Cette demande n'est pas encore en retard. Une relance est proposée une fois le délai passé.
problem-no-connection = La boîte aux lettres { $account } n'a pas de connexion ; Setaright ne peut pas envoyer depuis celle-ci. Envoyez la lettre depuis votre propre logiciel de messagerie.
directory-problem = L'annuaire n'a pas pu être chargé. L'ordinateur est-il en ligne ?

## Local AI in the app (A6).
ai-read = { $count ->
        [one] L'IA locale a lu une réponse que les règles fixes avaient laissée ouverte.
       *[other] L'IA locale a lu { $count } réponses que les règles fixes avaient laissées ouvertes.
    } Ses suggestions ne comptent qu'une fois que vous les acceptez.
ai-no-model = L'IA locale est activée, mais aucun modèle n'est configuré (Réglages). Ce que les règles fixes ont laissé ouvert vous attend sans suggestion.
ai-not-started = L'IA locale n'a pas pu être démarrée. Ce que les règles fixes ont laissé ouvert vous attend sans suggestion.
ai-model-ready = Modèle : { $file } ({ $size } Go), sur cet ordinateur. Il n'est démarré que lorsqu'une réponse en a besoin, puis arrêté.
ai-model-missing = Aucun modèle configuré pour l'instant. Téléchargez-en un d'un clic, ou saisissez le chemin d'un fichier de modèle (.gguf).
ai-no-runner = Le programme llama.cpp (« llama-server ») est introuvable sur cet ordinateur.
ai-engine-packed = Moteur d’IA : llama.cpp { $version }, intégré à l’application.
ai-engine-other = Moteur d’IA : llama.cpp { $version }, depuis { $path }.
ai-model-no-file = Il n'y a aucun fichier à l'emplacement { $path }.
ai-model-path = Fichier de modèle (.gguf)
ai-model-save = Enregistrer

## Record notes next to a letter (A9).
letter-record-notes = Ce que dit l'annuaire des entreprises
letter-record-notes-hint = À titre d'information seulement : Setaright ne modifie rien dans la lettre à cause de cela.

## Server settings from Thunderbird's database (M6).
mailbox-checked-ispdb = Connecté. La lecture et l'envoi fonctionnent ; rien n'a été modifié dans la boîte aux lettres. Les paramètres du serveur proviennent de la base de données de Thunderbird ({ $provider }) ; la connexion à l'instant les a confirmés.
mailbox-ispdb-unchecked = Les paramètres du serveur proviennent de la base de données de Thunderbird ({ $provider }) et n'ont pas été vérifiés par Setaright. Vous pouvez en saisir d'autres sous « IMAP / SMTP ».

## Browser sign-in in the app (M1).
signin-button = Se connecter par le navigateur
signin-microsoft = Se connecter avec Outlook.com / Hotmail
signin-google = Se connecter avec Gmail
signin-no-address = Le fournisseur n’a pas indiqué avec quelle adresse vous vous êtes connecté. Rien n’a été enregistré. Saisissez l’adresse ci-dessus et reconnectez-vous.
signin-other-address = Vous vous êtes connecté avec { $signed }, mais vous avez saisi { $typed } ci-dessus. Rien n’a été enregistré. Videz le champ ou saisissez l’adresse avec laquelle vous vous êtes connecté.
signin-waiting = En attente de la connexion dans le navigateur …
signin-note = Pour Outlook.com, Hotmail, Live et Gmail : vous vous connectez sur la page du fournisseur lui-même. Setaright ne voit jamais votre mot de passe ; le trousseau de mots de passe ne conserve qu'une clé de connexion, que vous pouvez retirer auprès du fournisseur à tout moment.
signin-not-offered = Setaright n'a pas de connexion par navigateur pour { $email }. Utilisez un mot de passe ou un mot de passe d'application.
signin-not-registered = La connexion avec { $provider } viendra dès que Setaright y sera enregistré comme application. D'ici là, choisissez « Pas de connexion » et envoyez les lettres depuis votre propre logiciel de messagerie.
signin-failed = La connexion par le navigateur n'a pas fonctionné. Rien n'a été enregistré.
signin-no-refresh = Le fournisseur n'a pas donné de clé de connexion durable. Rien n'a été enregistré.
mailbox-signed-in = Connecté ({ $provider }). La lecture et l'envoi fonctionnent ; rien n'a été modifié dans la boîte aux lettres. Setaright n'a jamais vu votre mot de passe.
problem-signin-timeout = La connexion par le navigateur n'a pas été terminée en 5 minutes. Rien n'a été enregistré.
problem-signin-mismatch = La réponse du navigateur n'appartenait pas à cette connexion. Rien n'a été enregistré.
problem-signin-refused = Le fournisseur a refusé la connexion ({ $code }). Rien n'a été enregistré.

## Downloading the model, only on a click (A6).
ai-download = Télécharger le modèle : { $name } ({ $size } Go)
ai-download-licence = Gemma 4 de Google DeepMind, licence Apache 2.0. Il n'est téléchargé que si vous cliquez, directement depuis Hugging Face, et vérifié avant utilisation. Hugging Face ne voit que l'adresse de cet ordinateur.
ai-download-progress = { $done } sur { $total } Go téléchargés
ai-download-cancel = Arrêter
ai-download-cancelled = Arrêté. Le prochain clic reprend là où il s'est arrêté.
ai-download-done = Modèle téléchargé et vérifié. L'IA locale est prête.
ai-download-failed = Le modèle n'a pas pu être téléchargé.
ai-download-running = Un modèle est déjà en cours de téléchargement.
ai-model-delete = Supprimer le fichier de modèle ({ $size } Go)
ai-model-deleted = Fichier de modèle supprimé.

## Changing a letter yourself.
letter-edit = Modifier le texte
letter-edit-save = Enregistrer les modifications
letter-edit-cancel = Annuler
letter-edit-note = Vous ne modifiez que cette lettre ; le texte intégré reste tel quel. Ensuite, vous relisez toute la lettre avant qu'elle puisse être envoyée.
letter-edit-subject = Objet
letter-edited = Lettre modifiée. Veuillez tout relire.
problem-subject-empty = La lettre a besoin d'un objet.
problem-body-empty = La lettre a besoin d'un texte sous l'objet.
problem-placeholder = La lettre contient encore des champs à remplir avec {"{{"}. Écrivez les informations en toutes lettres.
problem-too-long = La lettre est trop longue.

## Your own letter texts.
settings-letter-texts = Textes de lettres
own-texts-intro = Vous pouvez remplacer chaque texte de lettre intégré par le vôtre. Il est utilisé pour toutes les nouvelles lettres de ce type ; les lettres déjà rédigées restent telles quelles. Setaright remplit les champs à compléter lorsqu'il rédige une lettre.
own-text-tag = texte personnel
built-in-text-tag = intégré
own-text-edit = Modifier
own-text-placeholders = Champs que cette lettre peut remplir :
own-text-save = Enregistrer comme mon texte
own-text-reset-button = Réutiliser le texte intégré
own-text-saved = Texte personnel enregistré. Les nouvelles lettres de ce type l'utilisent.
own-text-reset = Le texte intégré est de nouveau utilisé.
own-text-note-name = Remarque : le texte n'utilise pas {"{{name}}"}, il ne dit donc pas qui vous êtes.
own-text-note-details = Remarque : le texte n'utilise pas {"{{details}}"} ; les informations que vous choisissez pour une lettre (par exemple une ancienne adresse e-mail) ne peuvent pas y figurer.
own-text-note-request-date = Remarque : la relance n'utilise pas {"{{request_date}}"}, elle ne dit donc pas de quelle demande il s'agit.
problem-unclosed = Le texte a un {"{{"} sans {"}}"} de fermeture.
problem-unknown-placeholder = { $name } n'est pas un champ que cette lettre peut remplir.
check-mail-running = Les boîtes aux lettres sont en cours de lecture. Réessayez dans un instant.

## Encryption and recovery key.
recovery-title = Votre clé de récupération
recovery-intro = Vos données dans Setaright sont chiffrées. La clé est conservée dans le trousseau de mots de passe de cet ordinateur ; il n'y a rien à saisir. Écrivez ces 24 mots sur papier et gardez-les en lieu sûr : eux seuls permettent de rouvrir vos données si le trousseau de mots de passe est perdu ou si vous changez d'ordinateur.
recovery-warning = Sans le trousseau de mots de passe et sans ces mots, vos données ne peuvent plus être lues. Personne ne peut alors les restaurer, pas même nous. Les originaux de vos lettres et de vos réponses restent dans votre boîte aux lettres.
recovery-confirm-check = J'ai noté les 24 mots.
recovery-continue = Continuer
restore-title = Déverrouiller vos données
restore-intro = Vos données sont chiffrées, mais leur clé n'est pas dans le trousseau de mots de passe de cet ordinateur, par exemple après un changement d'ordinateur. Saisissez vos 24 mots, séparés par des espaces.
restore-button = Déverrouiller
restore-done = Déverrouillé. La clé est de nouveau dans le trousseau de mots de passe de cet ordinateur.
problem-recovery-invalid = Ce ne sont pas 24 mots de récupération valides. Veuillez vérifier chaque mot.
problem-recovery-wrong = Ces mots n'ouvrent pas ces données. Appartiennent-ils à une autre configuration ?

## Deleting stored replies.
reply-delete = Supprimer cette réponse
reply-delete-confirm = La supprimer ? Setaright oublie cette réponse et sa catégorie. L'original reste dans votre boîte aux lettres.
reply-delete-yes = Oui, supprimer
reply-delete-no = Annuler
reply-deleted = Réponse supprimée. L'original est toujours dans votre boîte aux lettres.
settings-stored-replies = Réponses enregistrées
replies-delete-all = Supprimer toutes les réponses enregistrées
replies-delete-all-confirm = Toutes les supprimer ? Setaright oublie chaque réponse et sa catégorie ; vos demandes, lettres et délais restent. Les originaux restent dans vos boîtes aux lettres.
replies-deleted-all = { $count ->
        [0] Aucune réponse n'était enregistrée.
        [one] Une réponse supprimée.
       *[other] { $count } réponses supprimées.
    } Les originaux sont toujours dans vos boîtes aux lettres.
replies-keep-note = Setaright ne supprime rien de lui-même. Les réponses restent enregistrées jusqu'à ce que vous les supprimiez.
search-all-countries = Afficher aussi les entreprises d'autres pays

## Two more fixed labels (L3, 12 Nov 2026).
label-undeliverable = Non remise
label-undeliverable-desc = Un serveur de messagerie signale que la demande n'a pas pu être remise. L'entreprise ne l'a peut-être jamais reçue.
label-portal_requested = Renvoie à un formulaire ou à un portail
label-portal_requested-desc = L'entreprise demande que la demande soit faite par un formulaire web, un portail ou un autre canal.
rule-undeliverable_period_not_running = La demande n'a pas été remise : aucun délai ne court tant que vous ne l'avez pas renvoyée.
rule-portal_requested_does_not_move_the_date = Le renvoi à un formulaire ou à un portail ne change pas le délai.
status-undeliverable = Non remise
extra-title = Autres listes d'entreprises
extra-intro = Listes de contacts de protection des données pour d'autres pays, issues de sources publiques. Une liste n'est téléchargée que lorsque vous cliquez, directement depuis l'endroit où elle est publiée, et reste sur cet ordinateur. Setaright n'a pas vérifié ses entrées ; lorsque l'annuaire principal contient l'entreprise, c'est son entrée qui est utilisée.
extra-cnil-name = France : organismes ayant un délégué à la protection des données (CNIL)
extra-cnil-about = Environ 34 Mo. Seules les adresses d'une fonction, comme dpo@, sont conservées ; les adresses pouvant nommer une personne et les numéros de téléphone sont écartés.
extra-mddr-name = Pays-Bas : My Data Done Right
extra-mddr-about = Environ 2 Mo, récupérés en petites parties. En partie obsolète.
extra-load = Télécharger
extra-reload = Télécharger à nouveau
extra-remove = Supprimer
extra-loading = Téléchargement … cela peut prendre une minute.
extra-have = Organismes : { $count }. Source : { $source }
extra-loaded = Terminé. Organismes repris : { $count }.
extra-removed = La liste a été supprimée de cet ordinateur.
notices-title = Mentions open source
notices-intro = Setaright est construit avec des logiciels open source et utilise des données ouvertes. Voici leurs noms et leurs licences.
notices-show = Afficher
rule-three_months_dsg_ekd = Trois mois à compter du jour où la demande est arrivée (§ 16, al. 3, DSG-EKD, loi ecclésiastique sur la protection des données).
rule-extension_not_applied_dsg_ekd = Une prolongation selon la loi ecclésiastique n'est pas calculée : la date reste inchangée.
extra-maybe-newer = data.gouv.fr met cette liste à jour chaque mois ; une version plus récente est peut-être disponible. Téléchargez-la à nouveau pour l'obtenir.
about-title = À propos de Setaright
about-free = Setaright est gratuit et open source. S'il vous est utile, vous pouvez soutenir son développement.
about-support = Soutenir le projet

## Redesigned screens.
nav-home = Accueil
ask-company = + Écrire à une entreprise
ask-by-name = Chercher une entreprise par son nom
ask-title = Écrire à une entreprise
ask-intro = Cherchez par nom, ou
back-home = ← Accueil
choose-address = Choisir une adresse
connect-title = Quelles entreprises ont vos données ?
connect-intro = Connectez la boîte mail que vous utilisez pour vos achats et vos comptes. Setaright liste les entreprises qui vous écrivent. Vous choisissez qui reçoit une demande.
connect-privacy = Seuls l'expéditeur et la date de chaque message sont lus, jamais le texte. Tout reste sur cet ordinateur. Avec Outlook.com et Gmail, vous vous connectez sur leur propre page ; Setaright ne voit jamais votre mot de passe.
connect-skip = Passer : je choisis les entreprises par leur nom
country-home-question = Où habitez-vous ?
country-others = Autres pays où vous achetez ou avez des comptes
find-in-mailbox = choisir parmi les entreprises de votre boîte mail
found-heading = Entreprises qui vous écrivent : { $count }
found-scanning-note = Expéditeurs et dates seulement. Cela prend environ une minute.
found-show-all = En afficher encore { $count }
found-tick = Cochez celles à qui vous voulez écrire. Rien n'est encore envoyé.
found-wrote = dernier message le { $date } · messages : { $count }
goes-to = Envoyé à { $address }
helper-title = Assistant de réponse
helper-use = Utiliser l'assistant de réponse
helper-settings-intro = L'assistant de réponse lit les réponses des entreprises sur cet ordinateur et propose ce qu'elles signifient. Vous confirmez toujours. Aucun e-mail ne quitte cet ordinateur.
helper-offer-title = Votre première réponse est arrivée
helper-offer-text = Un assistant de réponse peut lire les réponses des entreprises et vous dire ce qu'elles signifient. Il fonctionne sur cet ordinateur : aucun e-mail ne le quitte. Un téléchargement d'environ 3 Go.
helper-by-hand = Je trie moi-même
helper-download = Télécharger l'assistant de réponse
helper-downloading = Téléchargement de l'assistant de réponse …
home-empty-title = Pas encore de demande
home-empty-intro = Trouvez les entreprises qui vous écrivent, ou écrivez à l'une d'elles par son nom.
home-tab-all = Toutes
home-tab-needs = Pour vous
home-tab-wait = En attente
home-tab-done = Terminées
later = Plus tard
letter-included = Ce qui est inclus
looks-like = Cela ressemble à
something-else = Non, c'est autre chose
what-does-it-say = Que dit cette réponse ?
mailbox-other = Autre boîte mail (Orange, Free, Laposte …)
no-email-has-post = Aucune adresse e-mail n'est enregistrée. Saisissez-en une, ou envoyez une lettre par la poste.
no-reply-warning = Cela ressemble à une adresse no-reply. Personne ne lira peut-être ce que vous y envoyez.
prepare-requests = Préparer les demandes : { $count }
privacy-policy-tip = Astuce : la politique de confidentialité de l'entreprise indique généralement la bonne adresse.
request-kept = Gardée en brouillon. Vous la retrouvez sur l'accueil.
request-n-of = Demande { $n } sur { $total }
request-skip = Passer
search-label = Nom de l'entreprise
sender-choice = { $address } · messages : { $count }
senders-found = Trouvées dans votre boîte mail. Choisissez-en une :
settings-more = Plus
setup-step-of = Étape { $step } sur { $steps }
typed-example = p. ex. privacy@entreprise.example
typed-label = Envoyer la demande à cette adresse e-mail
welcome-title = Reprenez vos données
welcome-intro = Setaright demande aux entreprises ce qu'elles savent de vous, ou leur demande de l'effacer, et suit leurs réponses. Il fonctionne uniquement sur cet ordinateur.
who-title = Qui fait la demande ?
who-intro = Les entreprises ont besoin de votre nom et de votre adresse pour vous retrouver. Vous les saisissez une fois ; ils restent sur cet ordinateur.
who-name = Nom complet
who-street = Rue et numéro
who-postcode = Code postal
who-town = Ville
who-needed = Veuillez remplir le nom, la rue et la ville.
who-continue = Afficher les demandes
who-optional = Facultatif : aider les entreprises à vous retrouver
who-optional-note = Ces informations figurent dans chaque nouvelle demande, pour que l'entreprise retrouve aussi d'anciennes données. Vous pouvez les décocher pour chaque demande.
who-former = Une ancienne adresse
who-former-example = p. ex. 5 rue Ancienne, 75000 Paris
who-former-note = ancienne adresse
who-other = Une autre adresse e-mail que vous avez utilisée
who-other-example = p. ex. marie1987@hotmail.fr
write-by-post = Envoyer plutôt une lettre par la poste
write-to-address = Écrire une demande à cette adresse
who-now = Votre nom et votre adresse actuelle
who-save = Enregistrer et vérifier les demandes
who-missing = Veuillez remplir ce champ.
who-email-bad = Ce n'est pas une adresse e-mail.
who-remove = Retirer
who-other-addresses = Adresses où vous avez vécu
who-add-address = Ajouter une ancienne adresse
who-other-emails = Autres adresses e-mail utilisées
who-add-email = Ajouter une adresse e-mail
home-find-button = Trouver les entreprises dans ma boîte
draft-delete = Supprimer cette demande
draft-delete-confirm = Cliquez encore pour supprimer
draft-delete-note = Elle n'a jamais été envoyée : l'entreprise n'en sait rien.
draft-deleted = Demande supprimée.
draft-delete-sent = Une demande envoyée reste enregistrée et ne peut pas être supprimée.
address-from-directory-short = Depuis l’annuaire { $source }
request-next-running = L’entreprise a jusqu’au { $date } pour répondre. Setaright affichera la réponse ici.
request-next-reply = Une réponse est arrivée. Lisez-la et confirmez ce qu’elle dit.
request-next-overdue = Le délai est dépassé sans réponse complète. Une relance est l’étape habituelle.
request-next-waiting = L’entreprise attend quelque chose de vous avant de répondre. Lisez sa dernière réponse.
request-next-question = L’entreprise vous a posé une question. Rédigez votre réponse, écrivez-la dans l’espace marqué, vérifiez-la et envoyez-la. Tant que vous n’avez pas répondu, Setaright ne peut pas savoir si le délai de l’entreprise court.
request-next-closed = Cette demande est close. Il n’y a plus rien à faire.
reply-to-request = Voir la demande
provider-guide-title = Avant de connecter { $provider }
provider-guide-empty = Saisissez votre adresse e-mail ci-dessus : Setaright indique alors ce qu’il faut d’abord activer chez votre fournisseur.
provider-steps-gmx =
    Connectez-vous à gmx.net sur un ordinateur. Cliquez sur le cercle avec vos initiales, puis sur « E-Mail-Einstellungen ».
    Sous « E-Mail empfangen », ouvrez « POP3/IMAP » et activez « POP3- und IMAP-Zugriff erlauben ».
    Avec la connexion à deux facteurs : sous « Account verwalten », « Login & Sicherheit », « App-Passwörter », créez un mot de passe d’application et saisissez-le ci-dessous à la place de votre mot de passe GMX.
    GMX désactive cet accès après une longue inutilisation. Si Setaright ne peut plus se connecter, réactivez-le.
provider-steps-webde =
    Connectez-vous à web.de sur un ordinateur. Cliquez sur le cercle avec vos initiales, puis sur « E-Mail-Einstellungen ».
    Sous « E-Mail empfangen », ouvrez « POP3/IMAP » et activez « POP3- und IMAP-Zugriff erlauben ».
    Avec la connexion à deux facteurs : sous « Account verwalten », « Login & Sicherheit », « App-Passwörter », créez un mot de passe d’application et saisissez-le ci-dessous à la place de votre mot de passe WEB.DE.
    WEB.DE désactive cet accès après une longue inutilisation. Si Setaright ne peut plus se connecter, réactivez-le.
provider-steps-gmail =
    Le plus simple : utilisez le bouton Gmail ci-dessus. Aucun mot de passe n’est alors nécessaire.
    Pour un mot de passe à la place : activez la validation en deux étapes dans votre compte Google.
    Créez un mot de passe d’application sur myaccount.google.com/apppasswords et saisissez-le ci-dessous.
provider-steps-icloud =
    Connectez-vous à account.apple.com. L’identification à deux facteurs doit être activée.
    Sous « Sign-In and Security », choisissez « App-Specific Passwords » et créez-en un.
    Saisissez ce mot de passe ci-dessous, pas celui de votre compte Apple.
provider-steps-mailbox =
    Dans mailbox.org, cliquez sur la roue dentée, puis « Alle Einstellungen », « Sicherheit », « E-Mail-App-Passwörter ».
    Créez un mot de passe pour IMAP et SMTP et saisissez-le ci-dessous. Avec la connexion à deux facteurs, il est indispensable ; sinon, votre mot de passe habituel fonctionne aussi.
provider-steps-t-online =
    Connectez-vous au Kundencenter de Telekom. Ouvrez « Profil verwalten », « Login-Daten », « Weitere Passwörter ».
    Définissez-y le « Passwort für E-Mail-Programme ». Il ne doit pas être identique à votre mot de passe de connexion Telekom. Saisissez-le ci-dessous.
    Depuis l’étranger, Telekom ne permet d’envoyer et de recevoir du courrier que dans sa propre application Mail ou dans l’E-Mail Center, si bien que Setaright peut ne pas se connecter pendant vos déplacements.
provider-steps-posteo =
    Dans le webmail de Posteo, ouvrez les paramètres, puis « My account », « Password and security ».
    Sous « App passwords », créez-en un et confirmez avec votre mot de passe Posteo. Copiez-le tout de suite : Posteo ne l’affiche qu’une seule fois.
    Saisissez-le ci-dessous. Si la « protection supplémentaire du compte e-mail » (additional email account protection) est activée, vous en avez besoin ; sinon, votre mot de passe Posteo habituel fonctionne aussi.
provider-steps-yahoo =
    Ouvrez la page de sécurité de votre compte Yahoo : login.yahoo.com/account/security.
    Sous « External connections », choisissez « Create app password », donnez-lui un nom et générez-le.
    Saisissez ce mot de passe ci-dessous.

suggest-button = Suggérer des réponses
suggest-intro = L’assistant de cet ordinateur peut suggérer des réponses à la question de l’entreprise. Vous en choisissez une et pouvez encore la modifier. Rien n’est envoyé.
suggest-working = L’assistant lit la question. Cela peut prendre une minute.
suggest-pick = Utiliser cette réponse
suggest-not-possible = Des réponses ne peuvent être suggérées que pour une réponse non envoyée à la question d’une entreprise.
suggest-no-helper = L’assistant de réponse n’est pas activé. Activez-le dans les réglages pour obtenir des réponses suggérées, ou rédigez la réponse vous-même.
suggest-failed = L’assistant n’a pas pu suggérer de réponse cette fois. Veuillez la rédiger vous-même.
