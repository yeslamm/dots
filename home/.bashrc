# shellcheck shell=bash

[[ $- != *i* ]] && return

HISTSIZE=50000
HISTFILESIZE=50000
HISTCONTROL=ignoreboth:erasedups
shopt -s histappend checkwinsize
PROMPT_COMMAND='history -a'
PROMPT_DIRTRIM=3

PS1='\[\e]2;\W  \l\a\]\[\e[34m\]\w\n\[\e[32m\]\$\[\e[0m\] '

export FZF_CTRL_T_COMMAND="$FZF_DEFAULT_COMMAND"
export FZF_CTRL_T_OPTS="--preview 'bat --color=always --style=numbers --line-range=:500 {}'"

export FZF_ALT_C_COMMAND='fd --type d --strip-cwd-prefix --hidden --exclude .git --exclude .cache'
export FZF_ALT_C_OPTS="--preview 'eza -lahG --color=always --icons=never {}'"

eval "$(fzf --bash)"
eval "$(zoxide init bash)"

mancp() {
    man "$@" | col -bx | wl-copy
}

copy() {
    cat -- "$@" | wl-copy
}

y() {
    local tmp cwd
    tmp="$(mktemp -t "yazi-cwd.XXXXXX")"
    yazi "$@" --cwd-file="$tmp"
    IFS= read -r -d '' cwd <"$tmp"
    rm -f -- "$tmp"
    if [[ -n "$cwd" && "$cwd" != "$PWD" ]]; then
        builtin cd -- "$cwd" || return
    fi
}

alias ..='cd ..'
alias ...='cd ../..'
alias ....='cd ../../..'

alias rr='$EDITOR ~/.bashrc'
alias r='exec bash'
alias c='clear'
alias e='$EDITOR'

alias ls='eza --color=auto --icons=never --group-directories-first'
alias ll='eza -lh --git --smart-group --time-style=relative --color=auto --icons=never --group-directories-first'
alias la='eza -lah --git --smart-group --time-style=relative --color=auto --icons=never --group-directories-first'

alias rm='rm -vI'
alias cp='cp -iv'
alias mv='mv -iv'

alias grep='grep --color=auto'

alias wlcp='wl-copy'
alias wlpa='wl-paste'

alias fetch='fastfetch'
alias zura='zathura'
alias btctl='bluetoothctl'
