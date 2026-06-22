#!/usr/bin/env bash
set -euo pipefail

SRC="$(cd "$(dirname "$0")" && pwd)/CLAUDE.md"
DEST="$HOME/.claude/CLAUDE.md"

mkdir -p "$HOME/.claude"

if [ -e "$DEST" ] && [ ! -L "$DEST" ]; then
  echo "기존 $DEST 발견 → ${DEST}.bak 로 백업"
  mv "$DEST" "${DEST}.bak"
fi

ln -sfn "$SRC" "$DEST"
echo "✅ 링크 완료: $DEST → $SRC"
echo "   이제 레포의 CLAUDE.md를 수정하면 글로벌 설정이 바로 반영됩니다."
