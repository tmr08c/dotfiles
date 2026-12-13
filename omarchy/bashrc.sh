# Sourced from ~/.bashrc by omarchy/install.sh. Stands in for zsh/path.zsh and
# system/env.zsh while bash is the shell on Omarchy; delete this once zsh is.

# Dotfiles scripts first, so `dot` isn't Graphviz's /usr/bin/dot
export PATH="$HOME/.dotfiles/bin:$PATH"

# Emacs (Doom) as the editor, as in system/env.zsh. `emacsclient -t` opens a
# terminal frame on the daemon; an empty ALTERNATE_EDITOR starts it if needed.
if command -v emacsclient >/dev/null 2>&1; then
  export ALTERNATE_EDITOR=''
  export EDITOR='emacsclient -t'
  export VISUAL="$EDITOR"
  export GIT_EDITOR="$EDITOR"
fi
