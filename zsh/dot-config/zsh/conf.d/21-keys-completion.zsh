bindkey '^[i'  menu-complete            # Step straight into menu completion (builtin)
bindkey '^[[Z' reverse-menu-complete    # Shift+Tab cycles backward in completion menu
bindkey '^[/'  _history-complete-older  # Complete word from older history entries
bindkey '^[,'  _history-complete-newer  # Complete word from newer history entries

bindkey '^Xa'  _expand_alias            # Expand alias in-place to inspect/edit before running
bindkey '^Xm'  _most_recent_file        # Insert the most recently modified matching file path
bindkey '^Xc'  _correct_word            # Correct typo on the current word
bindkey '^XC'  _correct_filename        # Correct typo on a file path
bindkey '^Xe'  _expand_word             # Expand globs, variables, and history in-place
bindkey '^Xg'  list-expand              # Preview glob expansion without replacing buffer (builtin)
