# shellcheck shell=bash
# cd.sh — smartcd integration for zsh. smartcd manages its own
# config (~/.config/shell_utils/smartcd/smartcd.conf, SMARTCD=0|1|2).
# Guarded: a missing smartcd file must never break shell startup.
if [[ -n "${ZSH_VERSION:-}" ]]; then
    _shell_utils_smartcd="${SHELL_UTILS_HOME:-$HOME/.shell_utils}/utilities/sources/smartcd-with-fzf"
    if [[ -f "$_shell_utils_smartcd" ]]; then
        # shellcheck source=/dev/null
        source "$_shell_utils_smartcd"
    fi
    unset _shell_utils_smartcd
fi
