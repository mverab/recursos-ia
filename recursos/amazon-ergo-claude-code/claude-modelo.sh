#!/usr/bin/env bash
# Claude Code con otro modelo, por OpenRouter. Tu Claude Code de siempre no se toca.
#   ./claude-modelo.sh                                abre Claude Code con Amazon Ergo
#   ./claude-modelo.sh deepseek/deepseek-v4.1-flash   abre Claude Code con otro modelo
set -euo pipefail

MODELO="${1:-amazon/ergo-1.0}"; [ $# -gt 0 ] && shift
ARCHIVO="$HOME/.config/openrouter.key"
LLAVE="${OPENROUTER_API_KEY:-$(cat "$ARCHIVO" 2>/dev/null || true)}"
[ -n "$LLAVE" ] || { echo "Falta tu llave de OpenRouter: guárdala en $ARCHIVO (la creas en openrouter.ai/settings/keys)"; exit 1; }
command -v claude >/dev/null || { echo "Falta Claude Code: instálalo desde claude.com/claude-code"; exit 1; }

# Las tres variables: el conector, la llave y el modelo
export ANTHROPIC_BASE_URL="https://openrouter.ai/api"
export ANTHROPIC_AUTH_TOKEN="$LLAVE"
export ANTHROPIC_MODEL="$MODELO"

# Sin esto, los subagentes y las tareas de fondo piden modelos de Claude y OpenRouter te los cobra aparte
export ANTHROPIC_API_KEY=""
export ANTHROPIC_DEFAULT_OPUS_MODEL="$MODELO" ANTHROPIC_DEFAULT_SONNET_MODEL="$MODELO" ANTHROPIC_DEFAULT_HAIKU_MODEL="$MODELO" CLAUDE_CODE_SUBAGENT_MODEL="$MODELO"

# Carpeta de configuración aparte: no se mezcla con tu sesión de Claude
export CLAUDE_CONFIG_DIR="$HOME/.claude-openrouter"
mkdir -p "$CLAUDE_CONFIG_DIR"
[ -f "$CLAUDE_CONFIG_DIR/.claude.json" ] || echo '{"hasCompletedOnboarding": true}' > "$CLAUDE_CONFIG_DIR/.claude.json"

exec claude "$@"
