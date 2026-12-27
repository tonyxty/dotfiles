# Aliases and shared ergonomics
# GRML-style ergonomics

# Enable nice shell behaviors
setopt INTERACTIVE_COMMENTS  # allow # comments in interactive prompts
setopt NO_BEEP

# Navigation
alias ..='cd ..'
alias ...='cd ../..'

# ls with color
alias ls='ls --color=auto'

# Basic commands
alias ll='ls -lah'
alias la='ls -A'
alias l='ls -CF'

# System info
alias h='history'
alias d='dirs -v | head -n 10'
alias df='df -h'
alias du='du -h'

# Git
alias gs='git status'
alias ga='git add'
alias gc='git commit'
alias gp='git push'
alias gl='git log --oneline --graph --decorate'
alias gd='git diff'
alias gco='git checkout'
alias gb='git branch'

# Network
alias myip='curl -4 icanhazip.com'
alias myip6='curl -6 icanhazip.com'

# Misc
alias weather='curl wttr.in'
