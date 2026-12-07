#!/usr/bin/env bash
set -euo pipefail

SRC="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
CONFIG="${XDG_CONFIG_HOME:-$HOME/.config}/nvim"

mkdir -p "$CONFIG"
cd "$SRC"
stow --restow --verbose --target="$CONFIG" .
