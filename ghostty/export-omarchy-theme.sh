#!/usr/bin/env bash
#
# Copy the current Omarchy theme's Ghostty colours into the dotfiles so macOS
# can use the same theme (set it as `theme` in ghostty/config.macos).

set -e

DOTFILES_ROOT="$(cd "$(dirname "$0")/.." && pwd -P)"
state="$HOME/.local/state/omarchy/current"
name=$(cat "$state/theme.name")

cp "$state/theme/ghostty.conf" "$DOTFILES_ROOT/config.symlink/ghostty/themes/$name"
echo "Exported Omarchy theme '$name' to config.symlink/ghostty/themes/$name"
