# REA para editar video: clona el estilo de cualquier video con Claude Code

Los 13 prompts del video, en orden, para que tu agente desarme un video de referencia, saque sus reglas de estilo, corte tu grabación, haga los motion graphics y revise el resultado antes de enseñártelo. Es el método de [REA](../rea-ingenieria-inversa/README.md) (observa, explica con evidencia, reconstruye, compara) aplicado a un video.

**Nivel:** intermedio. **Video:** https://youtu.be/1eThBlkDB3I

**Necesitas:** [Claude Code](https://claude.com/claude-code) u otro agente que corra comandos, Node 22 o superior, ffmpeg, [HyperFrames](https://github.com/heygen-com/hyperframes) (open source; el prompt 1 lo instala) y whisper-cli con un modelo en español para transcribir. Efectos de sonido tuyos: la guía no trae ninguno.

**Qué es y qué no es:** esto es el método, prompt por prompt. No trae scripts ni reglas ya hechas; tu agente los escribe con tus videos. Lo probé en Mac.

## Antes de empezar

Crea una carpeta vacía y abre tu agente ahí. Vas a usar tres subcarpetas: `referencias/` (el video cuyo estilo te gusta), `grabacion/` (tu grabación cruda) y `sfx/` (tus efectos de sonido).

Regla que se repite en todo el flujo: **primero la lista, luego la acción.** El agente propone cortes y motion graphics, tú apruebas, y solo entonces los hace.

## Pieza 1: desarmar la referencia

**Prompt 1**

```text
Instala HyperFrames y sus skills en este proyecto y haz un render de prueba de 3 segundos.
Luego copia a referencias/ el video que te paso. Si te doy un enlace en vez de un archivo, descárgalo.
```

Si esos tres segundos se abren, está bien instalado.

**Prompt 2**

```text
Desarma el video de referencias/ con hyperframes measure. Quiero:
1. Los cortes, y los movimientos de cámara que parecen cortes y no lo son.
2. Los eventos: cuándo aparece, cambia o desaparece algo en pantalla, y cuánto dura cada pausa.
3. Los golpes de sonido con su segundo.
4. El aspecto: luz, contraste, saturación y calidez.
5. Una hoja con los cuadros de cada evento.
Guárdalo en analisis/ y ábreme la hoja.
```

## Pieza 2: las reglas del estilo

**Prompt 3**

```text
Con lo que hay en analisis/, escribe ESTILO.md: las reglas de edición que se repiten.
Colores, tipografías, cómo entran los textos, cada cuánto hay un corte,
cuándo suena un efecto y qué nunca aparece.
Cada regla tiene que citar la evidencia: en qué segundo se ve.
```

Lee el archivo y corrígelo. Si una regla no dice en qué segundo se ve, bórrala. Lo que borres aquí no vuelve a salir en ningún video.

## Pieza 3: cortar tu grabación

**Prompt 4**

```text
Transcribe grabacion/crudo.mp4 con tiempos por palabra.
Luego hazme una lista de cortes: silencios de más de un segundo,
frases repetidas (quédate con la última toma) y muletillas.
No cortes todavía. Enséñame la lista.
```

**Prompt 5**

```text
Aplica los cortes y las notas que dije en la grabación.
Exporta un borrador y dime cuánto duraba y cuánto dura ahora.
```

Truco: mientras grabas, háblale al editor («aquí pon la pantalla», «esto quítalo»). Lo encuentra en la transcripción.

## Pieza 4: motion graphics y sonido

**Prompt 6**

```text
Lee la transcripción del borrador y propón dónde va un motion graphic:
solo donde nombro algo que no se ve en pantalla. Para cada uno dime el segundo,
qué se ve y cuánto dura. Sigue ESTILO.md. No los hagas todavía.
```

**Prompt 7** (empieza diciendo cuáles apruebas)

```text
Haz los motion graphics aprobados con HyperFrames siguiendo ESTILO.md,
sin sonido, y enséñame la vista previa de cada uno.
```

**Prompt 8**

```text
Haz la lista de efectos de sonido para cada motion graphic: un golpe por movimiento,
sin repetir el mismo archivo dos veces seguidas. Móntalo todo sobre el borrador.
```

## Pieza 5: la revisión

**Prompt 9**

```text
Revisa el video montado antes de enseñármelo:
1. Voz e imagen sincronizadas en cada corte.
2. Ningún texto fuera del cuadro ni cortado.
3. Volumen parejo y ningún efecto tapando la voz.
Luego compara los motion graphics con el video de origen usando hyperframes diff
y hyperframes measure look: parecido, peores momentos, luz, contraste y color.
Hazme el video lado a lado y dime qué reglas de ESTILO.md no se cumplen.
```

**Prompt 10**

```text
Corrige lo que falló y vuelve a pasar la revisión.
```

## Pieza 6: convertirlo en sistema

**Prompt 11**

```text
Empaqueta todo este proceso como una skill llamada mi-editor, con cinco etapas:
referencia, reglas, corte, motion graphics y revisión.
Cada etapa tiene una condición para pasar a la siguiente.
Si la revisión falla, no me entregues el video: corrige y vuelve a revisar.
Instálala para todos mis proyectos.
```

## La prueba: clonar un estilo con un solo prompt

**Prompt 12**

```text
/mi-editor clona referencias/mapa.mp4
Saca sus reglas y hazme una plantilla con ese estilo.
Deja como variables los textos, los colores y las imágenes.
```

**Prompt 13** (cambia el contenido de la plantilla)

```text
Cambia el amarillo por carmesí y pon estos tres textos: «Mi estilo, mi contenido.», «2026» y «CLONADO». Exporta.
```

En mi prueba el prompt 12 tardó unos 18 minutos y tres intentos. Copió el aspecto (luz 209 contra 207, contraste 27 contra 27) y las reglas; no copió el sonido, un dibujo ni el ritmo completo: el original tiene doce fichas y la plantilla, cuatro.

## Errores que ya cometí, para que no los repitas

| Error | Qué pasó | Regla que salió |
| --- | --- | --- |
| Cortes sobre la voz | La transcripción marcaba cada palabra unas tres décimas antes de tiempo: palabras cortadas a la mitad, 20 errores en 5 minutos | Antes de exportar, medir el volumen real en cada corte; si alguno cae sobre una palabra, no se exporta |
| Audio desfasado | Con 205 cortes, cada uno corría el audio unos milisegundos; al final la voz iba 2 segundos fuera de la imagen | Cortar imagen y sonido en el mismo cuadro exacto, y volver a transcribir el video ya cortado para compararlo con el original |
| Contar cortes que no existen | Una medición simple contó decenas de cortes en un video que no tiene ninguno: eran movimientos rápidos de cámara | Medir con una herramienta que distinga un corte de un movimiento |
| Sonido de máquina | Todos los motion graphics sonaban con el mismo silbido y la misma campanita | Al menos seis sonidos distintos por video y nunca el mismo dos veces seguidas |
| Motion graphics oscuros | En la primera revisión salieron con luz de 8 y 16 contra 32 de la referencia | Comparar el aspecto con números contra la referencia, no a ojo |

## Lo que tienes que revisar tú

- **De oído:** la mezcla de los efectos y que los labios coincidan con la voz. La revisión no escucha.
- **Los nombres propios:** salen de la transcripción automática y a veces vienen mal escritos.
- **Cada motion graphic, leído en orden.** Una revisión automática puede aprobar un texto que no tiene sentido.

## Estado de verificación

Los prompts 1 a 10 y el 13 los corrí con material del canal; el 11 y el 12, en una carpeta limpia dentro de Claude Code. Todo en Mac; en Windows y Linux, sin probar. Tus resultados dependen del video de referencia y de tu grabación.

## Si quieres el sistema ya armado

Esta guía es el método. El sistema completo que uso en el canal (la skill con sus scripts, las condiciones de cada etapa y las revisiones), listo para instalar, está en la **[Cofradía Agéntica](https://www.skool.com/cofradia)**, y cada sábado lo ajustamos en vivo al proyecto de cada quien.
