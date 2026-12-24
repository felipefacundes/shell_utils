#!/usr/bin/env bash
# shell_utils test suite — static checks + isolated-HOME runtime tests.
# Usage: tests/run.sh [--quick]   (--quick skips shellcheck)
# Exit: 0 all passed, 1 failures (each printed as FAIL: ...).
set -u
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT" || exit 1
QUICK=0
[[ ${1:-} == --quick ]] && QUICK=1
pass=0; fail=0
ok()   { pass=$((pass+1)); printf 'ok   %s\n' "$1"; }
bad()  { fail=$((fail+1)); printf 'FAIL %s\n' "$1"; }
check() { # check NAME COMMAND...
    local name=$1; shift
    if "$@" >/tmp/su-test-out.$$ 2>&1; then ok "$name"
    else bad "$name"; sed 's/^/     /' /tmp/su-test-out.$$ | head -20; fi
    rm -f /tmp/su-test-out.$$
}

# --- loaders are generated, not hand-edited -------------------------------
check "loaders match generator" python3 tools/gen-loaders.py --check

# --- syntax ---------------------------------------------------------------
syntax_bash() {
    local f bad=0
    while IFS= read -r f; do bash -n "$f" 2>/dev/null || { echo "bash -n: $f"; bad=1; }
    done < <(grep -rl '^#!.*bash' --exclude-dir=.git . 2>/dev/null | grep -v Freds_img | grep -v '\.md$' | grep -v 'utilities/dotfiles/')
    return $bad
}
check "bash -n (own scripts)" syntax_bash
syntax_sourced() {
    local f bad=0
    for f in shell_utils.sh aliases.sh functions.sh variables.sh priority.sh \
             aliases/*.sh aliases/*/*.sh functions/*.sh variables/*.sh \
             variables/*/*.sh priority/*.sh modules_for_scripts/*.sh; do
        [[ -f $f ]] || continue
        bash -n "$f" 2>/dev/null || { echo "bash -n: $f"; bad=1; }
        command -v zsh >/dev/null && { zsh -n "$f" 2>/dev/null || { echo "zsh -n: $f"; bad=1; }; }
    done
    return $bad
}
check "bash/zsh -n (sourced modules)" syntax_sourced
syntax_fish() {
    command -v fish >/dev/null || { echo "fish not installed, skipped"; return 0; }
    local f bad=0
    while IFS= read -r f; do fish -n "$f" 2>/dev/null || { echo "fish -n: $f"; bad=1; }
    done < <(find . -name '*.fish' -not -path './.git/*')
    return $bad
}
check "fish -n" syntax_fish
syntax_python() {
    python3 - <<'PY'
import ast, pathlib, sys
bad = 0
for p in pathlib.Path('.').rglob('*.py'):
    if '.git' in p.parts:
        continue
    try:
        ast.parse(p.read_bytes())
    except SyntaxError as e:
        print(p, e); bad = 1
sys.exit(bad)
PY
}
check "python compile" syntax_python
if [[ $QUICK -eq 0 ]] && command -v shellcheck >/dev/null; then
    check "shellcheck -S error (core)" shellcheck -S error \
        shell_utils.sh install.sh functions/*.sh modules_for_scripts/*.sh \
        scripts/utils/shell-utils-update scripts/utils/remote-script
fi

# --- no secrets, no personal paths in loaders ------------------------------
check "no hardcoded secrets" bash -c '
    ! grep -rInE "(api[_-]?key|secret|token)[[:space:]]*=[[:space:]]*[\"'"'"'][A-Za-z0-9_-]{16,}" \
        --exclude-dir=.git --exclude-dir=utilities scripts bin functions aliases variables 2>/dev/null |
        grep -v "environ\|getenv"'
check "no /home/<user> in loaders" bash -c '
    ! grep -n "/home/" shell_utils.sh shell_utils.fish aliases.sh aliases.fish \
        functions.sh functions.fish variables.sh variables.fish priority.sh priority.fish'
check "python3 shebangs" bash -c '
    ! grep -rl "^#!.*python$" scripts utilities 2>/dev/null | grep -v "\.md$"'
check "palette keys unique" bash -c '
    keys=$(grep -oE "^[A-Za-z_][A-Za-z0-9_]*=" variables/shell_colors.sh | sort)
    [[ $(echo "$keys" | wc -l) -eq $(echo "$keys" | sort -u | wc -l) ]]'

# --- CLI contract -----------------------------------------------------------
check "cli --version" scripts/shell-utils --version
list_json_ok() {
    scripts/shell-utils list --json | python3 -c '
import json, sys
d = json.load(sys.stdin)
assert d["count"] > 100 and len(d["entries"]) == d["count"]
'
}
check "cli list --json is valid JSON" list_json_ok
check "cli search" bash -c 'scripts/shell-utils search spritesheet | grep -q spritesheet-generator'
check "cli show" bash -c 'scripts/shell-utils show spritesheet-generator | grep -qi sprite'
check "cli run refuses destructive without --yes" bash -c \
    'scripts/shell-utils run flush-nft >/dev/null 2>&1; [[ $? -eq 3 ]]'
check "cli completion bash" bash -c 'scripts/shell-utils completion bash | grep -q shell-utils'
check "cli completion fish" bash -c 'scripts/shell-utils completion fish | grep -q shell-utils'
check "cli doctor runs" bash -c 'scripts/shell-utils doctor --json | python3 -c "import json,sys; json.load(sys.stdin)"'

# --- isolated HOME: install + load in each shell ---------------------------
TMPHOME="$(mktemp -d)"
trap 'rm -rf "$TMPHOME"' EXIT
mkdir -p "$TMPHOME/.shell_utils"
cp -a bin scripts aliases functions variables priority modules_for_scripts \
      shell_utils.sh shell_utils.fish aliases.sh aliases.fish functions.sh \
      functions.fish variables.sh variables.fish priority.sh priority.fish \
      install.sh tools "$TMPHOME/.shell_utils/" 2>/dev/null
printf '# my own rc\nexport MY_MARKER=kept\n' > "$TMPHOME/.bashrc"
check "installer dry-run" env HOME="$TMPHOME" ./install.sh --shell bash --dry-run --from-here
check "installer bash" env HOME="$TMPHOME" ./install.sh --shell bash --yes --from-here
check "installer idempotent" env HOME="$TMPHOME" ./install.sh --shell bash --yes --from-here
check "rc preserved + one marker block" bash -c '
    grep -q MY_MARKER "$1/.bashrc" &&
    [[ $(grep -c ">>> shell_utils >>>" "$1/.bashrc") -eq 1 ]]' _ "$TMPHOME"
load_bash() {
    timeout 30 env -i HOME="$TMPHOME" PATH="$PATH" TERM=xterm bash -ic '
        type shell-utils >/dev/null &&
        [[ $(type -t curl) == file ]] &&
        p1=$PATH; source ~/.shell_utils/shell_utils.sh; [[ $PATH == "$p1" ]]
    ' 2>/dev/null
}
check "bash loads, curl not hijacked, PATH stable on reload" load_bash
no_module_errors() {
    local out
    out=$(timeout 30 env -i HOME="$TMPHOME" PATH="$PATH" TERM=xterm SHELL_UTILS_HOME="$TMPHOME/.shell_utils" \
        bash --norc -ic 'source ~/.shell_utils/shell_utils.sh' </dev/null 2>&1)
    ! grep -qiE 'erro ao carregar|error loading module' <<<"$out"
}
check "bash load reports no broken module" no_module_errors
ascii_config_optin() {
    mkdir -p "$TMPHOME/.config/shell_utils"
    printf 'ASCII Theme Index = 8\n' > "$TMPHOME/.config/shell_utils/ascii_themes_select.conf"
    printf '#!/usr/bin/env bash\necho ASCII-THEME-RAN\n' > "$TMPHOME/.shell_utils/scripts/utils/ascii-theme-select"
    chmod +x "$TMPHOME/.shell_utils/scripts/utils/ascii-theme-select"
    local out
    out=$(timeout 30 env -i HOME="$TMPHOME" PATH="$PATH" TERM=xterm SHELL_UTILS_HOME="$TMPHOME/.shell_utils" \
        bash --norc -ic 'source ~/.shell_utils/shell_utils.sh' </dev/null 2>&1)
    grep -q ASCII-THEME-RAN <<<"$out" || { echo "$out" | head -20; return 1; }
}
check "loader calls ascii theme unconditionally (script manages its config)" ascii_config_optin
if command -v zsh >/dev/null; then
    load_zsh() {
        timeout 30 env -i HOME="$TMPHOME" PATH="$PATH" TERM=xterm zsh -ic '
            source ~/.shell_utils/shell_utils.sh &&
            whence shell-utils >/dev/null && [[ $(whence -w curl) == *": command" ]]
        ' 2>/dev/null
    }
    check "zsh loads, curl not hijacked" load_zsh
fi
if command -v fish >/dev/null; then
    load_fish() {
        timeout 30 env -i HOME="$TMPHOME" PATH="$PATH" TERM=xterm fish -ic '
            source ~/.shell_utils/shell_utils.fish; and type -q shell-utils
        ' </dev/null 2>/dev/null
    }
    check "fish loads" load_fish
fi
check "installer uninstall keeps rc content" bash -c '
    HOME="$1" ./install.sh --shell bash --uninstall --yes >/dev/null &&
    grep -q MY_MARKER "$1/.bashrc" && ! grep -q ">>> shell_utils >>>" "$1/.bashrc"' _ "$TMPHOME"

printf '\n%d passed, %d failed\n' "$pass" "$fail"
[[ $fail -eq 0 ]]
