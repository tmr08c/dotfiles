# GRC colorizes nifty unix tools all over the place
if (( $+commands[grc] ))
then
  # Homebrew installs it under its prefix; Arch's grc package puts it in /etc
  for grc_zsh in ${HOMEBREW_PREFIX:-/usr/local}/etc/grc.zsh /etc/grc.zsh; do
    [[ -r $grc_zsh ]] && source $grc_zsh && break
  done
  unset grc_zsh
fi
