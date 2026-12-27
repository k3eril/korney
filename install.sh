#!/bin/sh
set -eu

ROOT=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
MODE=${1:-}
PROJECT=${2:-}

install_to() {
  TARGET=$1
  mkdir -p "$(dirname -- "$TARGET")"
  rm -rf "$TARGET"
  cp -R "$ROOT/korney" "$TARGET"
  printf 'Installed %s\n' "$TARGET"
}

case "$MODE" in
  project)
    if [ -z "$PROJECT" ]; then
      printf 'Usage: %s project /path/to/project\n' "$0" >&2
      exit 2
    fi
    install_to "$PROJECT/.claude/skills/korney"
    install_to "$PROJECT/.opencode/skills/korney"
    ;;
  user)
    install_to "$HOME/.claude/skills/korney"
    install_to "$HOME/.config/opencode/skills/korney"
    ;;
  *)
    printf 'Usage: %s project /path/to/project | user\n' "$0" >&2
    exit 2
    ;;
esac
