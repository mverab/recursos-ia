# Conecta Higgsfield y SolidCraft a tu agente

Esta es la guía del video de Seedance 2.6 en el que Claude diseña un edificio en CAD y lo convierte en un anuncio inmobiliario. La idea es sencilla: copias el prompt de abajo, lo pegas en tu agente y él hace la instalación por ti. Si prefieres hacerlo a mano, abajo tienes los pasos.

Necesitas:
- Una cuenta en Higgsfield: https://higgsfield.ai/ab/mrvcvd
- Claude Code (o cualquier agente que acepte MCP: Codex, Hermes Agent, Gemini, Antigravity…).
- SolidCraft, un programa de CAD gratuito y de código abierto para Windows, Mac y Linux: https://solidcraft.io/download
- FFmpeg en tu computadora, para unir el recorrido en un video. Si no lo tienes, tu agente lo puede instalar.

Higgsfield no tiene apps móviles. Si ves una en la App Store o en la Play Store, no es suya. Todo se hace desde la computadora.

---

## Opción 1: que lo haga tu agente

Crea primero una carpeta para el proyecto (por ejemplo `~/torres-frente-al-mar`), abre tu agente dentro de ella, copia todo este bloque y pégalo:

```
Quiero conectar dos herramientas por MCP para diseñar un edificio en CAD y convertirlo en video con Seedance 2.6. Hazlo tú paso a paso y dime cuando necesites que yo haga algo.

1. SolidCraft: revisa si ya está instalado. Si no, dime que lo descargue de https://solidcraft.io/download y espera a que te confirme. Después conéctalo como servidor MCP de este agente, con permiso para guardar solo en esta carpeta del proyecto. Si usas Claude Code, el comando es:
   claude mcp add solidcraft -- solidcraft-cli mcp --allow-path <ruta de esta carpeta>
   (o, para ver el modelo construirse en la ventana de SolidCraft: solidcraft-cli mcp setup --client claude-code --live)

2. Higgsfield: agrega el servidor MCP de Higgsfield con la dirección https://mcp.higgsfield.ai/mcp. Cuando pida iniciar sesión, ábreme la página para que entre con mi cuenta de Higgsfield. Las instrucciones oficiales están en https://higgsfield.ai/mcp.

3. Revisa que FFmpeg esté instalado; si no, instálalo.

4. Cuando termines, dime qué tengo que reiniciar y luego comprueba que ves las herramientas de SolidCraft y de Higgsfield. En Claude Code, usa: claude mcp list

5. Para terminar, haz una prueba pequeña sin gastar créditos de video: en SolidCraft crea una caja de 10 x 10 x 3 metros, mídela y enséñame una captura.
```

Cuando termine, abre una conversación nueva y pide el modelo por su nombre, por ejemplo: «Usa Higgsfield para generar esto con Seedance 2.6».

---

## Opción 2: a mano

### 1. SolidCraft

1. Descárgalo de https://solidcraft.io/download e instálalo.
2. Crea una carpeta para el proyecto, por ejemplo `~/torres-frente-al-mar`.
3. En la terminal, conéctalo a Claude Code con permiso para guardar en esa carpeta:

   ```
   claude mcp add solidcraft -- solidcraft-cli mcp --allow-path ~/torres-frente-al-mar
   ```

   Si quieres ver cómo Claude construye el edificio dentro de la ventana de SolidCraft (lo que sale en el video), usa el modo en vivo:

   ```
   solidcraft-cli mcp setup --client claude-code --live
   ```

   En el modo en vivo, SolidCraft tiene que estar abierto mientras trabajas. En la Mac del video se abrió así: `open -a SolidCraft --args --control 7878`.
4. Reinicia Claude Code.

### 2. Higgsfield MCP

1. Entra a https://higgsfield.ai/mcp con tu cuenta de Higgsfield.
2. Pulsa el botón de Claude y sigue los pasos. Si no se abre Claude, ve a **Settings → Connectors → Add custom connector**, ponle de nombre Higgsfield, pega `https://mcp.higgsfield.ai/mcp` e inicia sesión.
3. Si usas Hermes Agent, en la terminal:

   ```
   hermes mcp add higgsfield --url https://mcp.higgsfield.ai/mcp --auth oauth
   hermes mcp login
   ```

4. Para ChatGPT y Codex, la página de MCP tiene su propio botón y sus pasos.

### 3. Comprueba que todo esté conectado

```
claude mcp list
```

Tienen que aparecer `solidcraft` (y `solidcraft-live` si usaste el modo en vivo) y Higgsfield. Si Seedance 2.6 no aparece en tu agente, abre una conversación nueva y pídelo por su nombre.

---

## Los prompts del video

Ya conectado todo, estos son los prompts que usé, en orden. Cambia lo que quieras: el número de torres, los pisos, la luz.

**1. Diseña el edificio**

```
Usa SolidCraft para diseñar un complejo residencial original: tres torres de 18, 14 y 22 pisos sobre un podio de 2 pisos, alrededor de un jardín con una alberca que se abre al mar, balcones curvos en todos los pisos, jardines en las azoteas, una playa con palmeras de un lado y una calle del otro. Usa medidas reales en metros. Mide el modelo y dime cuántos pisos y qué altura tiene cada torre. Enséñame capturas desde 4 ángulos: la calle, el lado, el mar y desde arriba.
```

**2. El recorrido de cámara**

```
Haz un recorrido de 15 segundos por el complejo con la cámara de SolidCraft, 16:9, 1280x720, 24 fps: sale desde la playa, pasa por encima del jardín, pasa junto a la torre más alta y acércate a los balcones. Planea la trayectoria en metros y muévete a una velocidad constante, sin giros bruscos. Nunca te acerques a menos de 10 metros de un edificio. Sin cuadrícula y sin ejes. Saca una captura por cuadro, únelos en un MP4 y enséñame un cuadro por cada segundo antes de seguir.
```

**3. De la maqueta a la película**

```
Usa Higgsfield Seedance 2.6 para convertir mi recorrido en un anuncio fotorrealista de una desarrolladora. Edita el video del recorrido: mantén el movimiento de cámara, los tiempos y cada edificio, piso y balcón exactamente como están. Hazlo real: vidrio que refleja el cielo, piedra cálida y madera, palmeras y una alberca iluminada, algunas personas en los balcones, hora dorada. Quita todos los colores planos y las líneas negras. Sonido: solo ambiente suave, sin música y sin voces. Sin texto, sin letreros y sin logos. Primero haz un borrador barato con Seedance 2.6 Flash y enséñame el recorrido y el borrador lado a lado. Cuando lo apruebe, haz el final con Seedance 2.6 y revísalo otra vez.
```

Si algo sale mal en el borrador, díselo tal cual. En el video, el mar quedó detrás de las torres del lado de la calle y lo corregí así:

```
En el borrador el mar quedó del lado equivocado: cuando la cámara mira hacia la calle, detrás de las torres va ciudad, no mar. Deja también los árboles redondos del jardín y la alberca como están en el recorrido. No cambies la cámara ni el edificio, y haz el final con Seedance 2.6 a 1080p con los 15 segundos completos.
```

**4. El narrador**

```
Escribe una narración del largo del anuncio: 4 líneas cortas de 7 palabras o menos, una por cada parte del recorrido. Usa Higgsfield para grabar las cuatro líneas con una voz tranquila, cálida y grave, colócalas sobre el recorrido encima del sonido ambiente y baja el ambiente mientras habla el narrador. Luego transcribe el resultado y enséñame el tiempo de cada línea junto a su parte.
```

---

## Consejos

- Mueve la cámara lento y a la misma velocidad. Los giros bruscos en la maqueta salen temblando en el video final.
- Diseña un edificio original. No copies un edificio famoso ni la marca de una desarrolladora.
- SolidCraft es un programa joven y cambia rápido: corre el flujo completo una vez antes de enseñárselo a un cliente.
- Prueba tus ideas en Seedance 2.6 Flash, que es más barato, y deja Seedance 2.6 para el final.
- Si en algunos cuadros desaparece el suelo o el mar, pídele a Claude que los construya como losetas.

En el video, el anuncio completo (borrador, corrección, final a 1080p y voz) costó 265 créditos y Claude trabajó unos 34 minutos.
