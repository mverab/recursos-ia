# Hermes Agent en tu teléfono, gratis y con tu propia computadora

Conecta la app oficial de Hermes Agent (iPhone y Android) al Hermes que ya corre en tu computadora, sin pagar la versión en la nube. Aquí están los seis pasos, los prompts del video y las dos cosas que nunca debes hacer.

**Nivel:** básico.

**Qué es y qué no es:** la app no corre el agente dentro del teléfono, es un control remoto del Hermes de tu computadora. Si tu computadora está apagada o dormida, el agente no contesta.

## Lo que necesitas

- **Hermes Agent** instalado en tu computadora y con un modelo ya conectado.
- **Un iPhone con iOS 26 o superior, o un Android 9 o superior.**
- **Una cuenta de Nous Portal**, que es gratuita. La app la usa para comprobar que eres tú.
- **Tailscale** en la computadora y en el teléfono, con la misma cuenta. El plan personal es gratuito.

## Descarga la app real

En las tiendas hay apps con un nombre muy parecido. La oficial dice **Nous Research** como desarrollador:

- iPhone y iPad: [App Store](https://apps.apple.com/us/app/hermes-agent-by-nous-research/id6807440627)
- Android: [Google Play](https://play.google.com/store/apps/details?id=ai.nousresearch.hermes.mobile)

Si ya escribiste una clave o tu sesión en una app que no era la oficial, la documentación recomienda revocar esas claves en portal.nousresearch.com y cambiar las contraseñas que hayas repetido.

## Los seis pasos

**1. Actualiza Hermes en tu computadora.** Desde Hermes Desktop, o con `hermes update` en la terminal. La actualización instala el conector del teléfono (`hermes-mobile-app-connector`).

**2. Deja Hermes corriendo en segundo plano.** En Hermes Desktop: Settings → System → Startup → «Run Hermes in the background at login», encendido.

**3. Crea la dirección privada con Tailscale Serve.** Instala Tailscale en los dos dispositivos, entra con la misma cuenta y pídeselo a Hermes con el prompt 1 de abajo. Si prefieres hacerlo tú, estos son los comandos de la documentación:

```bash
tailscale serve status
tailscale serve --bg 9120
tailscale serve status
```

El primero es para ver si ya tenías otra ruta y no pisarla. Al final te queda una dirección como `https://tu-maquina.tu-red.ts.net`. Si es la primera vez que usas Serve, Tailscale te da un enlace para aprobarlo en el navegador; apruébalo y repite el comando.

**4. Activa el acceso web.** En Hermes Desktop:

1. Settings → Providers, pestaña Accounts → inicia sesión en Nous Portal hasta que diga **Connected**.
2. Settings → Machines → Web access → **My own URL** → pega tu dirección → **Start** hasta que diga **Running**.

**5. Conecta el teléfono.** Con Tailscale conectado en el teléfono, abre la app y toca **Connect to a Self-Hosted Server**. En **Direct** escribe tu dirección completa, sin ningún puerto al final, toca **Connect**, inicia sesión con tu cuenta de Nous y elige qué agentes quieres ver. Si ya tenías la app con otro servidor, entra por Settings → Self-Hosted Instances → **+** y escribe la dirección en **Gateway address**. Si antes te sale una pantalla con planes de pago, no tienes que comprar nada: regresa y busca esa opción.

**6. Activa las notificaciones.** En la app: Settings → Notifications → Servers → tu servidor → **Set up notifications** hasta que diga **Paired**. Deja encendido «Approvals & Questions» y usa **Send Test** para comprobar que llegan.

**Compruébalo:** apaga el Wi-Fi del teléfono, deja Tailscale encendido y mándale un mensaje a tu agente. Si te contesta, ya lo puedes usar desde la calle.

## Dos cosas que nunca debes hacer

> **Nunca uses `tailscale funnel` en lugar de `tailscale serve`.** Funnel publica tu agente en internet. Serve solo deja entrar a los dispositivos de tu cuenta.

> **Nunca abras el puerto 9120 en tu router.** Hermes escucha ahí sin cifrar, y quien entre controla todo lo que tu agente puede hacer.

## Los prompts del video

**Prompt 1 · Crear la dirección privada** (en Hermes Desktop)

```text
Activa Tailscale Serve para el puerto 9120 sin tocar ninguna otra ruta que ya exista, y dame la dirección https que termina en ts.net
```

**Prompt 2 · Una tarea que te pide permiso** (en Hermes Desktop, y la apruebas desde el teléfono)

```text
Revisa la carpeta de descargas, dime qué archivos tienen más de 30 días y bórralos cuando yo lo apruebe
```

Este prompt borra archivos de verdad. Lee la lista completa antes de aprobar. En el video lo uso con una carpeta llamada «Descargas de prueba», llena de archivos de relleno; haz lo mismo la primera vez.

Deja el modo de aprobación en **Manual** y usa **Allow Once**: con Always Allow o en YOLO tu agente ya no te pregunta. Y si le pides vaciar la papelera, borra todo lo que haya en ella, no solo lo de esta tarea.

**Prompt 3 · Leer algo que compartes desde otra app** (en el teléfono: compartir → Hermes)

```text
Léelo y guárdame en una nota las tres ideas que me sirven para el canal
```

**Prompt 4 · Una rutina sin llenar formularios** (en el teléfono)

```text
Todos los días a las 7 de la mañana revisa qué se publicó sobre agentes de inteligencia artificial en las últimas 24 horas y mándame un resumen de cinco puntos con sus enlaces
```

**Prompt 5 · Guardar una idea dictándola** (en el teléfono: toca el micrófono que está junto al botón de enviar, habla y revisa el texto antes de mandarlo)

```text
Guarda esta idea para un video y recuérdamela mañana cuando esté en la computadora
```

## Si no conecta

| Qué pasa | Qué revisar |
| --- | --- |
| La app no encuentra tu computadora | Que Tailscale diga Connected en el teléfono y que tu computadora aparezca en la lista |
| Antes funcionaba y ya no | Que tu computadora esté despierta y con tu sesión iniciada |
| La dirección no entra | Que empiece con `https://` y no termine en `:9120` |
| Todo parece bien y sigue sin entrar | Que Settings → Machines → Web access diga Running |
| No puedes emparejar las notificaciones | Que `hermes plugins list` muestre `hermes-mobile-app-connector` instalado y activo |

## Límites que conviene saber

- Los planes y créditos que se venden dentro de la app son para Hermes Cloud. Con tu propia computadora no hacen falta, pero el modelo que conectes puede tener su propio costo o límite.
- Hermes espera cada aprobación cinco minutos por defecto. Si no contestas a tiempo, cancela esa acción y tienes que volver a pedírsela. El tiempo se cambia con `approvals.timeout` (en segundos) en la configuración de Hermes.
- Con el iPhone bloqueado, la notificación llega sin contenido ni botones.
- Las fichas de las tiendas mencionan calendario, recordatorios y datos de salud. La documentación dice que esas integraciones todavía no están activadas.
- Las rutinas corren en tu computadora: si está apagada a esa hora, no se ejecutan.

Fuente de los pasos: [documentación oficial de Hermes Mobile](https://hermesagent.com/docs/user-guide/mobile), leída el 21 de diciembre de 2026.

¿Quieres armar el tuyo con ayuda en vivo? Lo hacemos cada sábado en la [Cofradía Agéntica](https://www.skool.com/cofradia).
