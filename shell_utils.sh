# shellcheck shell=bash
# shell_utils.sh — framework loader for Bash (>= 4) and Zsh.
#
# Source this file from your rc:
#   export SHELL_UTILS_HOME="$HOME/.shell_utils"   # optional, this is default
#   [ -f "$SHELL_UTILS_HOME/shell_utils.sh" ] && . "$SHELL_UTILS_HOME/shell_utils.sh"
#
# Design rules (v2):
#   * Deterministic load order (LC_ALL=C sort) — same winner on every machine.
#   * Nothing is written inside the repository tree.
#   * No network, no clone, no rc rewriting, no history mutation at startup,
#     except the updater below, which gates itself by its config file
#     (~/.config/shell_utils/shell_utils_update.conf, auto-created enabled;
#     SHELL_UTILS_AUTO_UPDATE=0 there disables it). Other extras are
#     opt-in: SHELL_UTILS_ASCII=1, SHELL_UTILS_HISTORY_SECURITY=1,
#     SHELL_UTILS_SMARTCD=1.
#   * A broken module is reported by name and skipped; the shell survives.
#   * SHELL_UTILS_PROFILE=minimal loads priority+variables only.
#     SHELL_UTILS_DEBUG=1 prints per-module load time.
#     SHELL_UTILS_QUIET=1 silences load warnings.
# License: GPLv3 · Credits: Felipe Facundes

if [[ -z "${BASH_VERSION:-}" && -z "${ZSH_VERSION:-}" ]]; then
    printf '%s\n' 'shell_utils: supported only in Bash or Zsh.' >&2
    return 1 2>/dev/null || exit 1
fi

if [[ -n "${BASH_VERSION:-}" && "${BASH_VERSINFO[0]:-0}" -lt 4 ]]; then
    printf '%s\n' 'shell_utils: Bash >= 4 required.' >&2
    return 1 2>/dev/null || exit 1
fi

SHELL_UTILS_HOME="${SHELL_UTILS_HOME:-$HOME/.shell_utils}"
SHELL_UTILS_VERSION="2.0.0"
export SHELL_UTILS_HOME SHELL_UTILS_VERSION

if [[ ! -d "$SHELL_UTILS_HOME" ]]; then
    printf 'shell_utils: %s not found. Install with install.sh first.\n' \
        "$SHELL_UTILS_HOME" >&2
    return 1 2>/dev/null || exit 1
fi

_shell_utils_user_home="${XDG_DATA_HOME:-$HOME/.local/share}/shell_utils"
_shell_utils_config_home="${XDG_CONFIG_HOME:-$HOME/.config}/shell_utils"

case "${LANG:-}" in
    pt_*|PT_*) _shell_utils_load_error='Aviso: erro ao carregar o módulo: %s' ;;
    es_*|ES_*) _shell_utils_load_error='Advertencia: error al cargar el módulo: %s' ;;
    *)         _shell_utils_load_error='Warning: error loading module: %s' ;;
esac

# Legacy config directory: warn, never rewrite rc files behind your back.
if [[ -d "$HOME/.shell_utils_configs" && "$-" == *i* && -z "${SHELL_UTILS_QUIET:-}" ]]; then
    printf 'shell_utils: legacy config at ~/.shell_utils_configs; move it to %s when convenient.\n' \
        "$_shell_utils_config_home" >&2
fi

mkdir -p "$_shell_utils_config_home" 2>/dev/null || true
for _shell_utils_dir in priority variables functions aliases \
        scripts/helps/markdowns scripts/utils; do
    mkdir -p "$_shell_utils_user_home/$_shell_utils_dir" 2>/dev/null || true
done
unset _shell_utils_dir

# Append framework commands to PATH (append, never prepend: system
# commands always win name collisions) — idempotently, so reloading
# the shell never grows PATH.
_shell_utils_path_append() {
    case ":$PATH:" in
        *":$1:"*) ;;
        *) PATH="${PATH:+$PATH:}$1" ;;
    esac
}
_shell_utils_path_append "$SHELL_UTILS_HOME/bin"
_shell_utils_path_append "$SHELL_UTILS_HOME/scripts"
_shell_utils_path_append "$SHELL_UTILS_HOME/scripts/utils"
export PATH
unset -f _shell_utils_path_append

_shell_utils_now_ms() {
    if [[ -n "${EPOCHREALTIME:-}" ]]; then
        printf '%s' "${EPOCHREALTIME/./}"
    else
        printf '0'
    fi
}
if [[ -n "${ZSH_VERSION:-}" ]]; then
    zmodload zsh/datetime 2>/dev/null || true
fi

# Source every *.sh under $1 in deterministic order; report failures.
_shell_utils_load_dir() {
    local dir="$1" file start end
    [[ -d "$dir" ]] || return 0
    while IFS= read -r file; do
        [[ -n "$file" ]] || continue
        start="$(_shell_utils_now_ms)"
        # shellcheck source=/dev/null
        if ! . "$file"; then
            if [[ -z "${SHELL_UTILS_QUIET:-}" ]]; then
                # shellcheck disable=SC2059
                printf "$_shell_utils_load_error\n" "$file" >&2
            fi
        fi
        if [[ -n "${SHELL_UTILS_DEBUG:-}" ]]; then
            end="$(_shell_utils_now_ms)"
            printf 'shell_utils: %s (%s us)\n' "${file#"$SHELL_UTILS_HOME"/}" \
                "$((end - start))" >&2
        fi
    done < <(command find "$dir" -type f -name '*.sh' 2>/dev/null | LC_ALL=C command sort)
}

_shell_utils_categories="priority variables functions aliases"
if [[ "${SHELL_UTILS_PROFILE:-full}" == "minimal" ]]; then
    _shell_utils_categories="priority variables"
fi

for _shell_utils_category in $_shell_utils_categories; do
    _shell_utils_load_dir "$SHELL_UTILS_HOME/$_shell_utils_category"
    _shell_utils_load_dir "$_shell_utils_user_home/$_shell_utils_category"
done
unset _shell_utils_category _shell_utils_categories

# Interactive-only, opt-in extras. Nothing here runs by default:
# a shell prompt must never wait on the network or a pager.
if [[ "$-" == *i* ]]; then
    if [[ "${SHELL_UTILS_HISTORY_SECURITY:-}" == "1" ]]; then
        "$SHELL_UTILS_HOME/scripts/utils/shell-history-security" || true
    fi
    # ASCII theme: on when SHELL_UTILS_ASCII=1, or when the user
    # already has a theme config (that file IS their opt-in; the old
    # loader always ran it). SHELL_UTILS_ASCII=0 forces it off.
    if [[ "${SHELL_UTILS_ASCII:-}" == "1" ]] || \
       { [[ "${SHELL_UTILS_ASCII:-}" != "0" ]] && \
         [[ -f "${XDG_CONFIG_HOME:-$HOME/.config}/shell_utils/ascii_themes_select.conf" ]]; }; then
        "$SHELL_UTILS_HOME/scripts/utils/ascii-theme-select" || true
    fi
    # Auto-update: always call the updater with no arguments; IT reads
    # the config and decides (auto-create enabled, interval gate before
    # any network). Gating here on the environment variable was the bug
    # that made auto-update silently never run for config-only users.
    if [[ -x "$SHELL_UTILS_HOME/scripts/utils/shell-utils-update" ]]; then
        "$SHELL_UTILS_HOME/scripts/utils/shell-utils-update" || true
    fi
    if [[ "${SHELL_UTILS_SMARTCD:-}" == "1" && -n "${BASH_VERSION:-}" \
          && -f "$SHELL_UTILS_HOME/utilities/sources/install-bash-smartcd" ]]; then
        # shellcheck source=/dev/null
        . "$SHELL_UTILS_HOME/utilities/sources/install-bash-smartcd" || true
    fi
    if [[ "${SHELL_UTILS_SU_ALIAS:-}" == "1" ]]; then
        alias su='shell-utils'
    fi
fi

if [[ -n "${TERMUX_VERSION:-}" && "${SHELL_UTILS_TERMUX_CD:-}" == "1" \
      && -d /sdcard ]]; then
    cd /sdcard || true
fi

unset -f _shell_utils_load_dir _shell_utils_now_ms
unset _shell_utils_user_home _shell_utils_config_home _shell_utils_load_error
