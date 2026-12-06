ZINIT_HOME="${XDG_DATA_HOME:-$HOME/.local/share}/zinit/zinit.git"

if [[ ! -d $ZINIT_HOME ]]; then
    mkdir -p "$(dirname "$ZINIT_HOME")"
    git clone https://github.com/zdharma-continuum/zinit.git "$ZINIT_HOME"
fi
source "$ZINIT_HOME/zinit.zsh"

zinit light zsh-users/zsh-autosuggestions
zinit light zsh-users/zsh-syntax-highlighting
zinit light zsh-users/zsh-completions
zinit light Aloxaf/fzf-tab

zinit snippet OMZP::git
zinit snippet OMZP::sudo
zinit snippet OMZP::archlinux
# zinit snippet OMZP::aws
# zinit snippet OMZP::kubectl
# zinit snippet OMZP::kubectx
zinit snippet OMZP::command-not-found

autoload -Uz compinit && compinit

zinit cdreplay -q

eval "$(oh-my-posh init zsh --config $HOME/.config/ohmyposh/zen.toml)"

set -o vi

# . "$HOME/.local/share/../bin/env"
# . "$HOME/.cargo/env"
export PATH=$PATH:$HOME/.local/scripts

HISTSIZE=32768
HISTFILE="$HOME/.zsh_history"
SAVEHIST=$HISTSIZE
setopt appendhistory
setopt sharehistory
setopt hist_ignore_space
setopt hist_ignore_all_dups
setopt hist_save_no_dups
setopt hist_ignore_dups
setopt hist_find_no_dups

zstyle ':completion:*' matcher-list 'm:{a-zA-Z}={A-Za-z}' 'r:|=*' 'l:|=*' 'm:{a-zA-Z}={A-Za-z}'
zstyle ':completion:*' list-colors ${(s.:.)LS_COLORS}
zstyle ':completion:*' menu no
zstyle ':fzf-tab:complete:cd:*' fzf-preview 'ls --color'

# Arrow key history search (match typed prefix against history)
bindkey '^[[A' history-search-backward
bindkey '^[[B' history-search-forward

eval "$(fzf --zsh)"
# Ctrl-f: tmux-sessionizer from both vi insert and normal mode.
# push-input stashes any half-typed command and restores it afterwards.
_tmux_sessionizer_widget() {
    zle push-input
    BUFFER="tmux-sessionizer"
    zle accept-line
}
zle -N _tmux_sessionizer_widget
bindkey -M viins '^f' _tmux_sessionizer_widget
bindkey -M vicmd '^f' _tmux_sessionizer_widget

# source $HOME/.config/taskwarrior/taskrc_aliases.sh
# alias wtf='wtfutil'

source ~/.local/share/zsh/rc

# Env Variables (OS-specific)
if [[ "$OSTYPE" == linux* ]]; then
    export CHROME_EXECUTABLE=/bin/google-chrome-stable
    export ANDROID_HOME=$HOME/Android/Sdk
else
    export ANDROID_HOME=$HOME/Library/Android/sdk
fi
if [[ -d "$ANDROID_HOME" ]]; then
    export PATH=$PATH:$ANDROID_HOME/platform-tools
    export PATH=$PATH:$ANDROID_HOME/tools
    export PATH=$PATH:$ANDROID_HOME/tools/bin
    export PATH=$PATH:$ANDROID_HOME/emulator
    export PATH=$PATH:$ANDROID_HOME/cmdline-tools/latest/bin
fi

# ── capture ──────────────────────────────────────────
cap() { echo "- $(date '+%Y-%m-%d %H:%M') $*" >>~/personal/notes/inbox.md && echo "→ inbox"; }

# ── taskwarrior shortcuts ─────────────────────────────
alias t='task'
alias tl='task list'
alias tn='task next'
alias ta='task add'
alias td='task done'
alias tui='taskwarrior-tui'

# ── nb shortcuts ──────────────────────────────────────
alias nb='nb'
alias nba='nb add'
alias nbs='nb search'
alias nbw='nb browse --print' # web view in terminal

# ── brain shortcuts ───────────────────────────────────
alias inbox='nvim ~/personal/notes/inbox.md'
alias brain='cd ~/personal/notes && nvim .'

# Generated for envman. Do not edit.
[ -s "$HOME/.config/envman/load.sh" ] && source "$HOME/.config/envman/load.sh"
export PATH="$HOME/.local/bin:$PATH"

export NVM_DIR="$HOME/.nvm"
[ -s "/opt/homebrew/opt/nvm/nvm.sh" ] && \. "/opt/homebrew/opt/nvm/nvm.sh"                                       # This loads nvm
[ -s "/opt/homebrew/opt/nvm/etc/bash_completion.d/nvm" ] && \. "/opt/homebrew/opt/nvm/etc/bash_completion.d/nvm" # This loads nvm bash_completion

alias ls='lsd -al --group-dirs first --icon=always --color=always'
export PATH=/opt/homebrew/opt/openjdk/bin:$PATH
