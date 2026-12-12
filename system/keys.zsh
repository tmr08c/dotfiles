# Pipe my public key to my clipboard.
if (( $+commands[pbcopy] ))
then
  alias pubkey="more ~/.ssh/id_rsa.pub | pbcopy | echo '=> Public key copied to pasteboard.'"
elif (( $+commands[wl-copy] ))
then
  alias pubkey="more ~/.ssh/id_rsa.pub | wl-copy && echo '=> Public key copied to clipboard.'"
fi
