autoload -Uz edit-command-line
zle -N edit-command-line
bindkey '^X^E' edit-command-line    # Edit current command in $EDITOR (nvim)
bindkey '^X?' which-command         # Looks up the command currently at the beginning of command line
bindkey '^X=' what-cursor-position  # Prints details about the character under cursor
