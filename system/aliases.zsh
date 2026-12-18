# eza (the maintained fork of exa) overides for ls
if (( $+commands[eza] ))
then
  alias l="eza"
  alias ls="eza"
  alias ll="eza -la"
  alias la="eza -a"
  alias tree="eza --tree"
fi

# `bat` override for `cat`
if $(type bat &>/dev/null)
then
  # BAT_THEME is set in light and dark mode functions
  alias cat="bat"
fi
