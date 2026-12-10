#!/usr/bin/env bash
# install.sh — aponta ~/.agents/skills/app-educativo para este repositório.
# Idempotente: pode rodar quantas vezes quiser. Nunca sobrescreve diretório real.
set -euo pipefail

REPO="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
ROOT="${AGENTS_SKILLS_DIR:-$HOME/.agents/skills}"
DEST="$ROOT/app-educativo"

mkdir -p "$ROOT"

if [ -e "$DEST" ] && [ ! -L "$DEST" ]; then
  echo "ERRO: '$DEST' existe e não é symlink." >&2
  echo "Mova ou remova o diretório manualmente e rode de novo." >&2
  exit 1
fi

ln -sfn "$REPO" "$DEST"

if [ "$(readlink -f "$DEST")" != "$(readlink -f "$REPO")" ]; then
  echo "ERRO: symlink não aponta para '$REPO' (readlink: $(readlink "$DEST"))." >&2
  exit 1
fi

# Gate: o conteúdo público não pode conter dados pessoais ou de máquina.
PERSONAL='/home/|01_Projetos|02_Prompts|youtu\.be/|youtube\.com/watch'
if grep -rEn "$PERSONAL" "$REPO/SKILL.md" "$REPO/docs" 2>/dev/null; then
  echo "ERRO: dado pessoal ou de máquina no conteúdo público." >&2
  exit 1
fi

echo "OK: $DEST -> $REPO"
