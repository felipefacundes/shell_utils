# shellcheck shell=bash
# commands — pick a command from the framework catalogue (scripts/commands)
# and add the selection to shell history without executing it.
commands() {
    local tmpdir="${TMPDIR:-/tmp}"
    local selected_file="$tmpdir/cmd_selected"
    # Actually truncate: the old `: tee file` was a no-op (`:` ignores
    # its arguments), so a stale selection could be replayed.
    : > "$selected_file" || return 1
    command commands || return $?
    local selected
    selected="$(cat "$selected_file" 2>/dev/null)"
    [[ -n "$selected" ]] || return 0
    if [[ -n "${ZSH_VERSION:-}" ]]; then
        print -s "$selected"
    else
        history -s "$selected"
    fi
}
