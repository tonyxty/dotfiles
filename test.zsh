#!/bin/zsh
SANDBOX=$(mktemp -d /tmp/dotfiles-home-test.XXXXXX)
mkdir -p "$SANDBOX/home/.config" "$SANDBOX/home/.local/share" "$SANDBOX/home/.local/state" "$SANDBOX/home/.cache"

stow --dotfiles -t "$SANDBOX/home" git kitty starship zsh

env -i \
  HOME="$SANDBOX/home" \
  PATH="/opt/homebrew/bin:/usr/local/bin:/usr/bin:/bin:/usr/sbin:/sbin" \
  TERM="$TERM" \
  TERMINFO="$TERMINFO" \
  zsh -l
