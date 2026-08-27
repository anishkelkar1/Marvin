#compdef marvin marvin-backup marvin-calendar marvin-contacts marvin-cookbook marvin-docs marvin-gallery marvin-mail marvin-mcp marvin-memory marvin-notes marvin-personal marvin-preset marvin-research marvin-sessions marvin-signature marvin-skills marvin-tasks marvin-theme marvin-webhook
# Zsh tab-completion for the marvin umbrella + sub-CLIs.
#
# Drop in any directory on $fpath, e.g.:
#     fpath=(/path/to/marvin-ui/scripts/_completion $fpath)
#     autoload -U compinit; compinit
#
# Then `marvin <tab>` completes subcommands; `marvin mail <tab>`
# completes mail subcommands; `marvin-mail <tab>` works the same.

_marvin_scripts_dir() {
    local self="${(%):-%x}"
    while [[ -L "$self" ]]; do self="$(readlink "$self")"; done
    cd "${self:h}/.." && pwd
}

typeset -gA _marvin_subs

_marvin_refresh() {
    _marvin_subs=()
    local dir="$(_marvin_scripts_dir)"
    local py="$dir/../venv/bin/python"
    [[ -x "$py" ]] || py="$(command -v python3)"
    local f sub help_out commands
    for f in "$dir"/marvin-*; do
        [[ -x "$f" ]] || continue
        case "$f" in
            *.bak|*.pyc|*.pre-*) continue ;;
        esac
        sub="${${f:t}#marvin-}"
        help_out=$("$py" "$f" --help 2>/dev/null) || continue
        commands=$(echo "$help_out" | grep -oE '\{[a-z0-9_,-]+\}' | head -1 \
            | tr -d '{}' | tr ',' ' ')
        _marvin_subs[$sub]="$commands"
    done
}

_marvin() {
    [[ ${#_marvin_subs} -eq 0 ]] && _marvin_refresh

    local cmd="${words[1]}"

    if [[ "$cmd" == "marvin" ]]; then
        if (( CURRENT == 2 )); then
            local -a subs=(${(k)_marvin_subs} help)
            _describe 'subcommand' subs
            return
        fi
        local sub="${words[2]}"
        if [[ "$sub" == "help" ]] && (( CURRENT == 3 )); then
            local -a subs=(${(k)_marvin_subs})
            _describe 'subcommand' subs
            return
        fi
        if (( CURRENT == 3 )); then
            local -a sc=(${(s/ /)_marvin_subs[$sub]})
            _describe 'command' sc
            return
        fi
        return
    fi

    # marvin-foo <tab>
    local sub="${cmd#marvin-}"
    if (( CURRENT == 2 )); then
        local -a sc=(${(s/ /)_marvin_subs[$sub]})
        _describe 'command' sc
        return
    fi
}

_marvin "$@"
