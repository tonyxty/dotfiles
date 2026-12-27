bindkey '^[[A' up-line-or-beginning-search    # Up
bindkey '^[[B' down-line-or-beginning-search  # Down
bindkey '^[.' insert-last-word                # Copy the last argument from previous command, cycle through history
bindkey '^X^H' commit-to-history              # Add current command to history without running it
