# shellcheck shell=bash
# show_documentation2.sh — compatibility shim. There is one canonical
# implementation now (show_documentation.sh); this file used to define
# a second, divergent show_documentation and whichever loaded last won.
# shellcheck source=/dev/null
. "$(dirname "${BASH_SOURCE[0]:-$0}")/show_documentation.sh"
