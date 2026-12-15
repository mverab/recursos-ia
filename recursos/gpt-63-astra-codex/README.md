# GPT 6.3 Astra en Codex: los 6 prompts

Los seis prompts del video, tal cual los corrí: uno por construcción, en un solo intento y sin pedir correcciones de diseño.

**Nivel:** básico. **Necesitas:** [Codex CLI](https://github.com/openai/codex) y una cuenta de ChatGPT con acceso a Codex. Yo usé el plan Plus. Cada corrida gasta tu límite de uso.

## Prepáralo (Mac y Linux)

1. Instala Codex:

   ```bash
   curl -fsSL https://chatgpt.com/codex/install.sh | sh
   ```

2. Crea una carpeta vacía, entra en ella y escribe `codex`.
3. Escribe `/model`. Elige **GPT-6.3-Astra** y el esfuerzo **Extra high**.
4. Pega uno de los prompts y déjalo trabajar.

## Los prompts

**1. Videojuego 3D de wingsuit** · 21.7 min · publicado por [@axndy__](https://x.com/axndy__/status/2131549502469439868)

```text
make an extremely impressive 3D wingsuit game, flying through a neon city at night. go all out.
```

**2. Web de una marca de lujo** · 22.1 min · publicado por [@mmoptibuilds](https://x.com/mmoptibuilds/status/2131652296572559762)

```text
build the most beautiful luxury brand website you can imagine.
```

**3. El mejor visual en menos de 100 KB** · 16.3 min · publicado por [@gabrielchua](https://x.com/gabrielchua/status/2131581548998840666)

```text
Without any skills/imagegen/referencing old chats, create the coolest visual you can create in a single HTML file <100KB
```

**4. Una nave por los anillos de un planeta** · 16.2 min · frase publicada por [@JasonMichalas](https://x.com/JasonMichalas/status/2131514253450305892)

```text
fly a spacecraft through giant’s rings in Three.js.
```

**5. Juego de demolición** · 17.7 min · prompt propio, en español

```text
Haz un juego de destrucción 3D impresionante que corra en el navegador: una bola de demolición contra una ciudad de edificios que se derrumban con física real, polvo y escombros. Un solo archivo HTML. Dalo todo.
```

**6. De una foto a un modelo 3D en Blender** · 18.2 min · prompt de [OhMyUnicorn](https://ohmyunicorn.com/labs/dream-loop/blender-cruiser-astra63/) (solo cambié la forma de abrir Blender en la Mac y añadí la nota de EEVEE de [たぬ](https://note.com/tank_ai/n/n1ab57be0fd5b))

Antes: instala [Blender](https://www.blender.org/download/) (gratis) y pon la foto de referencia en la carpeta como `reference.jpg`. La foto que usé es la de OhMyUnicorn.

```text
Recreate the warship in the reference image as a 3D model in Blender.
The reference is reference.jpg in this directory: look at it with your image tool first.
Blender 5.3 is installed on this Mac. Write bpy scripts here, run them with:
  /Applications/Blender.app/Contents/MacOS/Blender -b --python-exit-code 1 --python <script>.py
Render with Cycles (EEVEE crashes inside the Codex sandbox on macOS), then LOOK at the renders with your image tool.
Iterate until the render matches the reference: hull shape and bow, superstructure blocks and radar panels, mast, stack, deck gun, missile cells, flight deck and hangar, haze-grey paint.
Real-world scale in metres, separate named objects for the main parts.
Deliver in this directory: final.png (1920x1080 Cycles, similar 3/4 view) and cruiser.glb. Stop when you judge it matches.
```

## Cuatro cosas que conviene saber

- **Corre uno a la vez.** Lancé varios juntos y en once minutos me quedé sin uso en el plan Plus.
- **Si se corta, no empieces de cero.** Cuando vuelva tu límite, escribe `codex resume`, elige la sesión y dile «continúa». A mí se me cortaron los cinco primeros.
- **Abre siempre el resultado.** En los casos 4 y 5, Codex avisó que no pudo revisar la última versión en el navegador.
- **No te saldrá idéntico.** El mismo prompt da un resultado distinto cada vez.

**Estado:** corridos el 12 y 13 de diciembre de 2026 (Blender 5.3.1 en el caso 6) en una Mac, con Codex CLI 0.177.3 y GPT-6.3-Astra en esfuerzo extra alto. No lo he probado en Linux ni en Windows.
