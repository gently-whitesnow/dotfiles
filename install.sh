#!/usr/bin/env bash
set -euo pipefail

mkdir -p ~/.config

cd "$(dirname "$0")"

stow -v -t ~ wezterm nvim tmux

echo "Done. Restart terminal app."