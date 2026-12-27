#!/bin/sh
set -eu

ROOT=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
SOURCE="$ROOT/korney"
CHECK=0

if [ "${1:-}" = "--check" ]; then
  CHECK=1
fi

for TARGET in "$ROOT/.claude/skills/korney" "$ROOT/.opencode/skills/korney"; do
  if [ "$CHECK" -eq 1 ]; then
    if ! diff -qr "$SOURCE" "$TARGET" >/dev/null; then
      printf 'Out of sync: %s\n' "$TARGET" >&2
      exit 1
    fi
  else
    rm -rf "$TARGET"
    mkdir -p "$(dirname -- "$TARGET")"
    cp -R "$SOURCE" "$TARGET"
  fi
done

if [ "$CHECK" -eq 1 ]; then
  printf 'Skill mirrors match source.\n'
else
  printf 'Updated Claude Code and OpenCode skill copies.\n'
fi
