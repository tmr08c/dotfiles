# Emacs (Doom) as the editor. `emacsclient -t` opens a terminal frame on the
# running Emacs daemon; an empty ALTERNATE_EDITOR starts the daemon first if it
# isn't running.
if (( $+commands[emacsclient] ))
then
  export ALTERNATE_EDITOR=''
  export EDITOR='emacsclient -t'
elif (( $+commands[nvim] ))
then
  export EDITOR='nvim'
else
  export EDITOR='vim'
fi
export VISUAL="$EDITOR"
export GIT_EDITOR="$EDITOR"
