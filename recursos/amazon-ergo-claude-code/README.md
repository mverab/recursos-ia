# Amazon Ergo en Claude Code: el lanzador y los 4 prompts

Abre Claude Code con Amazon Ergo, o con casi cualquier otro modelo, sin tocar tu Claude Code de siempre. Incluye los cuatro prompts que corrí en el video contra Claude Opus 5.5.

**Nivel:** básico. **Necesitas:** [Claude Code](https://claude.com/claude-code) instalado y una cuenta de [OpenRouter](https://openrouter.ai) con saldo. Cada tarea consume saldo: pon un límite de gasto a tu llave al crearla.

## Las tres variables

| Variable | Qué cambia | Valor |
| --- | --- | --- |
| `ANTHROPIC_BASE_URL` | El conector: a quién le habla Claude Code | `https://openrouter.ai/api` |
| `ANTHROPIC_AUTH_TOKEN` | La llave | La tuya de OpenRouter |
| `ANTHROPIC_MODEL` | El modelo | `amazon/ergo-1.0` |

El lanzador [claude-modelo.sh](claude-modelo.sh) las pone por ti.

## Úsalo (Mac y Linux)

1. Crea tu llave en [openrouter.ai/settings/keys](https://openrouter.ai/settings/keys), **con límite de gasto**, y guárdala en `~/.config/openrouter.key`.
2. Descarga [claude-modelo.sh](claude-modelo.sh) y dale permiso:

   ```bash
   chmod +x claude-modelo.sh
   ```

3. Ábrelo desde la carpeta de tu proyecto:

   ```bash
   ./claude-modelo.sh
   ```

Para otro modelo, escribe su nombre de OpenRouter: `./claude-modelo.sh deepseek/deepseek-v4.1-flash`. Para volver a tu Claude normal, escribe `claude`.

## Tres cosas que conviene saber

- **El precio de `/cost` no es el real.** Claude Code no conoce el modelo y calcula con precios de Anthropic: en mis pruebas marcó entre 7 y 9 veces más. El bueno está en la actividad de OpenRouter.
- **Ergo no ve imágenes.** Si intenta leer una captura, la sesión se traba con un error 400. Escribe `/clear` y explícale el problema con texto.
- **No corre en tu computadora.** Los pesos son abiertos, pero la versión más chica pesa 626 GB. Aquí lo usas en la nube.

## Los 4 prompts y sus resultados

| # | Caso | Ergo | Claude Opus 5.5 |
| --- | --- | --- | --- |
| 1 | [Landing cinematográfica](prompts/1-landing-cinematografica.md) | 6.1 min · $0.32 · una corrección | 11.6 min · $2.07 |
| 2 | [Videojuego 3D](prompts/2-videojuego-carreras-3d.md) | 4.7 min · $0.22 | 4.0 min · $1.00 |
| 3 | [Bug real](prompts/3-bug-real-numeros-decimales.md) | 5.4 min · $0.37 · 5 de 5 | 1.7 min · $0.64 · 5 de 5 |
| 4 | [Datos de mi canal](prompts/4-analisis-titulos-youtube.md) | 0.8 min · $0.09 | 1.4 min · $0.68 |
| | **Total** | **17.0 min · $1.00** | **18.7 min · $4.39** |

Un intento y una corrección como máximo. Ergo corrió el 5 y 6 de diciembre de 2026 y pagué lo que cobró OpenRouter; Opus corrió el 21 de noviembre con suscripción, y su costo es el equivalente a precio de API. El caso 3 usa un repositorio propio y el 4 un CSV de mi canal: cambia las rutas por las tuyas.

**Estado:** el lanzador está probado en Mac con `amazon/ergo-1.0` (7 de diciembre de 2026). No lo he probado con otros modelos ni en Linux.

## ¿Quieres la guía completa?

En la [Cofradía Agéntica](https://www.skool.com/cofradia) está la versión larga: el prompt para que tu agente haga casi toda la configuración, los pasos para Windows, cómo fijar el proveedor, qué modelo usar para cada tarea y cómo salir de los errores más comunes.
