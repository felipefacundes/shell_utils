# shellcheck shell=bash
# draw_progress.sh — progress bar helper for batch scripts.
# Usage: draw_progress <current> <total> [width]
# Safe for total=0 and current>total; no globals leak.
# License: GPLv3 · Credits: Felipe Facundes
draw_progress() {
    local current="${1:-0}" total="${2:-0}" width="${3:-40}"
    case "$current$total$width" in
        *[!0-9]*) printf 'draw_progress: numeric arguments required\n' >&2; return 2 ;;
    esac
    local pct=0 filled=0
    if [[ "$total" -gt 0 ]]; then
        pct=$((current * 100 / total))
        filled=$((current * width / total))
    fi
    [[ "$pct" -gt 100 ]] && pct=100
    [[ "$filled" -gt "$width" ]] && filled="$width"
    local bar="" i
    for ((i = 0; i < filled; i++)); do bar+="█"; done
    for ((i = filled; i < width; i++)); do bar+="░"; done
    printf '\r  [%s] %3d%% (%d/%d)' "$bar" "$pct" "$current" "$total"
    [[ "$total" -gt 0 && "$current" -ge "$total" ]] && printf '\n'
    return 0
}
