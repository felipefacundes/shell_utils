# supplementary-ghost.zsh — "smart" autosuggestion strategy for
# zsh-autosuggestions: history, then PATH commands, then local paths.
#
# Safety (v2): sourcing this file never touches ~/.zshrc (the old
# version deleted and replaced it), never uses bash's compgen, and
# only changes strategy/bindings when you opt in:
#   export SHELL_UTILS_GHOST_STRATEGY=1   # use the smart strategy
#   export SHELL_UTILS_GHOST_BIND=1       # bind Ctrl-X to `commands`
[[ -d ~/.oh-my-zsh/custom/plugins/zsh-autosuggestions ]] || return 0

typeset -g _shell_utils_cached_commands=""

_zsh_autosuggest_strategy_smart() {
    local prefix="$1"
    [[ -n "$prefix" ]] || return 0
    # `suggestion` is owned by the plugin (dynamic scoping): assign,
    # never declare local.
    suggestion=""

    # 1. History (most recent match, timestamps stripped, no xargs
    #    mangling of quotes).
    local line
    while IFS= read -r line; do
        line="${line#"${line%%[![:space:]]*}"}"
        if [[ "$line" == "$prefix"* ]]; then
            suggestion="$line"
            return 0
        fi
    done < <(fc -ln -50 2>/dev/null | tail -r 2>/dev/null || fc -ln -50 2>/dev/null)

    # 2. PATH commands from zsh's own command hash (compgen is bash).
    if [[ -z "$_shell_utils_cached_commands" ]]; then
        _shell_utils_cached_commands="${(F)${(k)commands}}"
    fi
    local cmd
    for cmd in ${(f)_shell_utils_cached_commands}; do
        if [[ "$cmd" == "$prefix"* ]]; then
            suggestion="$cmd"
            return 0
        fi
    done

    # 3. Local directories, then files. Literal prefix match via glob
    #    qualifiers: a prefix containing * ? [ is data, not a pattern.
    local entry
    for entry in ./*(N/); do
        entry="${entry#./}"
        if [[ "$entry" == "$prefix"* ]]; then
            suggestion="${entry}/"
            return 0
        fi
    done
    for entry in ./*(N.); do
        entry="${entry#./}"
        if [[ "$entry" == "$prefix"* ]]; then
            suggestion="$entry"
            return 0
        fi
    done
}

# Cache invalidation hook, registered in THIS shell (the old version
# ran add-zsh-hook in a subshell, so the hook never existed).
autoload -Uz add-zsh-hook 2>/dev/null || true
if (( ${+functions[add-zsh-hook]} )); then
    _shell_utils_ghost_clear_cache() { _shell_utils_cached_commands=""; }
    add-zsh-hook precmd _shell_utils_ghost_clear_cache
fi

if [[ "${SHELL_UTILS_GHOST_STRATEGY:-}" == "1" ]]; then
    ZSH_AUTOSUGGEST_STRATEGY=smart
fi
if [[ "${SHELL_UTILS_GHOST_BIND:-}" == "1" ]]; then
    bindkey -s '\ex' 'commands\n'
fi
