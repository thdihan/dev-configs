#!/usr/bin/env bash
# Symlink configs from this repo into place. Works with macOS's default bash 3.2.
#   ./install.sh            list available configs
#   ./install.sh nvim       install one (or several: ./install.sh nvim ghostty)
#   ./install.sh all        install everything
# An existing file/dir at the target (that isn't already our symlink) is moved to <target>.bak.<timestamp>.
set -euo pipefail

REPO="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

# Available configs. To add one: add its name here and a line in target().
CONFIGS="nvim"

# Where each config is linked to.
target() {
  case "$1" in
    nvim) echo "$HOME/.config/nvim" ;;
    *) return 1 ;;
  esac
}

link() {
  local name="$1" src="$REPO/$1" dst
  dst="$(target "$name")"
  if [[ ! -e "$src" ]]; then
    echo "✗ $name: $src does not exist" >&2
    return 1
  fi
  if [[ -L "$dst" && "$(readlink "$dst")" == "$src" ]]; then
    echo "✓ $name: already linked ($dst)"
    return 0
  fi
  mkdir -p "$(dirname "$dst")"
  if [[ -e "$dst" || -L "$dst" ]]; then
    local backup
    backup="$dst.bak.$(date +%Y%m%d-%H%M%S)"
    mv "$dst" "$backup"
    echo "  backed up existing $dst → $backup"
  fi
  ln -s "$src" "$dst"
  echo "✓ $name: $dst → $src"
}

if [[ $# -eq 0 ]]; then
  echo "Usage: $0 <config...|all>"
  echo "Available: $CONFIGS"
  exit 0
fi

if [[ "$1" == "all" ]]; then
  set -- $CONFIGS
fi

for name in "$@"; do
  if ! target "$name" >/dev/null; then
    echo "✗ unknown config: $name (available: $CONFIGS)" >&2
    exit 1
  fi
  link "$name"
done
