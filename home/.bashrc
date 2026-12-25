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

alias rm='rm -vI'
alias cp='cp -iv'
alias mv='mv -iv'

alias ls='ls --color=auto --group-directories-first'
alias ll='ls -lh --no-group --time-style=long-iso --color=auto --group-directories-first'
alias la='ls -lAh --no-group --time-style=long-iso --color=auto --group-directories-first'

alias grep='grep --color=auto'
alias diff='diff --color=auto'

alias wlcp='wl-copy'
alias wlpa='wl-paste'

alias fetch='fastfetch'
alias zura='zathura'
alias btctl='bluetoothctl'
