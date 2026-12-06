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
[[ "$OSTYPE" == linux* ]] && zinit snippet OMZP::archlinux
# zinit snippet OMZP::aws
# zinit snippet OMZP::kubectl
# zinit snippet OMZP::kubectx
zinit snippet OMZP::command-not-found

# compinit: full security check at most once a day, cached otherwise
autoload -Uz compinit
_zcomp_dump="$HOME/.zcompdump"
_zcomp_fresh=($_zcomp_dump(N.mh-24))
if (( $#_zcomp_fresh )); then compinit -C -d "$_zcomp_dump"; else compinit -d "$_zcomp_dump"; fi
unset _zcomp_fresh _zcomp_dump

zinit cdreplay -q

eval "$(oh-my-posh init zsh --config $HOME/.config/ohmyposh/zen.toml)"

set -o vi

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
# Inbox lives in the Obsidian vault; `cap` adds a checkbox above "## Flow".
NOTES_INBOX="$HOME/personal/notes/00-Inbox/00-Inbox.md"
cap() {
    [[ $# -eq 0 ]] && { echo "usage: cap <thought>"; return 1; }
    [[ -f "$NOTES_INBOX" ]] || { echo "inbox not found: $NOTES_INBOX"; return 1; }
    local item="- [ ] $* ($(date '+%Y-%m-%d %H:%M'))" tmp
    tmp=$(mktemp) || return 1
    awk -v item="$item" '
        /^## Flow/ && !done { print item; if (blank) print ""; blank = 0; done = 1; print; next }
        { if (blank) print ""; blank = 0 }
        /^$/ { blank = 1; next }
        { print }
        END { if (blank) print ""; if (!done) print item }
    ' "$NOTES_INBOX" >"$tmp" && cat "$tmp" >"$NOTES_INBOX" && rm -f "$tmp" && echo "→ inbox"
}
alias inbox='nvim "$NOTES_INBOX"'
alias brain='cd ~/personal/notes && nvim .'

# ── taskwarrior (only where installed) ────────────────
if command -v task &>/dev/null; then
    alias t='task'
    alias tl='task list'
    alias tn='task next'
    alias tad='task add'
    alias td='task done'
    command -v taskwarrior-tui &>/dev/null && alias tui='taskwarrior-tui'
fi

# Generated for envman. Do not edit.
[ -s "$HOME/.config/envman/load.sh" ] && source "$HOME/.config/envman/load.sh"
export PATH="$HOME/.local/bin:$PATH"

# ── node / nvm ────────────────────────────────────────
# Put the default node on PATH directly (fast, and visible to nvim/LSPs);
# load the full nvm (~0.5s) only when `nvm` itself is called.
export NVM_DIR="$HOME/.nvm"
if [[ -f "$NVM_DIR/alias/default" ]]; then
    _nvm_default_bin="$NVM_DIR/versions/node/$(<"$NVM_DIR/alias/default")/bin"
    [[ -d "$_nvm_default_bin" ]] && export PATH="$_nvm_default_bin:$PATH"
    unset _nvm_default_bin
fi
nvm() {
    unfunction nvm
    local nvm_sh
    for nvm_sh in /opt/homebrew/opt/nvm/nvm.sh /usr/share/nvm/init-nvm.sh "$NVM_DIR/nvm.sh"; do
        [[ -s "$nvm_sh" ]] && { source "$nvm_sh"; break; }
    done
    nvm "$@"
}

[[ -d /opt/homebrew/opt/openjdk/bin ]] && export PATH=/opt/homebrew/opt/openjdk/bin:$PATH
