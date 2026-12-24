# autoreload.zsh — re-source shell config when a tracked dotfile changes.
# Removes the manual `reload` / typo-prone `relaod` step while editing config.

zmodload -F zsh/stat b:zstat 2>/dev/null

typeset -g _zsh_config_stamp_cached=""

_zsh_config_stamp() {
    local f
    local -A st
    REPLY=""
    for f in "$HOME/dotfiles/shell/zsh/.zshrc" \
             "$HOME/dotfiles/shell/shared/aliases.zsh" \
             "$HOME/dotfiles/shell/shared/browser-sites.zsh" \
             "$HOME/dotfiles/shell/zsh/functions"/*.zsh(N); do
        zstat -H st -- "$f" 2>/dev/null || continue
        REPLY+="$st[mtime]:$st[size] "
    done
}

_zsh_auto_reload() {
    local stamp
    _zsh_config_stamp
    stamp=$REPLY
    [[ $stamp == $_zsh_config_stamp_cached ]] && return
    _zsh_config_stamp_cached=$stamp
    _ZSH_AUTORELOAD_QUIET=1
    source "$HOME/dotfiles/shell/zsh/.zshrc"
    unset _ZSH_AUTORELOAD_QUIET
    print -r -- "↻ reloaded ~/.zshrc"
}

_zsh_config_stamp
_zsh_config_stamp_cached=$REPLY
autoload -Uz add-zsh-hook
add-zsh-hook -d precmd _zsh_auto_reload 2>/dev/null
add-zsh-hook precmd _zsh_auto_reload
