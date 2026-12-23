# shellcheck shell=bash
# notifications.sh — optional beep/desktop notification after each command.
#
# Config: ~/.config/shell_utils/shell_utils_notifications.conf with
#   BEEP=0|1
#   NOTIFY=0|1
# The file is parsed with a whitelist, never sourced: a config file is
# data, not code. Toggle with beep_toggle / notify_toggle (session) or
# enable_beep / disable_beep / enable_notify / disable_notify (persistent).
# License: GPLv3 · Credits: Felipe Facundes

_shell_utils_notify_conf="${XDG_CONFIG_HOME:-$HOME/.config}/shell_utils/shell_utils_notifications.conf"
BEEP="${BEEP:-0}"
NOTIFY="${NOTIFY:-0}"

if [[ ! -f "$_shell_utils_notify_conf" ]]; then
    mkdir -p "$(dirname "$_shell_utils_notify_conf")" 2>/dev/null || true
    printf '# shell_utils notifications\nBEEP=0\nNOTIFY=0\n' \
        > "$_shell_utils_notify_conf" 2>/dev/null || true
fi
if [[ -f "$_shell_utils_notify_conf" ]]; then
    while IFS='=' read -r _shell_utils_key _shell_utils_value; do
        case "$_shell_utils_key" in
            BEEP)   [[ "$_shell_utils_value" == [01] ]] && BEEP="$_shell_utils_value" ;;
            NOTIFY) [[ "$_shell_utils_value" == [01] ]] && NOTIFY="$_shell_utils_value" ;;
        esac
    done < "$_shell_utils_notify_conf"
    unset _shell_utils_key _shell_utils_value
fi
export BEEP NOTIFY

beep_sound() {
    ("${SHELL_UTILS_HOME:-$HOME/.shell_utils}/scripts/beep-sound" -d &) \
        >/dev/null 2>&1
}

_shell_utils_notify_hook() {
    local exit_status=$?
    [[ "$BEEP" == 1 ]] && beep_sound
    if [[ "$NOTIFY" == 1 ]] && command -v notify-send >/dev/null 2>&1; then
        notify-send "Command finished" "Status: $exit_status"
    fi
    return "$exit_status"
}

# Register without clobbering the user's own hooks, and idempotently
# so reloading the framework never stacks duplicate hooks.
if [[ -n "${ZSH_VERSION:-}" ]]; then
    autoload -Uz add-zsh-hook 2>/dev/null || true
    if (( ${+functions[add-zsh-hook]} )); then
        add-zsh-hook precmd _shell_utils_notify_hook
    fi
elif [[ -n "${BASH_VERSION:-}" ]]; then
    case "$(declare -p PROMPT_COMMAND 2>/dev/null)" in
        "declare -a"*)
            # Bash >= 5.1 array form: append once.
            case " ${PROMPT_COMMAND[*]} " in
                *" _shell_utils_notify_hook "*) ;;
                *) PROMPT_COMMAND+=(_shell_utils_notify_hook) ;;
            esac
            ;;
        *)
            # shellcheck disable=SC2128,SC2178 # string form, checked above
            case ";${PROMPT_COMMAND:-};" in
                *";_shell_utils_notify_hook;"*) ;;
                *) PROMPT_COMMAND="_shell_utils_notify_hook${PROMPT_COMMAND:+;$PROMPT_COMMAND}" ;;
            esac
            ;;
    esac
fi

_shell_utils_notify_set() {
    # $1 = BEEP|NOTIFY, $2 = 0|1, $3 = persist (1) or session only (0)
    local key="$1" value="$2" persist="${3:-0}"
    printf -v "$key" '%s' "$value"
    # shellcheck disable=SC2163 # exports the variable named by $key
    export "$key"
    if [[ "$persist" == 1 ]]; then
        mkdir -p "$(dirname "$_shell_utils_notify_conf")" 2>/dev/null || true
        local tmp
        tmp="$(mktemp)" || return 1
        if [[ -f "$_shell_utils_notify_conf" ]]; then
            grep -v "^${key}=" "$_shell_utils_notify_conf" > "$tmp" || true
        fi
        printf '%s=%s\n' "$key" "$value" >> "$tmp"
        mv "$tmp" "$_shell_utils_notify_conf"
    fi
    printf '%s=%s%s\n' "$key" "$value" \
        "$([[ "$persist" == 1 ]] && printf ' (saved)' || printf ' (this session)')"
}

beep_toggle()   { _shell_utils_notify_set BEEP   "$([[ "$BEEP" == 1 ]] && echo 0 || echo 1)"; }
notify_toggle() { _shell_utils_notify_set NOTIFY "$([[ "$NOTIFY" == 1 ]] && echo 0 || echo 1)"; }
enable_beep()    { _shell_utils_notify_set BEEP 1 1; }
disable_beep()   { _shell_utils_notify_set BEEP 0 1; }
enable_notify()  { _shell_utils_notify_set NOTIFY 1 1; }
disable_notify() { _shell_utils_notify_set NOTIFY 0 1; }
