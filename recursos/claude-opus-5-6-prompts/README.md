# Claude Opus 5.6: los 6 prompts del video

Cuatro pruebas que se hacen solo con código y dos encargos de video, un comercial y un tráiler, en los que el modelo dirige y Muse Video 2 genera las tomas.

**Nivel:** básico para las pruebas 1 a 4, intermedio para la 5 y la 6.

**Necesitas:** Claude Code con acceso a Opus 5.6. Para la 5 y la 6, también una cuenta de [Higgsfield](https://higgsfield.ai/ab/sokwys), que patrocina el video.

## Cómo usarlos

1. Crea una carpeta vacía por prueba y abre Claude Code dentro de ella.
2. Escribe `/model` y elige Opus 5.6.
3. Copia un prompt, pégalo y déjalo trabajar sin interrumpirlo.
4. Abre el `index.html` que te deje en la carpeta.

Yo los corrí tal cual y sin pedir correcciones. En las tres primeras le agregué al prompt original las dos líneas del final, para que todos los modelos entregaran lo mismo con el mismo límite de tiempo.

## Las cuatro pruebas con código

| Prueba | Opus 5.5 | Opus 5.6 | GPT 6.3 Astra |
| --- | --- | --- | --- |
| Ratón sobre un queso | 9:49 | 8:43 | 16:00 |
| Pelícano en bicicleta | 21:44 | 16:09 | 18:46 |
| Comercial de un tenis | 16:48 | 12:50 | 22:04 |
| Pueblo nevado | 25:01 | 20:24 | 9:22 |

Son minutos y segundos de una sola corrida por modelo. Si los repites, te van a cambiar.

**1. El ratón sobre el queso** · publicado por [@HelloLillli](https://x.com/HelloLillli/status/2135275892675092821); lo adapté a Three.js

```text
Okay, make a game in Three.js.

Okay, what I want is for you to start off simple. In that game, let's just start simple. Make a small platform with a few obstacles. Don't spend too much time on the scenery. I want you to spend time on the main game mechanic.

The main character is a mouse. It's a very cute mouse.

It's going to be sitting on top of a cheese wheel, and that cheese wheel rolls forward. The rat kind of walks on it to make it start accelerating.

It has to turn around and then make it decelerate. Then it could steer it around to the left or the right.

And he can jump with it. He can jump, and he has to charge the jump. The more he charges, the more he goes up.

The way that he jumps with the cheese, he goes on his belly, and he puts both his arms and his legs around the cheese.

Then he kind of charges up the jump. When you release, he makes a small hop.

Un solo archivo HTML (index.html) que corra en el navegador; puedes cargar Three.js desde un CDN. Tienes 25 minutos.
```

**2. El pelícano en bicicleta** · publicado por [@alexalbert__](https://x.com/alexalbert__/status/2135100921264971953)

```text
A pelican riding a bicycle. Take it as far as it can possibly go.

Un solo archivo HTML (index.html) que corra en el navegador; puedes cargar Three.js desde un CDN. Tienes 25 minutos.
```

**3. El comercial de un tenis, en puro código** · publicado por [@chetaslua](https://x.com/chetaslua/status/2135152253741011212)

```text
sneaker commercial, 36 seconds. One taut thread knits the upper row by row, then the knit bonds to the sole. The shoe collapses as the rigid mold slides out, springs back into shape and takes a person’s weight. in pure code

Un solo archivo HTML (index.html) que corra en el navegador; puedes cargar Three.js desde un CDN. Tienes 25 minutos.
```

**4. El pueblo nevado en Nochebuena** · publicado por [@wade1on](https://x.com/wade1on/status/2135130756653482186), sin cambios

```text
Create a single self-contained HTML file that uses three.js (load it from a CDN) to show a small snowy city at night on Christmas Eve.

Requirements:
- 20 seconds long: a slow cinematic camera flight through the city that starts wide and ends close to a big decorated Christmas tree in the main square.
- Warm lit windows, street lamps, falling snow, string lights, a starry sky.
- It must look as good and as cinematic as possible.
- It plays automatically when the page opens. No user interaction, no UI, no text on screen.
- 16:9, fills the browser window.

Reply with only the complete code in one HTML file.
```

## Los dos encargos con Muse Video 2

Primero conecta Higgsfield. En la terminal:

```bash
claude mcp add --transport http higgsfield https://mcp.higgsfield.ai/mcp
```

Después abre Claude Code, escribe `/mcp` y entra con tu cuenta de Higgsfield.

Estos dos prompts están adaptados: los míos nombraban archivos de mi proyecto y aquí los cambié para que uses los tuyos. Revisa el límite de créditos antes de pegarlos, porque el modelo va a gastar hasta donde le digas.

**5. Del código a un comercial que parece filmado**

Pon en la carpeta el `index.html` que te salió de la prueba 3. A mí Opus 5.6 me lo entregó en 30 minutos y gastó 151 créditos; Astra tardó 21 minutos y gastó 97.

```text
En esta carpeta está index.html, un comercial de tenis de 36 segundos hecho con puro código. Conviértelo en un comercial que parezca filmado de verdad, con Muse Video 2, usando solo el conector MCP de Higgsfield.

La idea es que la animación sea la guía: Muse toma de ahí la cámara, las posiciones y los tiempos, y tú le dices de qué material real está hecha cada cosa. Primero haz un script que saque en video cualquier tramo de la animación.

1. Mira la animación completa y escribe en plan.md en qué tramos la divides y qué material, luz y sonido lleva cada uno. El dibujo del costado no puede recordar al de ninguna marca: si hace falta, cámbialo primero en el código.
2. Haz una prueba de 5 segundos con el tramo más difícil, ponla junto a la animación y compara cuadro por cuadro.
3. Genera todos los tramos con Muse Video 2, en 16:9. El tenis tiene que ser el mismo de principio a fin.
4. Elige el tramo que salió peor, explica qué falló y rehazlo.
5. Monta comercial.mp4, de 30 a 36 segundos y en 1080p, con el sonido bien mezclado, y comparacion.mp4, con la animación y el comercial lado a lado al mismo tiempo.

Tienes 45 minutos y hasta 200 créditos de Higgsfield. No me preguntes nada, decide tú. Al terminar deja en bitacora.md cada toma con su prompt, sus créditos, qué falló y cómo lo arreglaste.
```

**6. El tráiler de tu videojuego**

Pon en la carpeta un `historia.md` con tu historia y tus personajes, una carpeta `refs/` con el arte y un `musica.mp3` que tengas derecho a usar. El mío fue para Pregón, el juego del video: con Opus 5.6 fueron 35 minutos, 160 créditos y 18 tomas; con Astra, 17:32, 79 créditos y 12 tomas.

```text
Dirige el tráiler de 30 segundos de mi videojuego, usando solo el conector MCP de Higgsfield para generar imágenes y video. En esta carpeta te dejo historia.md con la historia y los personajes, refs/ con el arte del juego y musica.mp3. Sube a Higgsfield lo que necesites como referencia.

1. Investiga primero. Busca qué hace que un tráiler de un juego de este género enganche en los primeros segundos y cómo se le escriben las tomas a Muse Video 2. Guárdalo en investigacion.md, corto y con enlaces.
2. Haz el plan antes de gastar. En plan.md escribe la idea en una frase y las tomas segundo por segundo. Luego dibuja una página de historieta con los momentos clave: esa página será la guía de movimiento para el video.
3. Haz una prueba de 5 segundos con Muse Video 2, mira los cuadros y corrige lo que haga falta antes de las tomas largas.
4. Genera las tomas. Todo el video sale de Muse Video 2, en 16:9 y con sonido.
5. Revisa cada toma cuadro por cuadro. Elige la que salió peor, explica qué falló y rehazla.
6. Monta trailer.mp4 con lo mejor: 30 segundos, 1080p, con la música y los golpes bien mezclados, y el logo al final.

Los personajes tienen que verse igual que en el arte. Nada de marcas, personajes ni música de otros, y nada de letras dentro de las tomas.

Tienes 60 minutos y hasta 400 créditos de Higgsfield. No me preguntes nada, decide tú. Al terminar deja en bitacora.md cada toma con su prompt, sus créditos, qué falló y cómo lo arreglaste.
```

## Tres cosas que conviene copiar

- **Pide el plan antes de generar.** Los dos encargos empiezan con un plan escrito, y ahí es donde sale barato cambiar de idea.
- **Prueba 5 segundos antes de las tomas largas.** Es más barato descubrir ahí que el material o la cámara no funcionan.
- **Obliga al modelo a elegir su peor toma.** Así tiene que mirar todas las tomas y explicar qué falló, en lugar de decirte solo que ya terminó.

**Estado:** corridos el 22 y 23 de diciembre de 2026 en una Mac, con esfuerzo alto. Las versiones adaptadas de la 5 y la 6 no las he corrido con otros archivos. El código de Pregón no está en esta carpeta.
