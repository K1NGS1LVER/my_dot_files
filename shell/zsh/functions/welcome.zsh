# welcome.zsh — Random startup greeting (pokemon colorscript, shell color script, or cowsay)

_welcome_colorscript() {
    local -a candidates
    local f
    for f in /opt/shell-color-scripts/colorscripts/*(N); do
        [[ -f $f && -x $f ]] || continue
        [[ ${f:t} == pacman-large* ]] && continue
        candidates+=("$f")
    done
    (( $#candidates )) || return 1
    bash "${candidates[$((RANDOM % $#candidates + 1))]}"
}

welcome-message() {
    local -a choices
    command -v pokemon-colorscripts >/dev/null 2>&1 && choices+=(pokemon)
    [[ -d /opt/shell-color-scripts/colorscripts ]] && choices+=(colorscript)
    command -v fortune >/dev/null 2>&1 && command -v cowsay >/dev/null 2>&1 && choices+=(cowsay)
    (( $#choices )) || return 0

    case $choices[$((RANDOM % $#choices + 1))] in
        pokemon) pokemon-colorscripts -r ;;
        colorscript) _welcome_colorscript ;;
        cowsay) fortune | cowsay -f small ;;
    esac
    return 0
}
