#!/usr/bin/env bash
#
# Ghostty: settings shared between macOS and Omarchy live in
# ghostty/shared.conf.

set -e

DOTFILES_ROOT="$(cd "$(dirname "$0")/.." && pwd -P)"

if [ "$(uname)" = "Darwin" ]; then
  config_dir="$HOME/Library/Application Support/com.mitchellh.ghostty"
  config="$config_dir/config"

  mkdir -p "$config_dir"
  if [ -L "$config" ] || [ ! -e "$config" ]; then
    ln -sfn "$DOTFILES_ROOT/ghostty/config.macos" "$config"
  else
    echo "$config exists and is not a symlink; leaving it alone"
  fi
else
  # Omarchy owns ~/.config/ghostty/config (its migrations edit it), so include
  # the shared settings from it rather than replacing it
  config="$HOME/.config/ghostty/config"

  # Install Ghostty and make it Omarchy's terminal. This also seeds Omarchy's
  # default config, so it has to run before the include is added below.
  if command -v omarchy-install-terminal >/dev/null 2>&1 &&
    ! grep -q ghostty "$HOME/.config/xdg-terminals.list" 2>/dev/null; then
    echo "› omarchy-install-terminal ghostty"
    omarchy-install-terminal ghostty
  fi

  include='config-file = ?"~/.dotfiles/ghostty/shared.conf"'

  if [ -f "$config" ] && ! grep -qF "$include" "$config"; then
    printf '\n# Shared settings from ~/.dotfiles\n%s\n' "$include" >>"$config"
  fi
fi
