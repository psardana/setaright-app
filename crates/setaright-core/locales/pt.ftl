# Machine-translated from en.ftl on 12 November 2026; not yet reviewed by a native speaker.
# Setaright, Portuguese (Portugal). Message IDs are shared by all languages.

app-name = Setaright

## The nine fixed labels for a company's reply, with one line each.
label-auto_reply = Resposta automática
label-auto_reply-desc = Aviso de ausência ou aviso de receção automático.
label-acknowledged = Receção confirmada
label-acknowledged-desc = A empresa recebeu o pedido, nada mais.
label-id_requested = Identificação pedida
label-id_requested-desc = A empresa quer uma prova de quem é.
label-clarification_requested = Pergunta de volta
label-clarification_requested-desc = A empresa precisa de um dado seu.
label-extension_claimed = Prorrogação invocada
label-extension_claimed-desc = A empresa prolonga o prazo.
label-answered = Respondido
label-answered-desc = A empresa forneceu as informações.
label-refused = Recusado
label-refused-desc = A empresa recusa o pedido.
label-deleted = Apagados
label-deleted-desc = A empresa confirma o apagamento.
label-unclear = Pouco claro
label-unclear-desc = Não se enquadra em nenhuma das anteriores.

## Kinds of letter.
kind-access = Pedido de acesso
kind-erasure = Pedido de apagamento
kind-reminder = Lembrete
kind-id_reply = Resposta ao pedido de identificação
kind-clarification_reply = Resposta à pergunta da empresa

## Where a request stands.
due-on = Prazo: { $date }
overdue-days = { $days ->
    [one] com { $days } dia de atraso
   *[other] com { $days } dias de atraso
}
days-left = { $days ->
    [one] falta { $days } dia
   *[other] faltam { $days } dias
}
waiting-for-proof = À espera da sua prova de identidade
closed = Encerrado
overdue-note = «Em atraso» indica o que diz o calendário, não que uma empresa tenha infringido a lei.

## Who decided a label.
decided-rules = Regras
decided-model = IA local
decided-person = O próprio
decided-nobody = Ninguém
confirmed-by-you = confirmado por si
not-confirmed = não confirmado

## Settings.
setting-local-ai-on = Regras fixas e IA local
setting-local-ai-off = Só regras fixas, sem IA
setting-mail-check-on-request = Só quando clico em «Verificar correio»
setting-mail-check-every-6-hours = Ao abrir e de 6 em 6 horas

## Sending.
send-button = Enviar a { $company }
read-all-checkbox = Li o pedido inteiro.
nothing-sent = Não foi enviado nada.

## Dates. Months and weekdays by number (1 = January, 1 = Monday).
month-1 = janeiro
month-2 = fevereiro
month-3 = março
month-4 = abril
month-5 = maio
month-6 = junho
month-7 = julho
month-8 = agosto
month-9 = setembro
month-10 = outubro
month-11 = novembro
month-12 = dezembro
month-name-1 = janeiro
month-name-2 = fevereiro
month-name-3 = março
month-name-4 = abril
month-name-5 = maio
month-name-6 = junho
month-name-7 = julho
month-name-8 = agosto
month-name-9 = setembro
month-name-10 = outubro
month-name-11 = novembro
month-name-12 = dezembro
month-short-1 = jan
month-short-2 = fev
month-short-3 = mar
month-short-4 = abr
month-short-5 = mai
month-short-6 = jun
month-short-7 = jul
month-short-8 = ago
month-short-9 = set
month-short-10 = out
month-short-11 = nov
month-short-12 = dez
weekday-1 = segunda-feira
weekday-2 = terça-feira
weekday-3 = quarta-feira
weekday-4 = quinta-feira
weekday-5 = sexta-feira
weekday-6 = sábado
weekday-7 = domingo
date-short = { $day } { $month }
date-medium = { $day } { $month } { $year }
date-long = { $weekday }, { $day } { $month } { $year }

## Navigation and the top bar.
nav-overview = Resumo
nav-new = Novo pedido
nav-companies = Empresas
nav-details = Os seus dados
nav-settings = Definições
check-mail = Verificar correio
checked-at = Correio verificado pela última vez às { $time }
checked-never = Correio ainda não verificado
check-mail-done = { $count ->
    [0] Sem respostas novas.
    [one] 1 resposta nova.
   *[other] { $count } respostas novas.
}

## Overview.
overview-title = { $count ->
    [0] Hoje nada precisa de si
    [one] Hoje uma coisa precisa de si
   *[other] Hoje { $count } coisas precisam de si
}
todo-reply = { $company } respondeu.
todo-reply-suggest = { $company } respondeu. A IA local sugere «{ $label }».
todo-reply-when = Resposta de { $date }
todo-reply-action = Ler a resposta
todo-overdue = O prazo em { $company } terminou em { $date }.
todo-overdue-when = Última resposta: { $label }, { $date }
todo-overdue-when-none = Ainda sem resposta
todo-overdue-action = Redigir um lembrete
todo-answer-action = Redija a sua resposta
todo-draft = A sua carta a { $company } não foi enviada.
todo-draft-when = Rascunho de { $date }
todo-draft-action = Verificar e enviar
home-action-view = Ver
your-requests = Os seus pedidos
count-open-done = Em aberto { $open }   Concluídos { $done }
column-company = Empresa
column-status = Estado
today-marker = hoje
sub-sent = { $kind }, enviado em { $date }
sub-draft = { $kind }, rascunho de { $date }
lane-not-sent = ainda não enviado
deadline-on = Prazo: { $date }
status-reply-waits = Uma resposta espera por si
status-not-sent = Não enviado
status-answered-on = em { $date }, { $who }
legend-running = Prazo a decorrer
waiting-for-answer = À espera da sua resposta
legend-overdue = Prazo ultrapassado
legend-reply-confirmed = Resposta, confirmada por si
legend-reply-waiting = Resposta, espera por si
no-requests = Ainda não há pedidos. Redija um em «Novo pedido».

## Reply review.
reply-title = Resposta de { $company }
reply-meta-from = De
reply-meta-on = Em
reply-meta-subject = Assunto
label-heading = Etiqueta
ai-suggests = A IA local sugere
suggestion-basis = Baseado na frase assinalada. Não conta para nada até estar de acordo.
accept-suggestion = Sim, { $label }
classify-otherwise = Escolher outra etiqueta
confirm-label = Confirmar: { $label }
set-label = Atribuir esta etiqueta
marked-note = A frase assinalada é aquilo em que a etiqueta se baseia.
quote-outside = A citação não está no texto acima; vem do assunto ou de um cabeçalho: { $quote }
quote-removed-note = A sua própria carta citada por baixo da resposta está oculta.
hidden-text-note = Este e-mail esconde texto que um programa de correio não mostraria. Não foi lido. Diz:
no-suggestion-note = As regras fixas não encontraram nenhuma frase clara. Leia a resposta e escolha.
labels-fixed-note = Só as etiquetas confirmadas mudam um prazo ou encerram um pedido. As etiquetas são uma lista fixa; o Setaright não dá conselhos sobre o que fazer a seguir.
label-saved = Etiqueta guardada.
back-to-overview = Resumo

## Letter.
letter-not-sent = Ainda não enviada
letter-sent-on = Enviada em { $date }
field-to = Para
field-from = De
field-subject = Assunto
field-address-from = Endereço de origem
field-text = Texto da carta
letter-whole = O texto acima é a mensagem completa. Só o seu nome, a sua morada, a empresa, as datas e os dados que assinalou foram inseridos no texto da carta; o Setaright não escreve nem altera frases.
letter-details-title = Estes dados vão na carta
letter-details-always = O seu nome e a sua morada atual vão sempre.
letter-details-minimal = Só o que a empresa precisa para o encontrar. O que não assinalar, ela não fica a saber.
letter-details-none = Não há mais dados guardados. Em «Os seus dados» pode acrescentar endereços de e-mail antigos e moradas anteriores.
letter-details-sender = o endereço a partir do qual esta carta é enviada
letter-details-updated = A carta mudou. Volte a lê-la por inteiro.
goes-via = Sai da sua caixa de correio { $account } ({ $host }).
goes-by-post = Esta empresa não tem endereço de e-mail no diretório, por isso a carta segue por correio. O Setaright guarda-a em PDF: imprima-a, assine-a e envie-a.
pdf-button = Guardar em PDF para imprimir
pdf-saved = Guardada como { $file }. Imprima-a, assine-a e envie-a; depois registe o dia em que a enviou.
posted-title = Enviada?
posted-intro = O prazo de um mês conta a partir do dia em que envia a carta.
posted-label = Enviada em
posted-button = Registar como enviada
posted-done = Registado: enviada em { $date }. O prazo conta a partir desse dia.
posted-date-bad = Indique o dia em que enviou a carta: não no futuro nem antes da data da carta.
by-post-short = por correio (carta para imprimir)
by-post-note = Sem endereço de e-mail no diretório: a carta segue por correio. O Setaright faz um PDF para imprimir.
keep-draft = Manter como rascunho
must-tick = Assinale primeiro a caixa: nada é enviado sem ter lido a carta inteira.
letter-changed = Não enviada: a carta mudou depois de este ecrã ter sido aberto. Volte a lê-la.
letter-sent = Enviada. A mensagem fica registada com o seu pedido.

## Countries (ISO codes as the company directory uses them).
country-at = Áustria
country-be = Bélgica
country-bg = Bulgária
country-cy = Chipre
country-cz = Chéquia
country-de = Alemanha
country-dk = Dinamarca
country-ee = Estónia
country-es = Espanha
country-fi = Finlândia
country-fr = França
country-gr = Grécia
country-hr = Croácia
country-hu = Hungria
country-ie = Irlanda
country-it = Itália
country-lt = Lituânia
country-lu = Luxemburgo
country-lv = Letónia
country-mt = Malta
country-nl = Países Baixos
country-pl = Polónia
country-pt = Portugal
country-ro = Roménia
country-se = Suécia
country-si = Eslovénia
country-sk = Eslováquia
country-is = Islândia
country-li = Listenstaine
country-no = Noruega
country-ch = Suíça
country-gb = Reino Unido

## Set-up.
setup-welcome = Bem-vindo ao Setaright
setup-intro = Com ele, pergunta às empresas que dados têm sobre si e manda apagá-los. Tudo fica neste computador.
setup-step-countries = Países
setup-step-mailboxes = Caixas de correio
setup-step-details = Os seus dados
setup-step-ai = IA local
setup-step-found = Encontrar empresas (opcional)
language-menu = Idioma
language-machine-short = tradução automática
language-machine-note = Este idioma foi traduzido automaticamente e ainda não foi verificado por um falante nativo.
countries-title = Onde tem contas ou contratos?
countries-intro = Primeiro o país onde vive, depois cada país onde faz compras, tem uma conta ou já viveu.
country-add = Adicionar um país …
country-home = residência
directory-title = Diretório de empresas
directory-none = Ainda não descarregado. O Datenanfragen.de publica os endereços de cerca de 3000 empresas para pedidos de proteção de dados, de reutilização livre (CC0), cerca de 2 MB. Pesquisar depois nele não diz nada a nenhum servidor.
directory-have-undated = { $count } empresas para os seus países ({ $total } no total).
directory-download = Descarregar o diretório
directory-have = { $count } empresas para os seus países ({ $total } no total), com data de { $date }.
directory-local-note = O diretório fica neste computador. Pesquisar nele não diz a nenhum servidor que empresas está a consultar.
mailboxes-title = As suas caixas de correio
mailboxes-intro = Adicione todas as caixas de correio que deu a empresas, também as antigas. As respostas chegam a onde escreveu.
mailboxes-reads-only = O Setaright só lê as respostas aos seus pedidos e não altera nada: nada é apagado, movido ou marcado como lido.
mailbox-add = Adicionar uma caixa de correio
mailbox-email = Endereço de e-mail
mailbox-password = Palavra-passe ou palavra-passe de aplicação
mailbox-password-note = Guardada no cofre de palavras-passe deste computador, nunca num ficheiro.
mailbox-connect = Ligar e verificar
mailbox-hand-only = Sem ligação: envio as cartas a partir do meu próprio programa de correio
mailbox-checked = Ligado. A leitura e o envio funcionam; nada foi alterado na caixa de correio.
mailbox-remove = Remover
mailbox-none = Ainda não há nenhuma caixa de correio.
mailbox-not-email = «{ $email }» não é um endereço de e-mail.
mailbox-email-first = Escreva primeiro acima o endereço de e-mail da caixa e depois clique de novo.
mailbox-exists = { $email } já existe.
mailbox-needs-name = Introduza primeiro o seu nome em «Os seus dados»; é o remetente de cada carta.
how-password = palavra-passe
how-browser = início de sessão no navegador
how-hand-only = sem ligação: as cartas são passadas ao seu programa de correio
details-title = Por que dados o podem reconhecer as empresas?
details-intro = As empresas pesquisam nos seus dados com estes dados. Um endereço de e-mail antigo e esquecido pode ser a chave de toda uma conta de cliente. Guardados só aqui; uma carta leva apenas o que escolher.
kind-name = Nomes
kind-email = Endereços de e-mail
kind-address = Moradas
kind-phone = Números de telefone
kind-birthdate = Data de nascimento
detail-add = Adicionar
detail-note = Nota (opcional)
detail-remove = Remover
ai-title = Como devem ser etiquetadas as respostas?
ai-on-desc = As regras fixas reconhecem frases claras. Para o resto, um modelo de linguagem neste computador lê a resposta e sugere uma etiqueta, com a frase em que se baseia. O modelo (3 a 5 GB) fica neste computador e só funciona enquanto lê uma resposta; nada sai do computador.
ai-off-desc = As frases claras são reconhecidas; tudo o resto chega até si para ler e etiquetar. Nada para descarregar.
setup-back = Voltar
setup-next = Seguinte
setup-finish = Concluir a configuração
setup-later = Pode alterar tudo mais tarde em Definições.

## New request.
new-title = Novo pedido
new-intro = A quem quer escrever?
search-company = Procurar uma empresa ou marca
search-none = Nenhuma empresa encontrada. Experimente outro nome ou mostre também empresas de outros países.
search-hint = A pesquisa é feita só no diretório deste computador, para os seus países.
want-title = O que pretende?
want-access = Digam-me o que têm
want-access-desc = Que dados têm sobre mim, de onde vêm e para quê? (art. 15.º do RGPD)
want-erasure = Apaguem os meus dados
want-erasure-desc = Apaguem os meus dados. (art. 17.º do RGPD)
draft-button = Escrever o pedido
no-email-in-record = Esta empresa não tem no diretório nem endereço de e-mail nem endereço postal; o Setaright não lhe pode escrever.
need-mailbox = Adicione primeiro uma caixa de correio (Definições), para que a carta tenha remetente.
send-from = Enviar a partir de
send-from-note = A carta sai desta caixa de correio e a resposta volta para ela. O melhor é a caixa com o endereço pelo qual a empresa o conhece.

## One request.
history-title = Histórico
history-sent = { $kind } enviado
history-reply = Resposta: { $label }
history-due = Prazo
history-today = Hoje
how-computed = Como foi calculado

## Companies.
companies-title = Empresas
companies-count = { $count } empresas no diretório deste computador.
update-check = Procurar uma versão nova
update-current = Tem a versão atual. Nada foi descarregado.
update-new = Versão nova de { $date }: { $added } novas, { $changed } alteradas, { $removed } removidas.
update-apply = Usar a versão nova
update-applied = Diretório atualizado. As suas próprias correções foram mantidas.

## Finding companies in your mailboxes (optional).
found-title = Encontrar empresas nas suas caixas de correio
found-intro = O Setaright pode procurar quais as empresas do diretório que lhe escreveram. Só são lidos o remetente e a data de cada mensagem da caixa de entrada: nem assunto, nem texto, nem anexos. Nada é alterado, e o resultado fica neste computador até o apagar.
found-scan = Ler remetentes e datas
found-scan-again = Ler de novo
found-scanning = A ler remetentes …
found-summary = Em { $date }, foram lidos o remetente e a data de { $messages ->
        [one] { $messages } mensagem
       *[other] { $messages } mensagens
    } em { $mailboxes ->
        [one] uma caixa de correio
       *[other] { $mailboxes } caixas de correio
    }. { $companies ->
        [0] Entre elas não há nenhuma empresa do diretório.
        [one] Entre elas há uma empresa do diretório.
       *[other] Entre elas há { $companies } empresas do diretório.
    }
found-col-company = Empresa
found-col-wrote-to = Escreveu para
found-col-last = Último e-mail
found-already = Pedido já existente
found-no-email = Sem endereço de e-mail registado
found-more = … mostrar mais
found-not-preticked = Nada vem assinalado de antemão: é você quem decide a que empresa vai um pedido.
found-nothing-sent-title = Aqui não se envia nada.
found-nothing-sent = Ainda nada é enviado. Verifica cada pedido antes de sair.
found-draft-button = Criar rascunhos
found-none-ticked = Assinale pelo menos uma empresa.
found-not-in-result = «{ $slug }» não está no resultado.
found-drafted = { $count ->
        [0] Nenhum rascunho criado.
        [one] Um rascunho criado.
       *[other] { $count } rascunhos criados.
    } Nada foi enviado; os rascunhos estão no resumo.
found-skipped-no-email = Nem e-mail nem endereço postal no diretório, por isso não há rascunho: { $names }
found-skipped-already = Já pedido, por isso sem rascunho: { $names }
found-clear = Apagar o resultado
found-cleared = Resultado apagado.
found-empty = Nenhuma empresa do diretório encontrada.
found-need-mailbox = Isto precisa de uma caixa de correio com ligação. O Setaright não consegue ler caixas de correio sem ela.
found-need-directory = Carregue primeiro o diretório de empresas (o passo «Países», ou em «Empresas»).

## Settings.
settings-title = Definições
settings-language = Idioma
settings-countries = Países
settings-ai = Etiquetagem das respostas
settings-mail-check = Correio novo
settings-updates = Atualizações
update-this-version = Este é o Setaright { $version }.
update-check-now = Verificar agora
setting-update-check-on-request = Só quando eu clicar em «Verificar agora»
setting-update-check-weekly = Uma vez por semana, ao abrir a aplicação
update-privacy = O Setaright pergunta ao GitHub apenas o número da versão mais recente. Nada sobre si ou os seus pedidos é enviado, e nada é descarregado ou instalado sozinho.
update-newest = Tem a versão mais recente ({ $version }).
update-available = Saiu a versão { $version } (tem a { $current }). Descarregue-a em GitHub e instale-a no lugar desta; os seus pedidos e definições ficam neste computador.
update-open-page = Abrir a página de transferência
update-failed = Não foi possível contactar GitHub. Verifique a ligação à internet e tente de novo.
settings-saved = Guardado.

## How a deadline was worked out, by rule.
rule-one_month_from_receipt = Um mês a partir do dia em que o pedido chegou (art. 12.º, n.º 3, do RGPD).
rule-moved_to_next_working_day = O último dia calhou num fim de semana ou feriado, pelo que passa para o dia útil seguinte.
rule-unconfirmed_replies_ignored = As respostas que não confirmou não são contadas.
rule-acknowledgement_does_not_move_the_date = Um aviso de receção não altera a data.
rule-closed_by_reply = Uma resposta que confirmou encerra o pedido.
rule-overdue = O último dia passou sem uma resposta que encerre o pedido.
rule-extension_notice_within_first_month_three_months_total = A empresa invocou uma prorrogação dentro do primeiro mês: três meses no total.
rule-extension_notice_after_first_month_not_applied = A empresa invocou uma prorrogação depois de terminado o primeiro mês; não é aplicada.
rule-extension_reasons_not_checked = Não se verifica se os motivos da prorrogação são válidos.
rule-id_requested_period_not_running = A empresa pediu uma prova de identidade; nenhuma data é contada até a fornecer.
rule-id_requested_new_month_from_proof = Conta um mês novo inteiro a partir do dia em que forneceu a prova de identidade.
rule-id_request_effect_on_period_is_unsettled = O modo como um pedido de identificação afeta o prazo não está esclarecido na lei; o Setaright adota a leitura prudente.
rule-clarification_waiting_for_your_answer = A empresa aguarda a sua resposta. O prazo mostrado pressupõe que o relógio continua a contar; não está assente se uma pergunta de volta o suspende.
rule-clarification_date_shown_both_ways = Não está assente na lei se uma pergunta de volta suspendeu o prazo, por isso mostram-se as duas datas: a primeira se o prazo continuou a contar, a segunda se ficou suspenso até responder. O pedido só conta como em atraso depois da data mais tardia.
history-due-paused = Prazo se o relógio parou
rule-clarification_requested_effect_on_period_not_modelled = Uma pergunta de volta pode afetar o prazo; o Setaright não a contabiliza.

## Texts the engine reports as fixed kinds (A0c)

note-webform = O registo indica que a empresa aceita pedidos através do seu formulário web.
note-webform-at = O registo indica que a empresa aceita pedidos através do seu formulário web: { $url }
note-other-medium = O registo indica que a empresa quer os pedidos por { $medium }, não por e-mail.
medium-letter = carta
medium-fax = fax
note-id-document = O registo indica que esta empresa pede um documento de identificação com cada pedido.
note-wants = O registo indica o que a empresa precisa para o identificar: { $list }.
note-optional = { $item } (opcional)
note-special-text = O registo indica um texto de pedido especial do projeto Datenanfragen.de ({ $names }). O Setaright não tem esse texto; a carta é a geral, que cita o RGPD.
note-comment = Comentário no registo: { $comment }
note-scraped = Qualidade do registo: recolhido por uma máquina, não verificado por uma pessoa.
note-imported = Qualidade do registo: retirado de outro conjunto de dados.
note-from-list = Da lista: { $source }. Não verificado pelo Setaright.

address-from-directory = diretório de empresas, registo «{ $slug }»
address-from-directory-source = diretório de empresas, registo «{ $slug }» ({ $source })
address-from-typed = escrito por si
address-from-request = o endereço para o qual o pedido foi enviado
address-from-reply = remetente da resposta n.º { $number }

text-built-in = Texto integrado, { $kind }, { $language }
text-own = O seu próprio texto, { $kind }, { $language }
text-edited = { $name }, alterado por si
letter-language-de = alemão
letter-language-en = inglês
letter-language-cs = checo
letter-language-el = grego
letter-language-es = espanhol
letter-language-fr = francês
letter-language-hr = croata
letter-language-it = italiano
letter-language-nl = neerlandês
letter-language-pt = português
letter-language-ro = romeno
letter-language-sv = sueco

mail-problem-unreachable = Não foi possível contactar o servidor. O nome do servidor e a porta estão certos, e o computador está ligado à internet?
mail-problem-tls = Não foi possível estabelecer a ligação cifrada.
mail-problem-login = O fornecedor recusou o início de sessão: palavra-passe errada, IMAP desativado ou é preciso uma palavra-passe de aplicação.
mail-problem-sending = A leitura funciona, mas o servidor de envio recusou o início de sessão.
mail-problem-no-password = Não há palavra-passe para esta caixa de correio no cofre de palavras-passe. Remova a caixa de correio e adicione-a de novo.
mail-problem-no-store = Não há nenhum cofre de palavras-passe disponível neste computador (no Linux, por exemplo, GNOME Keyring ou KWallet). Sem um, o Setaright não pode guardar nem ler uma palavra-passe ou uma chave de início de sessão.
mail-problem-other = A verificação da caixa de correio falhou.
mail-problem-detail = Detalhe técnico: { $detail }
provider-unknown = O Setaright não conhece os nomes dos servidores deste fornecedor. Introduza-os em «IMAP / SMTP».

provider-hint-gmx = Ative primeiro o acesso POP3/IMAP nas definições do GMX. O GMX desativa-o de novo após um longo período sem uso.
provider-hint-webde = Ative primeiro o acesso POP3/IMAP nas definições do WEB.DE. O WEB.DE desativa-o de novo após um longo período sem uso.
provider-hint-gmail = O IMAP está sempre ativo. Iniciar sessão com palavra-passe exige a verificação em dois passos e uma palavra-passe de aplicação; a Google diz que as palavras-passe de aplicação não são recomendadas.
provider-hint-icloud = Crie uma palavra-passe específica de aplicação para a sua conta Apple e use-a aqui.
provider-hint-t-online = Os programas de correio precisam da «Passwort für E-Mail-Programme» separada, definida no centro de clientes da Telekom.
provider-hint-mailbox = O nome de utilizador é o endereço principal. Com início de sessão em dois fatores é preciso uma palavra-passe de aplicação.
provider-hint-posteo = O nome de utilizador é o endereço Posteo completo. Crie uma palavra-passe de aplicação e use-a para os dois servidores.
provider-hint-microsoft = A Microsoft deixou de aceitar palavras-passe de programas de correio (desde 16 de setembro de 2024). Use «Iniciar sessão no navegador»: inicia sessão na página da própria Microsoft. Primeiro, no Outlook.com, ative Definições, Correio, Reencaminhamento e IMAP, «Permitir que dispositivos e aplicações usem IMAP».
provider-hint-yahoo = Crie uma palavra-passe de aplicação nas definições de segurança da sua conta Yahoo ou AOL e use-a aqui.
provider-hint-orange = Segundo se sabe: ative o acesso POP/IMAP nas definições de segurança da conta (pode ser preciso a rede da Livebox em casa) e crie a palavra-passe para programas de correio de terceiros.
provider-hint-libero = Com início de sessão em dois passos, o Libero precisa de uma palavra-passe específica de aplicação («Password Sicura specifica per app»). Segundo se sabe, o IMAP pode estar limitado nas contas gratuitas.
provider-hint-wp = Segundo se sabe: ative o IMAP em Opcje > IMAP/POP; com início de sessão em dois passos, use a palavra-passe para programas de correio.
provider-hint-onet = Segundo se sabe: ative o IMAP em Ustawienia > Konto; com início de sessão em dois passos, use uma palavra-passe de aplicação.
provider-hint-interia = Segundo se sabe: defina «korzystam z programu pocztowego» como TAK. Segundo se sabe, o início de sessão em dois passos bloqueia por completo os programas de correio.
provider-hint-seznam = Com início de sessão em dois passos, o Seznam precisa de uma palavra-passe de acesso separada para programas de correio. O início de sessão no navegador existe no Seznam, mas ainda não está no Setaright.
provider-hint-tuta = O Tuta não deixa nenhum programa de correio entrar na caixa de correio. Escolha «Sem ligação»: o Setaright prepara cada carta e envia-a a partir do Tuta.
provider-hint-proton = O Proton só deixa entrar programas de correio através do Proton Bridge nos planos pagos. Sem ele, escolha «Sem ligação».

## What the engine refuses, in your words (A0c).
problem-other = Isso não funcionou.
problem-detail-not-yours = Este dado não é um dos seus, ou já vai de qualquer forma em todas as cartas.
problem-already-sent = Esta carta já foi enviada e não pode ser alterada.
problem-saved-for-mail-program = Esta carta foi guardada para o seu programa de correio e já não pode ser alterada. Faça um rascunho novo.
problem-details-requests-only = Os dados só podem ser escolhidos para pedidos de acesso e de apagamento.
problem-draft-edited = Esta carta já não corresponde ao seu texto: foi editada, ou o texto ou os seus dados mudaram entretanto. Faça um rascunho novo para escolher dados.
problem-answer-gap = A carta ainda tem o espaço assinalado. Escreva primeiro aí a sua resposta; depois poderá ser enviada.
problem-no-details-place = O seu próprio texto de carta não tem lugar para mais dados. Ponha { "{{details}}" } numa linha própria onde devem ir.
problem-letter-needs-name = A carta precisa do seu nome. Acrescente-o em «Os seus dados».
problem-letter-needs-address = A carta precisa da sua morada. Acrescente-a em «Os seus dados».
problem-letter-needs-company = A carta precisa do nome da empresa.
problem-empty = Escreva primeiro alguma coisa.
problem-detail-kind = O Setaright não conhece este tipo de dado.
problem-not-email = «{ $value }» não é um endereço de e-mail.
problem-detail-exists = «{ $value }» já existe.
problem-directory-empty = O diretório de empresas está vazio. Carregue-o em «Empresas».
problem-record-no-email = O diretório não tem nem e-mail nem endereço postal de { $company }; o Setaright não lhe pode escrever. Nada foi redigido.
problem-publisher-http = O Datenanfragen.de respondeu com o erro HTTP { $code }. Nada foi alterado.
problem-directory-shrank = A versão nova tem apenas { $new } empresas contra as { $now } atuais. Parece estar avariada, por isso nada foi alterado.
problem-directory-unreadable = Não foi possível ler o diretório publicado. Nada foi alterado.
problem-not-overdue = Este pedido ainda não está em atraso. Um lembrete é oferecido depois de o prazo terminar.
problem-no-connection = A caixa de correio { $account } não tem ligação; o Setaright não pode enviar a partir dela. Envie a carta a partir do seu próprio programa de correio.
directory-problem = Não foi possível carregar o diretório. O computador está ligado à internet?

## Local AI in the app (A6).
ai-read = { $count ->
        [one] A IA local leu uma resposta que as regras fixas deixaram em aberto.
       *[other] A IA local leu { $count } respostas que as regras fixas deixaram em aberto.
    } As suas sugestões só contam depois de as aceitar.
ai-no-model = A IA local está ativa, mas não há nenhum modelo configurado (Definições). O que as regras fixas deixaram em aberto espera por si sem sugestão.
ai-not-started = Não foi possível iniciar a IA local. O que as regras fixas deixaram em aberto espera por si sem sugestão.
ai-model-ready = Modelo: { $file } ({ $size } GB), neste computador. Só é iniciado quando uma resposta precisa dele e é parado depois.
ai-model-missing = Ainda não há nenhum modelo configurado. Descarregue um com um clique, ou introduza o caminho de um ficheiro de modelo (.gguf).
ai-no-runner = O programa llama.cpp («llama-server») não foi encontrado neste computador.
ai-engine-packed = Motor de IA: llama.cpp { $version }, incluído na aplicação.
ai-engine-other = Motor de IA: llama.cpp { $version }, de { $path }.
ai-model-no-file = Não há nenhum ficheiro em { $path }.
ai-model-path = Ficheiro de modelo (.gguf)
ai-model-save = Guardar

## Record notes next to a letter (A9).
letter-record-notes = O que diz o diretório de empresas
letter-record-notes-hint = Só a título informativo: o Setaright não altera nada na carta por causa disto.

## Server settings from Thunderbird's database (M6).
mailbox-checked-ispdb = Ligado. A leitura e o envio funcionam; nada foi alterado na caixa de correio. As definições do servidor vêm da base de dados do Thunderbird ({ $provider }); o início de sessão agora mesmo confirmou-as.
mailbox-ispdb-unchecked = As definições do servidor vêm da base de dados do Thunderbird ({ $provider }) e não foram verificadas pelo Setaright. Pode introduzir outras em «IMAP / SMTP».

## Browser sign-in in the app (M1).
signin-button = Iniciar sessão no navegador
signin-microsoft = Iniciar sessão com Outlook.com / Hotmail
signin-google = Iniciar sessão com Gmail
signin-no-address = O fornecedor não indicou com que endereço iniciou sessão. Nada foi guardado. Escreva o endereço acima e inicie sessão de novo.
signin-other-address = Iniciou sessão como { $signed }, mas escreveu { $typed } acima. Nada foi guardado. Esvazie o campo ou escreva o endereço com que iniciou sessão.
signin-waiting = À espera do início de sessão no navegador …
signin-note = Para Outlook.com, Hotmail, Live e Gmail: inicia sessão na página do próprio fornecedor. O Setaright nunca vê a sua palavra-passe; o cofre de palavras-passe guarda apenas uma chave de início de sessão, que pode retirar junto do fornecedor em qualquer altura.
signin-not-offered = O Setaright não tem início de sessão no navegador para { $email }. Use uma palavra-passe ou uma palavra-passe de aplicação.
signin-not-registered = O início de sessão com { $provider } chegará quando o Setaright estiver registado aí como aplicação. Até lá, escolha «Sem ligação» e envie as cartas a partir do seu próprio programa de correio.
signin-failed = O início de sessão no navegador não funcionou. Nada foi guardado.
signin-no-refresh = O fornecedor não deu uma chave de início de sessão duradoura. Nada foi guardado.
mailbox-signed-in = Sessão iniciada ({ $provider }). A leitura e o envio funcionam; nada foi alterado na caixa de correio. O Setaright nunca viu a sua palavra-passe.
problem-signin-timeout = O início de sessão no navegador não foi concluído em 5 minutos. Nada foi guardado.
problem-signin-mismatch = A resposta do navegador não pertencia a este início de sessão. Nada foi guardado.
problem-signin-refused = O fornecedor recusou o início de sessão ({ $code }). Nada foi guardado.

## Downloading the model, only on a click (A6).
ai-download = Descarregar modelo: { $name } ({ $size } GB)
ai-download-licence = Gemma 4 da Google DeepMind, licença Apache 2.0. É descarregado apenas quando clicar, diretamente do Hugging Face, e verificado antes de ser usado. O Hugging Face só vê o endereço deste computador.
ai-download-progress = { $done } de { $total } GB descarregados
ai-download-cancel = Parar
ai-download-cancelled = Parado. O próximo clique continua onde parou.
ai-download-done = Modelo descarregado e verificado. A IA local está pronta.
ai-download-failed = Não foi possível descarregar o modelo.
ai-download-running = Já está a ser descarregado um modelo.
ai-model-delete = Apagar o ficheiro do modelo ({ $size } GB)
ai-model-deleted = Ficheiro do modelo apagado.

## Changing a letter yourself.
letter-edit = Alterar o texto
letter-edit-save = Guardar alterações
letter-edit-cancel = Cancelar
letter-edit-note = Só altera esta carta; o texto integrado fica como está. Depois volta a ler a carta inteira antes de ela poder ser enviada.
letter-edit-subject = Assunto
letter-edited = Carta alterada. Volte a lê-la toda.
problem-subject-empty = A carta precisa de um assunto.
problem-body-empty = A carta precisa de um texto por baixo do assunto.
problem-placeholder = A carta ainda contém marcadores com {"{{"}. Escreva os dados por extenso.
problem-too-long = A carta é demasiado longa.

## Your own letter texts.
settings-letter-texts = Textos de cartas
own-texts-intro = Pode substituir cada texto de carta integrado pelo seu. É usado em todas as cartas novas desse tipo; as cartas já redigidas ficam como estão. O Setaright preenche os marcadores quando redige uma carta.
own-text-tag = texto próprio
built-in-text-tag = integrado
own-text-edit = Editar
own-text-placeholders = Marcadores que esta carta pode preencher:
own-text-save = Guardar como meu texto
own-text-reset-button = Voltar a usar o texto integrado
own-text-saved = Texto próprio guardado. As cartas novas deste tipo usam-no.
own-text-reset = O texto integrado volta a ser usado.
own-text-note-name = Nota: o texto não usa {"{{name}}"}, por isso não diz quem é.
own-text-note-details = Nota: o texto não usa {"{{details}}"}; os dados que escolher para uma carta (um endereço de e-mail antigo, por exemplo) não podem ser incluídos.
own-text-note-request-date = Nota: o lembrete não usa {"{{request_date}}"}, por isso não diz a que pedido se refere.
problem-unclosed = O texto tem um {"{{"} sem o fecho {"}}"}.
problem-unknown-placeholder = { $name } não é um marcador que esta carta possa preencher.
check-mail-running = As caixas de correio estão a ser lidas neste momento. Tente de novo daqui a pouco.

## Encryption and recovery key.
recovery-title = A sua chave de recuperação
recovery-intro = Os seus dados no Setaright estão cifrados. A chave fica guardada no cofre de palavras-passe deste computador; não há nada para escrever. Anote estas 24 palavras em papel e guarde-as bem: só com elas os seus dados podem voltar a ser abertos se o cofre de palavras-passe se perder ou se mudar de computador.
recovery-warning = Sem o cofre de palavras-passe e sem estas palavras, os seus dados já não podem ser lidos. Ninguém os pode então restaurar, nem nós. Os originais das suas cartas e respostas ficam na sua caixa de correio.
recovery-confirm-check = Anotei as 24 palavras.
recovery-continue = Continuar
restore-title = Desbloquear os seus dados
restore-intro = Os seus dados estão cifrados, mas a chave não está no cofre de palavras-passe deste computador, por exemplo depois de mudar de computador. Introduza as suas 24 palavras, separadas por espaços.
restore-button = Desbloquear
restore-done = Desbloqueado. A chave voltou a estar no cofre de palavras-passe deste computador.
problem-recovery-invalid = Estas não são 24 palavras de recuperação válidas. Verifique cada palavra.
problem-recovery-wrong = Estas palavras não abrem estes dados. Pertencem a outra configuração?

## Deleting stored replies.
reply-delete = Apagar esta resposta
reply-delete-confirm = Apagá-la? O Setaright esquece esta resposta e a sua etiqueta. O original fica na sua caixa de correio.
reply-delete-yes = Sim, apagar
reply-delete-no = Cancelar
reply-deleted = Resposta apagada. O original continua na sua caixa de correio.
settings-stored-replies = Respostas guardadas
replies-delete-all = Apagar todas as respostas guardadas
replies-delete-all-confirm = Apagá-las todas? O Setaright esquece todas as respostas e as suas etiquetas; os seus pedidos, cartas e prazos ficam. Os originais ficam nas suas caixas de correio.
replies-deleted-all = { $count ->
        [0] Não havia respostas guardadas.
        [one] Uma resposta apagada.
       *[other] { $count } respostas apagadas.
    } Os originais continuam nas suas caixas de correio.
replies-keep-note = O Setaright não apaga nada por si. As respostas ficam guardadas até as apagar.
search-all-countries = Mostrar também empresas de outros países

## Two more fixed labels (L3, 12 Nov 2026).
label-undeliverable = Não entregue
label-undeliverable-desc = Um servidor de correio indica que o pedido não pôde ser entregue. A empresa pode nunca o ter recebido.
label-portal_requested = Remete para um formulário ou portal
label-portal_requested-desc = A empresa pede que o pedido seja feito através de um formulário web, de um portal ou de outro canal.
rule-undeliverable_period_not_running = O pedido não foi entregue: nenhum prazo corre até o enviar de novo.
rule-portal_requested_does_not_move_the_date = Remeter para um formulário ou portal não altera o prazo.
status-undeliverable = Não entregue
extra-title = Mais listas de empresas
extra-intro = Listas de contactos de proteção de dados de outros países, a partir de fontes públicas. Uma lista só é descarregada quando clica, diretamente do local onde está publicada, e fica neste computador. A Setaright não verificou as suas entradas; quando o diretório principal tem a empresa, é usada a sua entrada.
extra-cnil-name = França: organizações com encarregado de proteção de dados (CNIL)
extra-cnil-about = Cerca de 34 MB. Só são guardados endereços de uma função, como dpo@; os endereços que possam indicar uma pessoa e os números de telefone ficam de fora.
extra-mddr-name = Países Baixos: My Data Done Right
extra-mddr-about = Cerca de 2 MB, obtidos em pequenas partes. Em parte desatualizada.
extra-load = Descarregar
extra-reload = Descarregar de novo
extra-remove = Remover
extra-loading = A descarregar … isto pode demorar um minuto.
extra-have = Organizações: { $count }. Fonte: { $source }
extra-loaded = Concluído. Organizações incorporadas: { $count }.
extra-removed = A lista foi removida deste computador.
notices-title = Avisos de código aberto
notices-intro = O Setaright é feito com software de código aberto e usa dados abertos. Aqui estão os seus nomes e licenças.
notices-show = Mostrar
rule-three_months_dsg_ekd = Três meses a contar do dia em que o pedido chegou (§ 16, n.º 3, DSG-EKD, lei eclesiástica de proteção de dados).
rule-extension_not_applied_dsg_ekd = A prorrogação segundo a lei eclesiástica não é calculada: a data mantém-se.
extra-maybe-newer = O data.gouv.fr atualiza esta lista todos os meses; pode haver uma versão mais recente. Descarregue-a novamente para a obter.
about-title = Sobre o Setaright
about-free = O Setaright é gratuito e de código aberto. Se lhe for útil, pode apoiar o seu desenvolvimento.
about-support = Apoiar o projeto

## Redesigned screens.
nav-home = Início
ask-company = + Escrever a uma empresa
ask-by-name = Procurar uma empresa pelo nome
ask-title = Escrever a uma empresa
ask-intro = Procure pelo nome, ou
back-home = ← Início
choose-address = Escolher um endereço
connect-title = Que empresas têm os seus dados?
connect-intro = Ligue a caixa de correio que usa para compras e contas. O Setaright mostra as empresas que lhe escrevem. É você quem escolhe quem recebe um pedido.
connect-privacy = Só são lidos o remetente e a data de cada mensagem, nunca o texto. Tudo fica neste computador. Com Outlook.com e Gmail inicia sessão na página deles; o Setaright nunca vê a sua palavra-passe.
connect-skip = Saltar: escolho empresas pelo nome
country-home-question = Onde vive?
country-others = Outros países onde faz compras ou tem contas
find-in-mailbox = escolha entre as empresas da sua caixa de correio
found-heading = Empresas que lhe escrevem: { $count }
found-scanning-note = Só remetentes e datas. Demora cerca de um minuto.
found-show-all = Mostrar mais { $count }
found-tick = Marque a quem quer escrever. Ainda nada é enviado.
found-wrote = última mensagem a { $date } · mensagens: { $count }
goes-to = Vai para { $address }
helper-title = Assistente de respostas
helper-use = Usar o assistente de respostas
helper-settings-intro = O assistente de respostas lê as respostas das empresas neste computador e sugere o que significam. Confirma sempre você. Nenhum e-mail sai deste computador.
helper-offer-title = Chegou a sua primeira resposta
helper-offer-text = Um assistente pode ler as respostas das empresas e dizer-lhe o que significam. Funciona neste computador, por isso nenhum e-mail sai dele. Uma transferência de cerca de 3 GB.
helper-by-hand = Eu classifico
helper-download = Transferir o assistente de respostas
helper-downloading = A transferir o assistente de respostas …
home-empty-title = Ainda sem pedidos
home-empty-intro = Encontre as empresas que lhe escrevem, ou escreva a uma pelo nome.
home-tab-all = Todas
home-tab-needs = Para si
home-tab-wait = À espera
home-tab-done = Concluídas
later = Mais tarde
letter-included = O que vai incluído
looks-like = Isto parece
something-else = Não, é outra coisa
what-does-it-say = O que diz esta resposta?
mailbox-other = Outra caixa de correio (Sapo, Yahoo …)
no-email-has-post = Não há nenhum endereço de e-mail registado. Escreva um, ou envie uma carta pelo correio.
no-reply-warning = Parece um endereço no-reply. Talvez ninguém leia o que enviar para lá.
prepare-requests = Preparar pedidos: { $count }
privacy-policy-tip = Dica: a política de privacidade da empresa costuma indicar o endereço certo.
request-kept = Guardado como rascunho. Encontra-o no Início.
request-n-of = Pedido { $n } de { $total }
request-skip = Saltar
search-label = Nome da empresa
sender-choice = { $address } · mensagens: { $count }
senders-found = Encontrados na sua caixa de correio. Escolha um:
settings-more = Mais
setup-step-of = Passo { $step } de { $steps }
typed-example = p. ex. privacidade@empresa.example
typed-label = Enviar o pedido para este endereço de e-mail
welcome-title = Recupere os seus dados
welcome-intro = O Setaright pergunta às empresas o que sabem sobre si, ou pede-lhes que o apaguem, e acompanha as respostas. Funciona só neste computador.
who-title = Quem faz o pedido?
who-intro = As empresas precisam do seu nome e morada para o encontrar nos registos. Escreve-os uma vez; ficam neste computador.
who-name = Nome completo
who-street = Rua e número
who-postcode = Código postal
who-town = Localidade
who-needed = Preencha nome, rua e localidade.
who-continue = Mostrar os pedidos
who-optional = Opcional: ajudar as empresas a encontrá-lo
who-optional-note = Estes dados entram em cada novo pedido, para que a empresa encontre também registos antigos. Pode desmarcá-los em qualquer pedido.
who-former = Uma morada anterior
who-former-example = p. ex. Rua Velha 5, 1000-001 Lisboa
who-former-note = morada anterior
who-other = Outro endereço de e-mail que usou
who-other-example = p. ex. ana1987@hotmail.com
write-by-post = Enviar antes uma carta pelo correio
write-to-address = Escrever um pedido para este endereço
who-now = O seu nome e a sua morada atual
who-save = Guardar e verificar os pedidos
who-missing = Preencha este campo.
who-email-bad = Não é um endereço de e-mail.
who-remove = Remover
who-other-addresses = Moradas anteriores
who-add-address = Adicionar uma morada anterior
who-other-emails = Outros endereços de e-mail que usou
who-add-email = Adicionar um endereço de e-mail
home-find-button = Encontrar empresas na minha caixa
draft-delete = Eliminar este pedido
draft-delete-confirm = Clique de novo para eliminar
draft-delete-note = Nunca foi enviado, por isso a empresa não sabe de nada.
draft-deleted = Pedido eliminado.
draft-delete-sent = Um pedido enviado fica registado e não pode ser eliminado.
address-from-directory-short = Do diretório { $source }
request-next-running = A empresa tem até { $date } para responder. Quando a resposta chegar, o Setaright mostra-a aqui.
request-next-reply = Chegou uma resposta. Leia-a e confirme o que diz.
request-next-overdue = O prazo terminou sem resposta completa. O passo habitual é um lembrete.
request-next-waiting = A empresa precisa de algo seu antes de responder. Leia a última resposta.
request-next-question = A empresa fez-lhe uma pergunta. Redija a sua resposta, escreva-a no espaço marcado, verifique-a e envie-a. Enquanto não responder, o Setaright não consegue saber se o prazo da empresa está a contar.
request-next-closed = Este pedido está encerrado. Não há mais nada a fazer.
reply-to-request = Ver o pedido
provider-guide-title = Antes de ligar { $provider }
provider-guide-empty = Escreva acima o seu endereço de e-mail: o Setaright mostra o que deve ativar primeiro no seu fornecedor.
provider-steps-gmx =
    Inicie sessão em gmx.net num computador. Clique no círculo com as suas iniciais e depois em «E-Mail-Einstellungen».
    Em «E-Mail empfangen», abra «POP3/IMAP» e ative «POP3- und IMAP-Zugriff erlauben».
    Com início de sessão em dois passos: em «Account verwalten», «Login & Sicherheit», «App-Passwörter», crie uma palavra-passe de aplicação e escreva-a abaixo em vez da palavra-passe GMX.
    O GMX desativa este acesso após muito tempo sem uso. Se o Setaright deixar de ligar, ative-o de novo.
provider-steps-webde =
    Inicie sessão em web.de num computador. Clique no círculo com as suas iniciais e depois em «E-Mail-Einstellungen».
    Em «E-Mail empfangen», abra «POP3/IMAP» e ative «POP3- und IMAP-Zugriff erlauben».
    Com início de sessão em dois passos: em «Account verwalten», «Login & Sicherheit», «App-Passwörter», crie uma palavra-passe de aplicação e escreva-a abaixo em vez da palavra-passe WEB.DE.
    O WEB.DE desativa este acesso após muito tempo sem uso. Se o Setaright deixar de ligar, ative-o de novo.
provider-steps-gmail =
    O mais simples: use o botão Gmail acima. Assim não precisa de palavra-passe aqui.
    Para usar uma palavra-passe: ative a verificação em dois passos na sua Conta Google.
    Crie uma palavra-passe de aplicação em myaccount.google.com/apppasswords e escreva-a abaixo.
provider-steps-icloud =
    Inicie sessão em account.apple.com. A autenticação de dois fatores tem de estar ativa.
    Em «Sign-In and Security», escolha «App-Specific Passwords» e crie uma.
    Escreva essa palavra-passe abaixo, não a da sua Conta Apple.
provider-steps-mailbox =
    No mailbox.org, clique na roda dentada e depois em «Alle Einstellungen», «Sicherheit», «E-Mail-App-Passwörter».
    Crie uma palavra-passe para IMAP e SMTP e escreva-a abaixo. Com início de sessão em dois passos é obrigatória; sem ele, a palavra-passe normal também serve.
provider-steps-t-online =
    Inicie sessão no Kundencenter da Telekom. Abra «Profil verwalten», «Login-Daten», «Weitere Passwörter».
    Defina aí a «Passwort für E-Mail-Programme». Não deve ser igual à palavra-passe de início de sessão da Telekom. Escreva-a abaixo.
    No estrangeiro, a Telekom só permite enviar e receber correio na sua própria app Mail ou no E-Mail Center, por isso o Setaright pode não se ligar durante viagens.
provider-steps-posteo =
    No webmail do Posteo, abra as definições e depois «My account», «Password and security».
    Em «App passwords», crie uma e confirme com a sua palavra-passe do Posteo. Copie-a logo: o Posteo mostra-a só uma vez.
    Escreva-a abaixo. Se a «proteção adicional da conta de e-mail» («additional email account protection») estiver ativa, precisa dela; caso contrário, também serve a sua palavra-passe normal do Posteo.
provider-steps-yahoo =
    Abra a página de segurança da sua conta Yahoo: login.yahoo.com/account/security.
    Em «External connections», escolha «Create app password», dê-lhe um nome e gere-a.
    Escreva essa palavra-passe abaixo.

suggest-button = Sugerir respostas
suggest-intro = O assistente de respostas neste computador pode sugerir respostas à pergunta da empresa. Escolha uma e pode ainda alterá-la. Nada é enviado.
suggest-working = O assistente está a ler a pergunta. Pode demorar um minuto.
suggest-pick = Usar esta resposta
suggest-not-possible = Só é possível sugerir respostas para uma resposta ainda não enviada à pergunta de uma empresa.
suggest-no-helper = O assistente de respostas não está ativado. Ative-o nas definições para receber respostas sugeridas, ou escreva a resposta por si.
suggest-failed = Desta vez o assistente não conseguiu sugerir uma resposta. Escreva-a por si.
