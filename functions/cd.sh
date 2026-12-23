# shellcheck shell=bash
# cd.sh — optional smartcd integration for zsh (opt-in, see loader).
# Guarded: a missing smartcd file must never break shell startup.
if [[ -n "${ZSH_VERSION:-}" && "${SHELL_UTILS_SMARTCD:-}" == "1" ]]; then
    _shell_utils_smartcd="${SHELL_UTILS_HOME:-$HOME/.shell_utils}/utilities/sources/smartcd-with-fzf"
    if [[ -f "$_shell_utils_smartcd" ]]; then
        # shellcheck source=/dev/null
        source "$_shell_utils_smartcd"
    fi
    unset _shell_utils_smartcd
fi
