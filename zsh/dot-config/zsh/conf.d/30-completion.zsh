# ~/.config/zsh/conf.d/30-completion.zsh

zmodload zsh/complist

local cache_dir="${XDG_CACHE_HOME:-$HOME/.cache}/zsh"
mkdir -p -- "$cache_dir"

fpath=("${XDG_DATA_HOME:-$HOME/.local/share}/zsh/site-functions" $fpath)

autoload -Uz compinit
compinit -d "$cache_dir/zcompdump-$ZSH_VERSION"

zstyle ':completion:*' menu select
zstyle ':completion:*' matcher-list 'm:{a-zA-Z}={A-Za-z}' 'r:|=*' 'l:|=*'
zstyle ':completion:*' list-colors "${(s.:.)LS_COLORS}"
zstyle ':completion:*' group-name ''
zstyle ':completion:*:descriptions' format '%F{yellow}-- %d --%f'
zstyle ':completion:*:warnings' format '%F{red}-- no matches --%f'
zstyle ':completion:*' use-cache on
zstyle ':completion:*' cache-path "$cache_dir/compcache"
