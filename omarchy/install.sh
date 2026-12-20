#!/usr/bin/env bash
#
# Omarchy-only setup that isn't a package or a config file. Does nothing on
# other systems.

set -e

if ! command -v omarchy-default-editor >/dev/null 2>&1; then
  exit 0
fi

# Make Omarchy's editor launcher open Emacs too. This deliberately doesn't use
# `omarchy install editor emacs`: that installs the AUR omarchy-emacs package,
# whose init.el would clash with Doom in ~/.config/emacs.
if command -v emacs >/dev/null 2>&1 && [ "$(omarchy-default-editor)" != "emacs" ]; then
  echo "› omarchy default editor emacs"
  omarchy-default-editor emacs
fi

# Bash is the shell on Omarchy until zsh is set up, so source the PATH and
# editor settings that zsh/path.zsh and system/env.zsh would otherwise provide.
bashrc="$HOME/.bashrc"
source_line='source "$HOME/.dotfiles/omarchy/bashrc.sh"'
if [ -f "$bashrc" ] && ! grep -qF "$source_line" "$bashrc"; then
  printf '\n# Dotfiles: PATH and editor (see ~/.dotfiles/omarchy/bashrc.sh)\n%s\n' "$source_line" >>"$bashrc"
fi

# Shell plugins, pinned to reviewed commits (see omarchy/plugins)
"$(dirname "$0")/plugins.sh"

# Start Tailscale's daemon (installed from arch/packages). Signing in stays
# manual: `sudo tailscale up --operator=$USER` the first time.
if command -v tailscale >/dev/null 2>&1 && ! systemctl is-enabled --quiet tailscaled; then
  echo "› enabling tailscaled"
  sudo systemctl enable --now tailscaled
fi
