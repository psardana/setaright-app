# Machine-translated from en.ftl on 12 November 2026; not yet reviewed by a native speaker.
# Setaright, Spanish. Message IDs are shared by all languages.

app-name = Setaright

## The nine fixed labels for a company's reply, with one line each.
label-auto_reply = Respuesta automática
label-auto_reply-desc = Aviso de ausencia o acuse de recibo automático.
label-acknowledged = Recepción confirmada
label-acknowledged-desc = La empresa ha recibido la solicitud, nada más.
label-id_requested = Identificación solicitada
label-id_requested-desc = La empresa quiere una prueba de quién es usted.
label-clarification_requested = Pregunta de vuelta
label-clarification_requested-desc = La empresa necesita un dato suyo.
label-extension_claimed = Prórroga alegada
label-extension_claimed-desc = La empresa amplía el plazo.
label-answered = Respondida
label-answered-desc = La empresa ha facilitado la información.
label-refused = Denegada
label-refused-desc = La empresa rechaza la solicitud.
label-deleted = Suprimidos
label-deleted-desc = La empresa confirma la supresión.
label-unclear = Poco claro
label-unclear-desc = No encaja en ninguna de las anteriores.

## Kinds of letter.
kind-access = Solicitud de acceso
kind-erasure = Solicitud de supresión
kind-reminder = Recordatorio
kind-id_reply = Respuesta a la solicitud de identificación
kind-clarification_reply = Respuesta a la pregunta de la empresa

## Where a request stands.
due-on = Vence el { $date }
overdue-days = { $days ->
    [one] con { $days } día de retraso
   *[other] con { $days } días de retraso
}
days-left = { $days ->
    [one] queda { $days } día
   *[other] quedan { $days } días
}
waiting-for-proof = A la espera de su prueba de identidad
closed = Cerrada
overdue-note = «Con retraso» indica lo que dice el calendario, no que una empresa haya infringido la ley.

## Who decided a label.
decided-rules = Reglas
decided-model = IA local
decided-person = Usted
decided-nobody = Nadie
confirmed-by-you = confirmado por usted
not-confirmed = sin confirmar

## Settings.
setting-local-ai-on = Reglas fijas e IA local
setting-local-ai-off = Solo reglas fijas, sin IA
setting-mail-check-on-request = Solo cuando pulse «Revisar correo»
setting-mail-check-every-6-hours = Al abrir y cada 6 horas

## Sending.
send-button = Enviar a { $company }
read-all-checkbox = He leído toda la solicitud.
nothing-sent = No se ha enviado nada.

## Dates. Months and weekdays by number (1 = January, 1 = Monday).
month-1 = enero
month-2 = febrero
month-3 = marzo
month-4 = abril
month-5 = mayo
month-6 = junio
month-7 = julio
month-8 = agosto
month-9 = septiembre
month-10 = octubre
month-11 = noviembre
month-12 = diciembre
month-name-1 = enero
month-name-2 = febrero
month-name-3 = marzo
month-name-4 = abril
month-name-5 = mayo
month-name-6 = junio
month-name-7 = julio
month-name-8 = agosto
month-name-9 = septiembre
month-name-10 = octubre
month-name-11 = noviembre
month-name-12 = diciembre
month-short-1 = ene
month-short-2 = feb
month-short-3 = mar
month-short-4 = abr
month-short-5 = may
month-short-6 = jun
month-short-7 = jul
month-short-8 = ago
month-short-9 = sep
month-short-10 = oct
month-short-11 = nov
month-short-12 = dic
weekday-1 = lunes
weekday-2 = martes
weekday-3 = miércoles
weekday-4 = jueves
weekday-5 = viernes
weekday-6 = sábado
weekday-7 = domingo
date-short = { $day } { $month }
date-medium = { $day } { $month } { $year }
date-long = { $weekday }, { $day } { $month } { $year }

## Navigation and the top bar.
nav-overview = Resumen
nav-new = Nueva solicitud
nav-companies = Empresas
nav-details = Sus datos
nav-settings = Ajustes
check-mail = Revisar correo
checked-at = Correo revisado por última vez a las { $time }
checked-never = Correo aún sin revisar
check-mail-done = { $count ->
    [0] No hay respuestas nuevas.
    [one] 1 respuesta nueva.
   *[other] { $count } respuestas nuevas.
}

## Overview.
overview-title = { $count ->
    [0] Hoy nada requiere su atención
    [one] Hoy hay una cosa que requiere su atención
   *[other] Hoy hay { $count } cosas que requieren su atención
}
todo-reply = { $company } ha respondido.
todo-reply-suggest = { $company } ha respondido. La IA local sugiere «{ $label }».
todo-reply-when = Respuesta del { $date }
todo-reply-action = Leer la respuesta
todo-overdue = El plazo en { $company } venció el { $date }.
todo-overdue-when = Última respuesta: { $label }, { $date }
todo-overdue-when-none = Ninguna respuesta hasta ahora
todo-overdue-action = Redactar un recordatorio
todo-answer-action = Redactar su respuesta
todo-draft = Su carta a { $company } no se ha enviado.
todo-draft-when = Borrador del { $date }
todo-draft-action = Revisar y enviar
home-action-view = Ver
your-requests = Sus solicitudes
count-open-done = Abiertas { $open }   Cerradas { $done }
column-company = Empresa
column-status = Estado
today-marker = hoy
sub-sent = { $kind }, enviada el { $date }
sub-draft = { $kind }, borrador del { $date }
lane-not-sent = aún sin enviar
deadline-on = Plazo: { $date }
status-reply-waits = Hay una respuesta esperándole
status-not-sent = Sin enviar
status-answered-on = el { $date }, { $who }
legend-running = Plazo en curso
waiting-for-answer = Espera su respuesta
legend-overdue = Plazo vencido
legend-reply-confirmed = Respuesta, confirmada por usted
legend-reply-waiting = Respuesta, a la espera de usted
no-requests = Aún no hay solicitudes. Redacte una en «Nueva solicitud».

## Reply review.
reply-title = Respuesta de { $company }
reply-meta-from = De
reply-meta-on = Fecha
reply-meta-subject = Asunto
label-heading = Etiqueta
ai-suggests = La IA local sugiere
suggestion-basis = Basado en la frase marcada. No cuenta para nada hasta que usted esté de acuerdo.
accept-suggestion = Sí, { $label }
classify-otherwise = Elegir otra etiqueta
confirm-label = Confirmar: { $label }
set-label = Asignar esta etiqueta
marked-note = La frase marcada es en lo que se basa la etiqueta.
quote-outside = La cita no está en el texto de arriba; procede del asunto o de una cabecera: { $quote }
quote-removed-note = Su propia carta citada debajo de la respuesta está oculta.
hidden-text-note = Este correo oculta texto que un programa de correo no mostraría. No se ha leído. Dice:
no-suggestion-note = Las reglas fijas no encontraron ninguna frase clara. Lea la respuesta y elija.
labels-fixed-note = Solo las etiquetas confirmadas mueven un plazo o cierran una solicitud. Las etiquetas son una lista fija; Setaright no da consejos sobre qué hacer a continuación.
label-saved = Etiqueta guardada.
back-to-overview = Resumen

## Letter.
letter-not-sent = Aún sin enviar
letter-sent-on = Enviada el { $date }
field-to = Para
field-from = De
field-subject = Asunto
field-address-from = Dirección de origen
field-text = Texto de la carta
letter-whole = El texto de arriba es el mensaje completo. Solo su nombre, su dirección, la empresa, las fechas y los datos que ha marcado se han insertado en el texto de la carta; Setaright no escribe ni cambia frases.
letter-details-title = Estos datos van en la carta
letter-details-always = Su nombre y su dirección actual van siempre.
letter-details-minimal = Solo lo que la empresa necesita para encontrarle. Lo que no marque, no lo sabrá.
letter-details-none = No hay más datos guardados. En «Sus datos» puede añadir antiguas direcciones de correo electrónico y domicilios anteriores.
letter-details-sender = la dirección desde la que se envía esta carta
letter-details-updated = La carta ha cambiado. Vuelva a leerla entera.
goes-via = Sale desde su buzón { $account } ({ $host }).
goes-by-post = Esta empresa no tiene dirección de correo electrónico en el directorio, así que la carta va por correo postal. Setaright la guarda en PDF: imprímala, fírmela y envíela.
pdf-button = Guardar en PDF para imprimir
pdf-saved = Guardada como { $file }. Imprímala, fírmela y envíela; después anote el día en que la envió.
posted-title = ¿Enviada?
posted-intro = El plazo de un mes cuenta desde el día en que envía la carta.
posted-label = Enviada el
posted-button = Anotar como enviada
posted-done = Anotado: enviada el { $date }. El plazo cuenta desde ese día.
posted-date-bad = Indique el día en que envió la carta: no en el futuro ni antes de la fecha de la carta.
by-post-short = por correo postal (carta para imprimir)
by-post-note = No hay dirección de correo electrónico en el directorio: la carta va por correo postal. Setaright hace un PDF para imprimir.
keep-draft = Guardar como borrador
must-tick = Marque primero la casilla: no se envía nada si no ha leído toda la carta.
letter-changed = No enviada: la carta cambió después de abrir esta pantalla. Vuelva a leerla.
letter-sent = Enviada. El mensaje queda registrado con su solicitud.

## Countries (ISO codes as the company directory uses them).
country-at = Austria
country-be = Bélgica
country-bg = Bulgaria
country-cy = Chipre
country-cz = Chequia
country-de = Alemania
country-dk = Dinamarca
country-ee = Estonia
country-es = España
country-fi = Finlandia
country-fr = Francia
country-gr = Grecia
country-hr = Croacia
country-hu = Hungría
country-ie = Irlanda
country-it = Italia
country-lt = Lituania
country-lu = Luxemburgo
country-lv = Letonia
country-mt = Malta
country-nl = Países Bajos
country-pl = Polonia
country-pt = Portugal
country-ro = Rumanía
country-se = Suecia
country-si = Eslovenia
country-sk = Eslovaquia
country-is = Islandia
country-li = Liechtenstein
country-no = Noruega
country-ch = Suiza
country-gb = Reino Unido

## Set-up.
setup-welcome = Le damos la bienvenida a Setaright
setup-intro = Con él pregunta a las empresas qué datos tienen sobre usted y hace que los supriman. Todo se queda en este ordenador.
setup-step-countries = Países
setup-step-mailboxes = Buzones
setup-step-details = Sus datos
setup-step-ai = IA local
setup-step-found = Encontrar empresas (opcional)
language-menu = Idioma
language-machine-short = traducido automáticamente
language-machine-note = Este idioma ha sido traducido automáticamente y aún no lo ha revisado un hablante nativo.
countries-title = ¿Dónde tiene cuentas o contratos?
countries-intro = Primero el país en el que vive, después cada país en el que compra, tiene una cuenta o ha vivido.
country-add = Añadir un país …
country-home = residencia
directory-title = Directorio de empresas
directory-none = Aún no descargado. Datenanfragen.de publica las direcciones de unas 3000 empresas para solicitudes de protección de datos, de libre reutilización (CC0), unos 2 MB. Buscar en él después no le dice nada a ningún servidor.
directory-have-undated = { $count } empresas para sus países ({ $total } en total).
directory-download = Descargar el directorio
directory-have = { $count } empresas para sus países ({ $total } en total), a fecha de { $date }.
directory-local-note = El directorio se queda en este ordenador. Buscar en él no le dice a ningún servidor qué empresas consulta.
mailboxes-title = Sus buzones
mailboxes-intro = Añada todos los buzones que haya dado a empresas, también los antiguos. Las respuestas llegan allí desde donde escribió.
mailboxes-reads-only = Setaright solo lee las respuestas a sus solicitudes y no cambia nada: no se borra, no se mueve y no se marca como leído nada.
mailbox-add = Añadir un buzón
mailbox-email = Dirección de correo electrónico
mailbox-password = Contraseña o contraseña de aplicación
mailbox-password-note = Guardada en el almacén de contraseñas de este ordenador, nunca en un archivo.
mailbox-connect = Conectar y comprobar
mailbox-hand-only = Sin conexión: envío las cartas desde mi propio programa de correo
mailbox-checked = Conectado. La lectura y el envío funcionan; no se ha cambiado nada en el buzón.
mailbox-remove = Quitar
mailbox-none = Aún no hay ningún buzón.
mailbox-not-email = «{ $email }» no es una dirección de correo electrónico.
mailbox-email-first = Escriba primero arriba la dirección de correo del buzón y vuelva a pulsar.
mailbox-exists = { $email } ya existe.
mailbox-needs-name = Primero escriba su nombre en «Sus datos»; es el remitente de cada carta.
how-password = contraseña
how-browser = inicio de sesión en el navegador
how-hand-only = sin conexión: las cartas se pasan a su programa de correo
details-title = ¿Por qué datos podrían identificarle las empresas?
details-intro = Las empresas buscan en sus datos con estos datos. Una antigua dirección de correo electrónico olvidada puede ser la llave de toda una cuenta de cliente. Se guardan solo aquí; una carta lleva únicamente lo que usted elija.
kind-name = Nombres
kind-email = Direcciones de correo electrónico
kind-address = Direcciones postales
kind-phone = Números de teléfono
kind-birthdate = Fecha de nacimiento
detail-add = Añadir
detail-note = Nota (opcional)
detail-remove = Quitar
ai-title = ¿Cómo se deben etiquetar las respuestas?
ai-on-desc = Las reglas fijas reconocen las frases claras. Para el resto, un modelo de lenguaje en este ordenador lee la respuesta y sugiere una etiqueta, con la frase en la que se basa. El modelo (de 3 a 5 GB) se queda en este ordenador y funciona solo mientras lee una respuesta; nada sale del ordenador.
ai-off-desc = Se reconocen las frases claras; todo lo demás le llega a usted para que lo lea y lo etiquete. Nada que descargar.
setup-back = Atrás
setup-next = Siguiente
setup-finish = Terminar la configuración
setup-later = Puede cambiarlo todo más tarde en Ajustes.

## New request.
new-title = Nueva solicitud
new-intro = ¿A quién quiere escribir?
search-company = Buscar una empresa o marca
search-none = No se encontró ninguna empresa. Pruebe otro nombre o muestre también empresas de otros países.
search-hint = Se busca solo en el directorio de este ordenador, para sus países.
want-title = ¿Qué desea?
want-access = Díganme qué tienen
want-access-desc = ¿Qué datos tienen sobre mí, de dónde proceden y para qué se usan? (art. 15 del RGPD)
want-erasure = Borren mis datos
want-erasure-desc = Supriman mis datos. (art. 17 del RGPD)
draft-button = Redactar la solicitud
no-email-in-record = Esta empresa no tiene en el directorio ni dirección de correo electrónico ni dirección postal; Setaright no puede escribirle.
need-mailbox = Añada primero un buzón (Ajustes), para que la carta tenga remitente.
send-from = Enviar desde
send-from-note = La carta sale de este buzón y la respuesta vuelve a él. Lo mejor es el buzón con la dirección por la que la empresa le conoce.

## One request.
history-title = Historial
history-sent = { $kind } enviada
history-reply = Respuesta: { $label }
history-due = Plazo
history-today = Hoy
how-computed = Cómo se ha calculado

## Companies.
companies-title = Empresas
companies-count = { $count } empresas en el directorio de este ordenador.
update-check = Buscar una versión nueva
update-current = Tiene la versión actual. No se ha descargado nada.
update-new = Versión nueva del { $date }: { $added } nuevas, { $changed } modificadas, { $removed } eliminadas.
update-apply = Usar la versión nueva
update-applied = Directorio actualizado. Se han conservado sus propias correcciones.

## Finding companies in your mailboxes (optional).
found-title = Encontrar empresas en sus buzones
found-intro = Setaright puede buscar qué empresas del directorio le han escrito. Solo se leen el remitente y la fecha de cada mensaje de la bandeja de entrada: ni asunto, ni texto, ni archivos adjuntos. No se cambia nada, y el resultado se queda en este ordenador hasta que lo borre.
found-scan = Leer remitentes y fechas
found-scan-again = Leer de nuevo
found-scanning = Leyendo remitentes …
found-summary = El { $date } se leyeron el remitente y la fecha de { $messages ->
        [one] un mensaje
       *[other] { $messages } mensajes
    } en { $mailboxes ->
        [one] un buzón
       *[other] { $mailboxes } buzones
    }. { $companies ->
        [0] Entre ellos no hay ninguna empresa del directorio.
        [one] Entre ellos hay una empresa del directorio.
       *[other] Entre ellos hay { $companies } empresas del directorio.
    }
found-col-company = Empresa
found-col-wrote-to = Escribió a
found-col-last = Último correo
found-already = Ya hay solicitud
found-no-email = Sin dirección de correo registrada
found-more = … mostrar más
found-not-preticked = No hay nada marcado de antemano: usted decide a qué empresa se envía una solicitud.
found-nothing-sent-title = Aquí no se envía nada.
found-nothing-sent = Todavía no se envía nada. Revisa cada solicitud antes de que salga.
found-draft-button = Crear borradores
found-none-ticked = Marque al menos una empresa.
found-not-in-result = «{ $slug }» no está en el resultado.
found-drafted = { $count ->
        [0] No se ha creado ningún borrador.
        [one] Se ha creado un borrador.
       *[other] Se han creado { $count } borradores.
    } No se ha enviado nada; los borradores están en el resumen.
found-skipped-no-email = Ni correo electrónico ni dirección postal en el directorio, así que no hay borrador: { $names }
found-skipped-already = Ya solicitado, por tanto sin borrador: { $names }
found-clear = Borrar el resultado
found-cleared = Resultado borrado.
found-empty = No se ha encontrado ninguna empresa del directorio.
found-need-mailbox = Esto requiere un buzón con conexión. Setaright no puede leer buzones sin ella.
found-need-directory = Cargue primero el directorio de empresas (el paso «Países», o en «Empresas»).

## Settings.
settings-title = Ajustes
settings-language = Idioma
settings-countries = Países
settings-ai = Etiquetado de respuestas
settings-mail-check = Correo nuevo
settings-updates = Actualizaciones
update-this-version = Esto es Setaright { $version }.
update-check-now = Comprobar ahora
setting-update-check-on-request = Solo cuando pulse «Comprobar ahora»
setting-update-check-weekly = Una vez a la semana, al abrir la aplicación
update-privacy = Setaright solo pregunta a GitHub el número de la versión más reciente. No se envía nada sobre usted ni sobre sus solicitudes, y nada se descarga ni se instala por sí solo.
update-newest = Tiene la versión más reciente ({ $version }).
update-available = Ya está disponible la versión { $version } (usted tiene la { $current }). Descárguela de GitHub e instálela en lugar de esta; sus solicitudes y ajustes se quedan en este ordenador.
update-open-page = Abrir la página de descarga
update-failed = No se pudo conectar con GitHub. Compruebe la conexión a internet y vuelva a intentarlo.
settings-saved = Guardado.

## How a deadline was worked out, by rule.
rule-one_month_from_receipt = Un mes desde el día en que llegó la solicitud (art. 12, apdo. 3, del RGPD).
rule-moved_to_next_working_day = El último día cayó en fin de semana o festivo, así que pasa al siguiente día hábil.
rule-unconfirmed_replies_ignored = Las respuestas que no ha confirmado no se cuentan.
rule-acknowledgement_does_not_move_the_date = Un acuse de recibo no mueve la fecha.
rule-closed_by_reply = Una respuesta que usted confirmó cierra la solicitud.
rule-overdue = El último día ha pasado sin una respuesta que cierre la solicitud.
rule-extension_notice_within_first_month_three_months_total = La empresa alegó una prórroga dentro del primer mes: tres meses en total.
rule-extension_notice_after_first_month_not_applied = La empresa alegó una prórroga después de terminado el primer mes; no se aplica.
rule-extension_reasons_not_checked = No se comprueba si los motivos de la prórroga son válidos.
rule-id_requested_period_not_running = La empresa pidió una prueba de identidad; no se cuenta ninguna fecha hasta que usted la facilite.
rule-id_requested_new_month_from_proof = Cuenta un mes nuevo completo desde el día en que facilitó la prueba de identidad.
rule-id_request_effect_on_period_is_unsettled = Cómo afecta una solicitud de identificación al plazo no está resuelto en la ley; Setaright adopta la interpretación prudente.
rule-clarification_waiting_for_your_answer = La empresa espera su respuesta. El plazo mostrado supone que el plazo sigue corriendo; no está resuelto si una pregunta de vuelta lo detiene.
rule-clarification_date_shown_both_ways = No está resuelto en la ley si una pregunta de vuelta detuvo el plazo, por eso se muestran las dos fechas: la primera si el plazo siguió corriendo, la segunda si se detuvo hasta que usted respondió. La solicitud solo se considera vencida después de la posterior.
history-due-paused = Plazo si se detuvo
rule-clarification_requested_effect_on_period_not_modelled = Una pregunta de vuelta puede afectar al plazo; Setaright no lo tiene en cuenta.

## Texts the engine reports as fixed kinds (A0c)

note-webform = El registro indica que la empresa recibe las solicitudes por su formulario web.
note-webform-at = El registro indica que la empresa recibe las solicitudes por su formulario web: { $url }
note-other-medium = El registro indica que la empresa quiere las solicitudes por { $medium }, no por correo electrónico.
medium-letter = carta
medium-fax = fax
note-id-document = El registro indica que esta empresa pide un documento de identidad con cada solicitud.
note-wants = El registro enumera lo que la empresa necesita para identificarle: { $list }.
note-optional = { $item } (opcional)
note-special-text = El registro menciona un texto de solicitud especial del proyecto Datenanfragen.de ({ $names }). Setaright no tiene ese texto; la carta es la general, que cita el RGPD.
note-comment = Comentario en el registro: { $comment }
note-scraped = Calidad del registro: recopilado por una máquina, no revisado por una persona.
note-imported = Calidad del registro: tomado de otro conjunto de datos.
note-from-list = De la lista: { $source }. No comprobado por Setaright.

address-from-directory = directorio de empresas, registro «{ $slug }»
address-from-directory-source = directorio de empresas, registro «{ $slug }» ({ $source })
address-from-typed = escrita por usted
address-from-request = la dirección a la que se envió la solicitud
address-from-reply = remitente de la respuesta n.º { $number }

text-built-in = Texto integrado, { $kind }, { $language }
text-own = Su propio texto, { $kind }, { $language }
text-edited = { $name }, modificado por usted
letter-language-de = alemán
letter-language-en = inglés
letter-language-cs = checo
letter-language-el = griego
letter-language-es = español
letter-language-fr = francés
letter-language-hr = croata
letter-language-it = italiano
letter-language-nl = neerlandés
letter-language-pt = portugués
letter-language-ro = rumano
letter-language-sv = sueco

mail-problem-unreachable = No se pudo contactar con el servidor. ¿Son correctos el nombre del servidor y el puerto, y el ordenador tiene conexión?
mail-problem-tls = No se pudo establecer la conexión cifrada.
mail-problem-login = El proveedor rechazó el inicio de sesión: contraseña incorrecta, IMAP desactivado o se necesita una contraseña de aplicación.
mail-problem-sending = La lectura funciona, pero el servidor de envío rechazó el inicio de sesión.
mail-problem-no-password = No hay contraseña para este buzón en el almacén de contraseñas. Quite el buzón y vuelva a añadirlo.
mail-problem-no-store = No hay ningún almacén de contraseñas disponible en este ordenador (en Linux, por ejemplo, GNOME Keyring o KWallet). Sin uno, Setaright no puede guardar ni leer una contraseña o una clave de inicio de sesión.
mail-problem-other = Falló la comprobación del buzón.
mail-problem-detail = Detalle técnico: { $detail }
provider-unknown = Setaright no conoce los nombres de servidor de este proveedor. Introdúzcalos en «IMAP / SMTP».

provider-hint-gmx = Active primero el acceso POP3/IMAP en los ajustes de GMX. GMX lo desactiva de nuevo tras un largo periodo sin uso.
provider-hint-webde = Active primero el acceso POP3/IMAP en los ajustes de WEB.DE. WEB.DE lo desactiva de nuevo tras un largo periodo sin uso.
provider-hint-gmail = IMAP está siempre activado. Iniciar sesión con contraseña requiere la verificación en dos pasos y una contraseña de aplicación; Google dice que no se recomiendan las contraseñas de aplicación.
provider-hint-icloud = Cree una contraseña específica de la aplicación para su cuenta de Apple y úsela aquí.
provider-hint-t-online = Los programas de correo necesitan la contraseña aparte «Passwort für E-Mail-Programme», que se define en el centro de clientes de Telekom.
provider-hint-mailbox = El nombre de usuario es la dirección principal. Con inicio de sesión en dos factores se necesita una contraseña de aplicación.
provider-hint-posteo = El nombre de usuario es la dirección completa de Posteo. Cree una contraseña de aplicación y úsela para los dos servidores.
provider-hint-microsoft = Microsoft ya no acepta contraseñas de programas de correo (desde el 16 de septiembre de 2024). Use «Iniciar sesión en el navegador»: inicia sesión en la propia página de Microsoft. Primero, en Outlook.com, active Configuración, Correo, Reenvío e IMAP, «Permitir que dispositivos y aplicaciones usen IMAP».
provider-hint-yahoo = Cree una contraseña de aplicación en los ajustes de seguridad de su cuenta de Yahoo o AOL y úsela aquí.
provider-hint-orange = Según se informa: active el acceso POP/IMAP en los ajustes de seguridad de la cuenta (puede hacer falta la red de su Livebox en casa) y cree la contraseña para programas de correo de terceros.
provider-hint-libero = Con inicio de sesión en dos pasos, Libero necesita una contraseña específica de la aplicación («Password Sicura specifica per app»). Según se informa, IMAP puede estar limitado en las cuentas gratuitas.
provider-hint-wp = Según se informa: active IMAP en Opcje > IMAP/POP; con inicio de sesión en dos pasos, use la contraseña para programas de correo.
provider-hint-onet = Según se informa: active IMAP en Ustawienia > Konto; con inicio de sesión en dos pasos, use una contraseña de aplicación.
provider-hint-interia = Según se informa: ponga «korzystam z programu pocztowego» en TAK. Según se informa, el inicio de sesión en dos pasos bloquea por completo los programas de correo.
provider-hint-seznam = Con inicio de sesión en dos pasos, Seznam necesita una contraseña de acceso aparte para programas de correo. En Seznam existe el inicio de sesión en el navegador, pero aún no está en Setaright.
provider-hint-tuta = Tuta no deja entrar a ningún programa de correo en el buzón. Elija «Sin conexión»: Setaright prepara cada carta y usted la envía desde Tuta.
provider-hint-proton = Proton solo deja entrar a los programas de correo mediante Proton Bridge en los planes de pago. Sin él, elija «Sin conexión».

## What the engine refuses, in your words (A0c).
problem-other = Eso no ha funcionado.
problem-detail-not-yours = Este dato no es uno de los suyos, o ya va en todas las cartas.
problem-already-sent = Esta carta ya se envió y no se puede cambiar.
problem-saved-for-mail-program = Esta carta se guardó para su programa de correo y ya no se puede cambiar. Haga un borrador nuevo.
problem-details-requests-only = Los datos solo se pueden elegir para solicitudes de acceso y de supresión.
problem-draft-edited = Esta carta ya no coincide con su texto: se editó, o el texto o sus datos han cambiado desde entonces. Haga un borrador nuevo para elegir datos.
problem-answer-gap = La carta todavía tiene el hueco marcado. Escriba primero ahí su respuesta; después se podrá enviar.
problem-no-details-place = Su propio texto de carta no tiene sitio para más datos. Ponga { "{{details}}" } en una línea aparte donde deban ir.
problem-letter-needs-name = La carta necesita su nombre. Añádalo en «Sus datos».
problem-letter-needs-address = La carta necesita su dirección postal. Añádala en «Sus datos».
problem-letter-needs-company = La carta necesita el nombre de la empresa.
problem-empty = Escriba algo primero.
problem-detail-kind = Setaright no conoce este tipo de dato.
problem-not-email = «{ $value }» no es una dirección de correo electrónico.
problem-detail-exists = «{ $value }» ya existe.
problem-directory-empty = El directorio de empresas está vacío. Cárguelo en «Empresas».
problem-record-no-email = El directorio no tiene ni correo electrónico ni dirección postal de { $company }; Setaright no puede escribirle. No se ha redactado nada.
problem-publisher-http = Datenanfragen.de respondió con el error HTTP { $code }. No se cambió nada.
problem-directory-shrank = La versión nueva tiene solo { $new } empresas frente a las { $now } actuales. Parece defectuosa, así que no se cambió nada.
problem-directory-unreadable = No se pudo leer el directorio publicado. No se cambió nada.
problem-not-overdue = Esta solicitud aún no tiene retraso. Se ofrece un recordatorio cuando el plazo haya vencido.
problem-no-connection = El buzón { $account } no tiene conexión; Setaright no puede enviar desde él. Envíe la carta desde su propio programa de correo.
directory-problem = No se pudo cargar el directorio. ¿El ordenador tiene conexión?

## Local AI in the app (A6).
ai-read = { $count ->
        [one] La IA local leyó una respuesta que las reglas fijas dejaron abierta.
       *[other] La IA local leyó { $count } respuestas que las reglas fijas dejaron abiertas.
    } Sus sugerencias solo cuentan cuando usted las acepta.
ai-no-model = La IA local está activada, pero no hay ningún modelo configurado (Ajustes). Lo que las reglas fijas dejaron abierto le espera sin sugerencia.
ai-not-started = No se pudo iniciar la IA local. Lo que las reglas fijas dejaron abierto le espera sin sugerencia.
ai-model-ready = Modelo: { $file } ({ $size } GB), en este ordenador. Se inicia solo cuando una respuesta lo necesita y se detiene después.
ai-model-missing = Aún no hay ningún modelo configurado. Descargue uno con un clic, o introduzca la ruta de un archivo de modelo (.gguf).
ai-no-runner = No se encontró en este ordenador el programa llama.cpp («llama-server»).
ai-engine-packed = Programa de IA: llama.cpp { $version }, incluido en la aplicación.
ai-engine-other = Programa de IA: llama.cpp { $version }, de { $path }.
ai-model-no-file = No hay ningún archivo en { $path }.
ai-model-path = Archivo de modelo (.gguf)
ai-model-save = Guardar

## Record notes next to a letter (A9).
letter-record-notes = Lo que dice el directorio de empresas
letter-record-notes-hint = Solo a título informativo: Setaright no cambia nada en la carta por ello.

## Server settings from Thunderbird's database (M6).
mailbox-checked-ispdb = Conectado. La lectura y el envío funcionan; no se ha cambiado nada en el buzón. Los ajustes del servidor proceden de la base de datos de Thunderbird ({ $provider }); el inicio de sesión de hace un momento los ha confirmado.
mailbox-ispdb-unchecked = Los ajustes del servidor proceden de la base de datos de Thunderbird ({ $provider }) y Setaright no los ha comprobado. Puede introducir otros en «IMAP / SMTP».

## Browser sign-in in the app (M1).
signin-button = Iniciar sesión en el navegador
signin-microsoft = Iniciar sesión con Outlook.com / Hotmail
signin-google = Iniciar sesión con Gmail
signin-no-address = El proveedor no indicó con qué dirección inició sesión. No se guardó nada. Escriba la dirección arriba y vuelva a iniciar sesión.
signin-other-address = Inició sesión como { $signed }, pero arriba escribió { $typed }. No se guardó nada. Vacíe el campo o escriba la dirección con la que inició sesión.
signin-waiting = Esperando el inicio de sesión en el navegador …
signin-note = Para Outlook.com, Hotmail, Live y Gmail: inicia sesión en la propia página del proveedor. Setaright nunca ve su contraseña; el almacén de contraseñas guarda solo una clave de inicio de sesión, que puede retirar en el proveedor en cualquier momento.
signin-not-offered = Setaright no tiene inicio de sesión en el navegador para { $email }. Use una contraseña o una contraseña de aplicación.
signin-not-registered = El inicio de sesión con { $provider } llegará cuando Setaright esté registrado allí como aplicación. Hasta entonces, elija «Sin conexión» y envíe las cartas desde su propio programa de correo.
signin-failed = El inicio de sesión en el navegador no funcionó. No se guardó nada.
signin-no-refresh = El proveedor no dio una clave de inicio de sesión duradera. No se guardó nada.
mailbox-signed-in = Sesión iniciada ({ $provider }). La lectura y el envío funcionan; no se ha cambiado nada en el buzón. Setaright nunca vio su contraseña.
problem-signin-timeout = El inicio de sesión en el navegador no se terminó en 5 minutos. No se guardó nada.
problem-signin-mismatch = La respuesta del navegador no correspondía a este inicio de sesión. No se guardó nada.
problem-signin-refused = El proveedor rechazó el inicio de sesión ({ $code }). No se guardó nada.

## Downloading the model, only on a click (A6).
ai-download = Descargar modelo: { $name } ({ $size } GB)
ai-download-licence = Gemma 4 de Google DeepMind, licencia Apache 2.0. Solo se descarga cuando usted hace clic, directamente desde Hugging Face, y se comprueba antes de usarse. Hugging Face solo ve la dirección de este ordenador.
ai-download-progress = { $done } de { $total } GB descargados
ai-download-cancel = Detener
ai-download-cancelled = Detenido. El siguiente clic continúa donde se quedó.
ai-download-done = Modelo descargado y comprobado. La IA local está lista.
ai-download-failed = No se pudo descargar el modelo.
ai-download-running = Ya se está descargando un modelo.
ai-model-delete = Borrar el archivo del modelo ({ $size } GB)
ai-model-deleted = Archivo del modelo borrado.

## Changing a letter yourself.
letter-edit = Cambiar el texto
letter-edit-save = Guardar cambios
letter-edit-cancel = Cancelar
letter-edit-note = Solo cambia esta carta; el texto integrado se queda como está. Después vuelve a leer toda la carta antes de que pueda enviarse.
letter-edit-subject = Asunto
letter-edited = Carta cambiada. Vuelva a leerla toda.
problem-subject-empty = La carta necesita un asunto.
problem-body-empty = La carta necesita un texto debajo del asunto.
problem-placeholder = La carta aún contiene marcadores con {"{{"}. Escriba los datos.
problem-too-long = La carta es demasiado larga.

## Your own letter texts.
settings-letter-texts = Textos de cartas
own-texts-intro = Puede sustituir cada texto de carta integrado por el suyo. Se usa para todas las cartas nuevas de ese tipo; las cartas ya redactadas se quedan como están. Setaright rellena los marcadores cuando redacta una carta.
own-text-tag = texto propio
built-in-text-tag = integrado
own-text-edit = Editar
own-text-placeholders = Marcadores que esta carta puede rellenar:
own-text-save = Guardar como mi texto
own-text-reset-button = Volver a usar el texto integrado
own-text-saved = Texto propio guardado. Las cartas nuevas de este tipo lo usan.
own-text-reset = Se vuelve a usar el texto integrado.
own-text-note-name = Nota: el texto no usa {"{{name}}"}, así que no dice quién es usted.
own-text-note-details = Nota: el texto no usa {"{{details}}"}; los datos que elija para una carta (una antigua dirección de correo, por ejemplo) no pueden incluirse.
own-text-note-request-date = Nota: el recordatorio no usa {"{{request_date}}"}, así que no dice a qué solicitud se refiere.
problem-unclosed = El texto tiene un {"{{"} sin su cierre {"}}"}.
problem-unknown-placeholder = { $name } no es un marcador que esta carta pueda rellenar.
check-mail-running = Los buzones se están leyendo ahora mismo. Inténtelo de nuevo en un momento.

## Encryption and recovery key.
recovery-title = Su clave de recuperación
recovery-intro = Sus datos en Setaright están cifrados. La clave se guarda en el almacén de contraseñas de este ordenador; no hay nada que escribir. Anote estas 24 palabras en papel y guárdelas bien: solo con ellas se pueden abrir de nuevo sus datos si se pierde el almacén de contraseñas o se cambia de ordenador.
recovery-warning = Sin el almacén de contraseñas y sin estas palabras, sus datos ya no se pueden leer. Entonces nadie puede restaurarlos, ni siquiera nosotros. Los originales de sus cartas y respuestas siguen en su buzón.
recovery-confirm-check = He anotado las 24 palabras.
recovery-continue = Continuar
restore-title = Desbloquear sus datos
restore-intro = Sus datos están cifrados, pero su clave no está en el almacén de contraseñas de este ordenador, por ejemplo tras cambiar de ordenador. Introduzca sus 24 palabras, separadas por espacios.
restore-button = Desbloquear
restore-done = Desbloqueado. La clave vuelve a estar en el almacén de contraseñas de este ordenador.
problem-recovery-invalid = No son 24 palabras de recuperación válidas. Compruebe cada palabra.
problem-recovery-wrong = Estas palabras no abren estos datos. ¿Pertenecen a otra configuración?

## Deleting stored replies.
reply-delete = Borrar esta respuesta
reply-delete-confirm = ¿Borrarla? Setaright olvida esta respuesta y su etiqueta. El original se queda en su buzón.
reply-delete-yes = Sí, borrar
reply-delete-no = Cancelar
reply-deleted = Respuesta borrada. El original sigue en su buzón.
settings-stored-replies = Respuestas guardadas
replies-delete-all = Borrar todas las respuestas guardadas
replies-delete-all-confirm = ¿Borrarlas todas? Setaright olvida todas las respuestas y sus etiquetas; sus solicitudes, cartas y plazos se quedan. Los originales se quedan en sus buzones.
replies-deleted-all = { $count ->
        [0] No había respuestas guardadas.
        [one] Una respuesta borrada.
       *[other] { $count } respuestas borradas.
    } Los originales siguen en sus buzones.
replies-keep-note = Setaright no borra nada por sí solo. Las respuestas siguen guardadas hasta que usted las borre.
search-all-countries = Mostrar también empresas de otros países

## Two more fixed labels (L3, 12 Nov 2026).
label-undeliverable = No entregada
label-undeliverable-desc = Un servidor de correo informa de que la solicitud no se pudo entregar. Puede que la empresa nunca la recibiera.
label-portal_requested = Remite a un formulario o portal
label-portal_requested-desc = La empresa pide que la solicitud se haga mediante un formulario web, un portal u otro canal.
rule-undeliverable_period_not_running = La solicitud no se entregó: no corre ningún plazo hasta que usted la envíe de nuevo.
rule-portal_requested_does_not_move_the_date = Remitir a un formulario o portal no cambia el plazo.
status-undeliverable = No entregada
extra-title = Más listas de empresas
extra-intro = Listas de contactos de protección de datos de otros países, de fuentes públicas. Una lista se descarga solo cuando usted hace clic, directamente desde donde está publicada, y se guarda en este ordenador. Setaright no ha comprobado sus entradas; cuando el directorio principal tiene la empresa, se usa su entrada.
extra-cnil-name = Francia: organizaciones con delegado de protección de datos (CNIL)
extra-cnil-about = Unos 34 MB. Solo se conservan direcciones de una función, como dpo@; se omiten las direcciones que puedan nombrar a una persona y los números de teléfono.
extra-mddr-name = Países Bajos: My Data Done Right
extra-mddr-about = Unos 2 MB, obtenidos en partes pequeñas. En parte desactualizada.
extra-load = Descargar
extra-reload = Descargar de nuevo
extra-remove = Quitar
extra-loading = Descargando … esto puede tardar un minuto.
extra-have = Organizaciones: { $count }. Fuente: { $source }
extra-loaded = Hecho. Organizaciones incorporadas: { $count }.
extra-removed = La lista se quitó de este ordenador.
notices-title = Avisos de código abierto
notices-intro = Setaright está hecho con software de código abierto y usa datos abiertos. Aquí están sus nombres y licencias.
notices-show = Mostrar
rule-three_months_dsg_ekd = Tres meses desde el día en que llegó la solicitud (§ 16, apdo. 3, DSG-EKD, ley eclesiástica de protección de datos).
rule-extension_not_applied_dsg_ekd = No se calcula una prórroga según la ley eclesiástica: la fecha se mantiene.
extra-maybe-newer = data.gouv.fr actualiza esta lista cada mes; puede haber una versión más reciente. Descárguela de nuevo para obtenerla.
about-title = Acerca de Setaright
about-free = Setaright es gratuito y de código abierto. Si le resulta útil, puede apoyar su desarrollo.
about-support = Apoyar el proyecto

## Redesigned screens.
nav-home = Inicio
ask-company = + Escribir a una empresa
ask-by-name = Buscar una empresa por nombre
ask-title = Escribir a una empresa
ask-intro = Busque por nombre, o
back-home = ← Inicio
choose-address = Elegir una dirección
connect-title = ¿Qué empresas tienen sus datos?
connect-intro = Conecte el buzón que usa para compras y cuentas. Setaright muestra las empresas que le escriben. Usted decide quién recibe una solicitud.
connect-privacy = Solo se leen el remitente y la fecha de cada mensaje, nunca el texto. Todo se queda en este ordenador. Con Outlook.com y Gmail inicia sesión en su propia página; Setaright nunca ve su contraseña.
connect-skip = Omitir: elegiré empresas por nombre
country-home-question = ¿Dónde vive?
country-others = Otros países donde compra o tiene cuentas
find-in-mailbox = elija entre las empresas de su buzón
found-heading = Empresas que le escriben: { $count }
found-scanning-note = Solo remitentes y fechas. Tarda alrededor de un minuto.
found-show-all = Mostrar { $count } más
found-tick = Marque a quién quiere escribir. Todavía no se envía nada.
found-wrote = último mensaje el { $date } · mensajes: { $count }
goes-to = Se envía a { $address }
helper-title = Asistente de respuestas
helper-use = Usar el asistente de respuestas
helper-settings-intro = El asistente de respuestas lee las respuestas de las empresas en este ordenador y sugiere qué significan. Usted siempre confirma. Ningún correo sale de este ordenador.
helper-offer-title = Ha llegado su primera respuesta
helper-offer-text = Un asistente puede leer las respuestas de las empresas y decirle qué significan. Funciona en este ordenador, así que ningún correo sale de él. Una descarga de unos 3 GB.
helper-by-hand = Las clasifico yo
helper-download = Descargar el asistente de respuestas
helper-downloading = Descargando el asistente de respuestas …
home-empty-title = Aún no hay solicitudes
home-empty-intro = Encuentre las empresas que le escriben, o escriba a una por su nombre.
home-tab-all = Todas
home-tab-needs = Para usted
home-tab-wait = En espera
home-tab-done = Hechas
later = Más tarde
letter-included = Qué se incluye
looks-like = Esto parece
something-else = No, es otra cosa
what-does-it-say = ¿Qué dice esta respuesta?
mailbox-other = Otro buzón (Movistar, Yahoo …)
no-email-has-post = No hay ninguna dirección de correo registrada. Escriba una o envíe una carta por correo postal.
no-reply-warning = Parece una dirección no-reply. Puede que nadie lea lo que envíe allí.
prepare-requests = Preparar solicitudes: { $count }
privacy-policy-tip = Consejo: la política de privacidad de la empresa suele indicar la dirección correcta.
request-kept = Guardada como borrador. La encontrará en Inicio.
request-n-of = Solicitud { $n } de { $total }
request-skip = Omitir
search-label = Nombre de la empresa
sender-choice = { $address } · mensajes: { $count }
senders-found = Encontradas en su buzón. Elija una:
settings-more = Más
setup-step-of = Paso { $step } de { $steps }
typed-example = p. ej. privacidad@empresa.example
typed-label = Enviar la solicitud a esta dirección de correo
welcome-title = Recupere sus datos
welcome-intro = Setaright pregunta a las empresas qué saben de usted, o les pide que lo borren, y sigue sus respuestas. Funciona solo en este ordenador.
who-title = ¿Quién hace la solicitud?
who-intro = Las empresas necesitan su nombre y dirección para encontrarle en sus registros. Lo escribe una vez; se queda en este ordenador.
who-name = Nombre completo
who-street = Calle y número
who-postcode = Código postal
who-town = Localidad
who-needed = Rellene nombre, calle y localidad.
who-continue = Mostrar las solicitudes
who-optional = Opcional: ayudar a las empresas a encontrarle
who-optional-note = Se incluyen en cada solicitud nueva, para que la empresa encuentre también registros antiguos. Puede desmarcarlos en cualquier solicitud.
who-former = Una dirección anterior
who-former-example = p. ej. Calle Vieja 5, 28001 Madrid
who-former-note = dirección anterior
who-other = Otra dirección de correo que haya usado
who-other-example = p. ej. lucia1987@hotmail.es
write-by-post = Enviar mejor una carta por correo postal
write-to-address = Escribir una solicitud a esta dirección
who-now = Su nombre y su dirección actual
who-save = Guardar y revisar las solicitudes
who-missing = Rellene este campo.
who-email-bad = No es una dirección de correo.
who-remove = Quitar
who-other-addresses = Direcciones anteriores
who-add-address = Añadir una dirección anterior
who-other-emails = Otras direcciones de correo que usó
who-add-email = Añadir una dirección de correo
home-find-button = Buscar empresas en mi buzón
draft-delete = Eliminar esta solicitud
draft-delete-confirm = Haga clic de nuevo para eliminar
draft-delete-note = Nunca se envió, así que la empresa no sabe nada.
draft-deleted = Solicitud eliminada.
draft-delete-sent = Una solicitud enviada queda registrada y no se puede eliminar.
address-from-directory-short = Del directorio { $source }
request-next-running = La empresa tiene hasta el { $date } para responder. Cuando llegue la respuesta, Setaright la mostrará aquí.
request-next-reply = Ha llegado una respuesta. Léala y confirme lo que dice.
request-next-overdue = El plazo ha vencido sin una respuesta completa. Lo habitual ahora es un recordatorio.
request-next-waiting = La empresa necesita algo de usted antes de responder. Lea su última respuesta.
request-next-question = La empresa le ha hecho una pregunta. Redacte su respuesta, escríbala en el hueco marcado, revísela y envíela. Hasta que responda, Setaright no puede saber si el plazo de la empresa está corriendo.
request-next-closed = Esta solicitud está cerrada. No queda nada por hacer.
reply-to-request = Ver la solicitud
provider-guide-title = Antes de conectar { $provider }
provider-guide-empty = Escriba arriba su dirección de correo: Setaright le mostrará qué activar primero en su proveedor.
provider-steps-gmx =
    Inicie sesión en gmx.net desde un ordenador. Haga clic en el círculo con sus iniciales y luego en «E-Mail-Einstellungen».
    En «E-Mail empfangen», abra «POP3/IMAP» y active «POP3- und IMAP-Zugriff erlauben».
    Con inicio de sesión en dos pasos: en «Account verwalten», «Login & Sicherheit», «App-Passwörter», cree una contraseña de aplicación y escríbala abajo en lugar de su contraseña de GMX.
    GMX desactiva este acceso tras mucho tiempo sin uso. Si Setaright deja de conectar, vuelva a activarlo.
provider-steps-webde =
    Inicie sesión en web.de desde un ordenador. Haga clic en el círculo con sus iniciales y luego en «E-Mail-Einstellungen».
    En «E-Mail empfangen», abra «POP3/IMAP» y active «POP3- und IMAP-Zugriff erlauben».
    Con inicio de sesión en dos pasos: en «Account verwalten», «Login & Sicherheit», «App-Passwörter», cree una contraseña de aplicación y escríbala abajo en lugar de su contraseña de WEB.DE.
    WEB.DE desactiva este acceso tras mucho tiempo sin uso. Si Setaright deja de conectar, vuelva a activarlo.
provider-steps-gmail =
    Lo más fácil: use el botón de Gmail de arriba. Así no necesita contraseña aquí.
    Para usar una contraseña: active la verificación en dos pasos en su cuenta de Google.
    Cree una contraseña de aplicación en myaccount.google.com/apppasswords y escríbala abajo.
provider-steps-icloud =
    Inicie sesión en account.apple.com. La autenticación de doble factor debe estar activada.
    En «Sign-In and Security», elija «App-Specific Passwords» y cree una.
    Escriba esa contraseña abajo, no la de su cuenta de Apple.
provider-steps-mailbox =
    En mailbox.org, haga clic en la rueda dentada y luego en «Alle Einstellungen», «Sicherheit», «E-Mail-App-Passwörter».
    Cree una contraseña para IMAP y SMTP y escríbala abajo. Con inicio de sesión en dos pasos es obligatoria; sin él, también sirve su contraseña normal.
provider-steps-t-online =
    Inicie sesión en el Kundencenter de Telekom. Abra «Profil verwalten», «Login-Daten», «Weitere Passwörter».
    Defina allí la contraseña «Passwort für E-Mail-Programme». No debe ser igual que su contraseña de acceso a Telekom. Escríbala abajo.
    Desde el extranjero, Telekom solo permite enviar y recibir correo en su propia app Mail o en el E-Mail Center, así que Setaright puede no conectar mientras viaja.
provider-steps-posteo =
    En el webmail de Posteo, abra los ajustes y luego «My account», «Password and security».
    En «App passwords», cree una y confirme con su contraseña de Posteo. Cópiela enseguida: Posteo la muestra solo una vez.
    Escríbala abajo. Si está activada la «protección adicional de la cuenta de correo» (additional email account protection), la necesita; si no, también sirve su contraseña normal de Posteo.
provider-steps-yahoo =
    Abra la página de seguridad de su cuenta de Yahoo: login.yahoo.com/account/security.
    En «External connections», elija «Create app password», póngale un nombre y genérela.
    Escriba esa contraseña abajo.

suggest-button = Sugerir respuestas
suggest-intro = El asistente de este ordenador puede sugerir respuestas a la pregunta de la empresa. Usted elige una y aún puede cambiarla. No se envía nada.
suggest-working = El asistente está leyendo la pregunta. Puede tardar un minuto.
suggest-pick = Usar esta respuesta
suggest-not-possible = Solo se pueden sugerir respuestas para una respuesta sin enviar a la pregunta de una empresa.
suggest-no-helper = El asistente de respuestas no está activado. Actívelo en los ajustes para recibir respuestas sugeridas, o escriba usted mismo la respuesta.
suggest-failed = El asistente no pudo sugerir una respuesta esta vez. Escríbala usted mismo, por favor.
