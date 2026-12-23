# shellcheck shell=bash
# duplicate_lines — remove duplicate lines, preserving first-seen order.
# (The old sort|uniq version destroyed chronological order, which is
# exactly what a history file is for.)
duplicate_lines() {
    awk '!seen[$0]++' "$@"
}

# delete_duplicate_bash_history — dedupe ~/.bash_history safely:
# backup first, write to a private temp file, and only replace the
# original if every step succeeded. The old version deleted the
# history unconditionally, even when the dedupe had failed.
delete_duplicate_bash_history() {
    local history_file="${HISTFILE:-$HOME/.bash_history}"
    [[ -f "$history_file" ]] || return 0
    local tmp
    tmp="$(mktemp "${history_file}.tmp.XXXXXX")" || return 1
    if ! duplicate_lines "$history_file" > "$tmp"; then
        rm -f "$tmp"
        printf 'delete_duplicate_bash_history: dedupe failed, history untouched\n' >&2
        return 1
    fi
    cp -p "$history_file" "${history_file}.bak.$(date +%Y%m%d%H%M%S)" || {
        rm -f "$tmp"; return 1; }
    chmod --reference="$history_file" "$tmp" 2>/dev/null || chmod 600 "$tmp"
    mv "$tmp" "$history_file"
}
