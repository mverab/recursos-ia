# Cook en una página: el mismo encargo con y sin la skill

Recurso del video «COOK, el SKILL gratis para igualar referencias de diseño en Claude Code».

La prueba: una landing para Lumbre de Altura, una tostadora ficticia de Oaxaca, hecha dos veces con Claude Code y Opus 5.5. Una con un solo prompt y otra con [Cook](https://github.com/Leonxlnx/cook), la skill gratis (MIT) de Leon Lin. Las dos reciben las mismas tres capturas de referencia.

## Instalar Cook

```text
npx skills add Leonxlnx/cook
```

Se invoca con `/cook` en Claude Code. El script de comparación lado a lado pide Node 18 o superior y ffmpeg. El resto de la skill es Markdown.

## Las referencias

Usé tres capturas de [cafebinocle.com](https://www.cafebinocle.com/en): el hero en escritorio (1440 × 900), el hero en celular (390 × 844) y la sección siguiente en escritorio. No las incluyo porque son de su sitio. Captura las tuyas con esos mismos tamaños y guárdalas en `refs/` como `R01.png`, `R02.png` y `R03.png`.

## Los dos prompts

- [`prompt-sin-cook.txt`](prompt-sin-cook.txt): el encargo en un solo turno.
- [`prompt-con-cook.txt`](prompt-con-cook.txt): el mismo encargo con `/cook`, tope de 75 minutos y meta de 8/10 en composición, tipografía y color.

Cambia la marca, el contenido y las rutas de las referencias por los tuyos. Si tu máquina tiene pantalla, quita la línea de «Hardware».

## Lo que salió en mi corrida

| | Sin Cook | Con Cook |
| --- | --- | --- |
| Tiempo | 3 min 52 s | 36 min 21 s |
| Rondas | 1 | 25, cada una con un crítico sin contexto |
| Equivalente por API | ~1.4 USD | ~16.7 USD |
| Notas de Cook en la última ronda (composición · tipografía · color) | | Hero escritorio 8 · 7 · 7, hero celular 7 · 7 · 7, sección del lote 7 · 6 · 6 |

Lo corrí con la suscripción de Claude, así que no pagué extra. Cook se detuvo solo antes del tope: las notas llevaban doce rondas entre 6 y 7 y los críticos ya se contradecían. La meta de 8 en todo no se cumplió, y lo dejó escrito.

Comparativos (arriba sin Cook, abajo con Cook):

- [`comparativo-hero-escritorio.png`](comparativo-hero-escritorio.png)
- [`comparativo-hero-celular.png`](comparativo-hero-celular.png)
- [`comparativo-seccion-lote.png`](comparativo-seccion-lote.png)

## Antes de darle más tiempo

1. Abre cada referencia y anota el tamaño de la vista. Captura tus resultados con ese mismo tamaño.
2. Separa las notas por dimensión. Si solo pides «que se parezca», no vas a saber qué falló.
3. Pon un tope de tiempo antes de arrancar. Cook está pensada para corridas de 10 a 40 horas; su README marca 8 horas como piso para demos y un tope duro para trabajos pequeños.
4. Revisa las capturas de cada ronda en `cook/stills/` y el registro en `cook/ROUNDS.md`.
5. Si no puedes señalar en la imagen el ajuste que te importa, cambia la referencia antes de gastar más rondas.

## Qué no te dice esta prueba

Es una sola corrida de una página chica con un tope corto. No mide cómo se comporta Cook en los trabajos largos para los que fue hecha, y las notas son las del propio crítico de Cook, no una evaluación externa.
