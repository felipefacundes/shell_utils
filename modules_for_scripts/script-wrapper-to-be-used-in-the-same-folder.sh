#!/usr/bin/env bash
# script-wrapper-to-be-used-in-the-same-folder.sh — template wrapper:
# copy this file next to the script it should launch, set TARGET below,
# and it forwards every argument, from any working directory.
# The old version defined SCRIPT_DIR/PREVIEW_SCRIPT and used neither.
# License: GPLv3 · Credits: Felipe Facundes
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
TARGET="${TARGET:-$SCRIPT_DIR/script-base-to-be-used-in-the-same-folder}"

if [[ ! -x "$TARGET" ]]; then
    printf '%s: target not executable: %s\n' "${0##*/}" "$TARGET" >&2
    printf 'set TARGET=/path/to/script or place the script beside this wrapper\n' >&2
    exit 1
fi
exec "$TARGET" "$@"
