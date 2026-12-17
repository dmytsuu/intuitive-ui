#!/bin/sh
set -eu
cd "$(dirname "$0")"
src=skills/intuitive-ui
install_skill() {
  dest="$1/intuitive-ui"
  if [ -e "$dest" ] || [ -L "$dest" ]; then
    if diff -qr "$src" "$dest" >/dev/null; then
      echo "Already installed: $dest"
      return
    fi
    echo "Local copy differs. Preserved $dest. Compare it with $src before replacing it." >&2
    failed=1
    return
  fi
  mkdir -p "$1"
  mkdir "$dest"
  cp -R "$src/." "$dest/"
  echo "Installed: $dest"
}
failed=0
target=${1:-both}
case "$target" in
  both|claude|codex) ;;
  *) echo 'Usage: sh install.sh [both|claude|codex]' >&2; exit 2 ;;
esac
if [ "$target" != codex ]; then
  install_skill "${CLAUDE_CONFIG_DIR:-$HOME/.claude}/skills"
fi
if [ "$target" != claude ]; then
  root="$HOME/.agents/skills"
  legacy="${CODEX_HOME:-$HOME/.codex}/skills"
  if [ -e "$legacy/intuitive-ui" ] || [ -L "$legacy/intuitive-ui" ]; then
    root="$legacy"
  fi
  install_skill "$root"
fi
exit "$failed"
