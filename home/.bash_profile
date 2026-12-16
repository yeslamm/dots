# shellcheck shell=bash

export PATH="$HOME/.local/bin:$HOME/.cargo/bin:$HOME/.fzf/bin:$PATH:/opt/rocm/bin"

export EDITOR="nvim"
export VISUAL="nvim"
export PAGER="less"
export LESS="-R --use-color -DSkY -DPB -DNb -DTb -DER -DCm -DWY -DHY"
export MANPAGER="less -Dd+G -Du+C"
export MANROFFOPT="-c"
export LESSHISTFILE="-"

export FZF_DEFAULT_COMMAND='fd --type f --type l --strip-cwd-prefix --hidden --exclude .git --exclude .cache'
export FZF_DEFAULT_OPTS="
    --layout=reverse
    --cycle
    --highlight-line
    --info=inline-right
    --preview-border=sharp
    --bind 'ctrl-j:ignore,ctrl-k:ignore'
    --bind 'alt-j:preview-down,alt-k:preview-up'
    --bind 'alt-J:preview-half-page-down,alt-K:preview-half-page-up'
    --bind 'ctrl-/:toggle-wrap-word'
    --bind 'alt-/:toggle-preview'
    --bind 'alt-w:toggle-preview-wrap'
    --bind 'alt-z:change-preview-window(85%|)+refresh-preview'
"

if [[ -z "${WAYLAND_DISPLAY:-}" && "$(tty)" == "/dev/tty1" ]]; then
    if [[ -f "$HOME/.arch_logo" ]]; then
        cat "$HOME/.arch_logo"
        echo
    fi

    read -r -n 1 -p "Start Sway? [Y/n]: " REPLY
    echo

    case "$REPLY" in
    [Yy] | "")
        exec sway-run
        ;;
    *)
        history -s "sway-run"
        printf "Staying in TTY. Type 'sway-run' to launch later.\n\n"
        ;;
    esac
fi

# shellcheck source=/dev/null
[[ -f "$HOME/.bashrc" ]] && source "$HOME/.bashrc"
