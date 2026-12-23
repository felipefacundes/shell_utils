# shellcheck shell=bash
# help_for_commented_texts.sh — show_help [file]: print the first
# comment block (lines starting with "# ") of a script, substituting
# $0 with the script name. Pass the file explicitly when sourced:
# inside a sourced function $0 is the shell, not your script.
# License: GPLv3 · Credits: Felipe Facundes
show_help() {
    local file="${1:-$0}"
    [[ -f "$file" ]] || { printf 'show_help: not a file: %s\n' "$file" >&2; return 1; }
    local script_name="${file##*/}"
    awk -v script_name="$script_name" '
        /^#!/{ next }
        /^# /{
            if (!started) { started = 1 }
            line = substr($0, 3)
            gsub(/\$0/, script_name, line)
            print line
            next
        }
        started { exit }
    ' "$file"
}
