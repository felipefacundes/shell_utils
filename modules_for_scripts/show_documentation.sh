# shellcheck shell=bash
# show_documentation.sh — print the : <<'DOCUMENTATION' … DOCUMENTATION
# block of a script (default: the calling script, $0).
# Usage: show_documentation [file]
# Never exits the caller's shell: the old _with_var variant ran `exit 0`
# inside a sourced function and killed the interactive shell.
# License: GPLv3 · Credits: Felipe Facundes
show_documentation() {
    local file="${1:-$0}"
    [[ -f "$file" ]] || { printf 'show_documentation: not a file: %s\n' "$file" >&2; return 1; }
    awk '
        /^: <<'\''DOCUMENTATION'\''/ { inside = 1; next }
        /^: <<DOCUMENTATION/        { inside = 1; next }
        inside && $0 == "DOCUMENTATION" { exit }
        inside { print }
    ' "$file"
}
# Historical aliases, same implementation.
show_documentation_sed() { show_documentation "$@"; }
show_documentation_sed_with_var() { show_documentation "$@"; }
