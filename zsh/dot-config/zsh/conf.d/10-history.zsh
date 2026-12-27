export HISTFILE="${XDG_STATE_HOME:-$HOME/.local/state}/zsh/history"
mkdir -p -- "${HISTFILE:h}"

HISTSIZE=100000
SAVEHIST=100000

setopt EXTENDED_HISTORY       # Save timestamp and duration
setopt APPEND_HISTORY         # Append instead of overwriting on exit
setopt SHARE_HISTORY          # Sync history across open sessions
setopt HIST_IGNORE_DUPS       # Skip consecutive duplicate commands
setopt HIST_IGNORE_ALL_DUPS   # Remove older duplicates from history
setopt HIST_IGNORE_SPACE      # Prefix a command with a space to omit it
setopt HIST_REDUCE_BLANKS     # Trim redundant whitespace
setopt HIST_VERIFY            # Let you edit history expansions before running
