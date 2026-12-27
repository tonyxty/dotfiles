autoload -Uz help-keys

bindkey -e

autoload -Uz up-line-or-beginning-search down-line-or-beginning-search
zle -N up-line-or-beginning-search
zle -N down-line-or-beginning-search

bindkey '^[[H' beginning-of-line              # Home
bindkey '^[[F' end-of-line                    # End
bindkey '^[[3~' delete-char                   # Delete
bindkey '^[[1;5C' forward-word                # Ctrl+Right
bindkey '^[[1;5D' backward-word               # Ctrl+Left
bindkey '^[[3;5~' kill-word                   # Ctrl+Delete
slash-backward-kill-word() {
  local WORDCHARS="${WORDCHARS//\//}"
  zle backward-kill-word
}
zle -N slash-backward-kill-word
bindkey '^W' slash-backward-kill-word

bindkey ' ' magic-space                       # Expand !!, !$ inline when pressing Space

bindkey '^[m' copy-prev-shell-word            # Duplicate previous word on command line
