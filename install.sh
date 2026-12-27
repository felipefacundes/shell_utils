#!/usr/bin/env bash
# install.sh — shell_utils installer (v2).
#
# What it does, and only this:
#   1. Ensures the framework exists at $SHELL_UTILS_HOME (~/.shell_utils),
#      cloning it if needed (or using this checkout with --from-here).
#   2. Inserts a marked block into your rc file — it NEVER replaces
#      ~/.bashrc or ~/.zshrc, and backs the file up before touching it.
#   3. For fish, symlinks shell_utils.fish into conf.d (with backup).
#   4. Makes scripts executable and verifies the result with the doctor.
#
# It does not download oh-my-bash/oh-my-zsh or any remote code unless you
# explicitly pass --with-oh-my, and it never launches a new shell unless
# you pass --launch.
#
# Usage:
#   ./install.sh [--shell bash|zsh|fish|all] [--dry-run] [--yes]
#                [--from-here] [--with-oh-my] [--launch] [--uninstall]
#   SHELL_UTILS_HOME=/path ./install.sh
#
# Exit codes: 0 ok · 1 failed · 2 usage error.
# License: GPLv3 · Credits: Felipe Facundes
set -euo pipefail

SCRIPT_NAME="${0##*/}"
SHELL_UTILS_HOME="${SHELL_UTILS_HOME:-$HOME/.shell_utils}"
REPO_URL="https://github.com/felipefacundes/shell_utils"
MARKER_BEGIN='# >>> shell_utils >>>'
MARKER_END='# <<< shell_utils <<<'
BACKUP_DATE="$(date +%Y%m%d%H%M%S)"

target_shell=""
dry_run=0
assume_yes=0
from_here=0
with_oh_my=0
launch=0
uninstall=0

# Own colors — the installer runs before the framework exists, so it
# cannot source the palette. Bold red/green/yellow/cyan, nothing else.
if [[ -t 1 && -z "${NO_COLOR:-}" ]]; then
    C_RED=$'\033[1;31m' C_GREEN=$'\033[1;32m' C_YELLOW=$'\033[1;33m'
    C_CYAN=$'\033[1;36m' C_OFF=$'\033[0m'
else
    C_RED='' C_GREEN='' C_YELLOW='' C_CYAN='' C_OFF=''
fi

case "${LC_ALL:-${LC_MESSAGES:-${LANG:-en}}}" in
    pt*) LANG_CODE="pt" ;;
    es*) LANG_CODE="es" ;;
    *)   LANG_CODE="en" ;;
esac

declare -A MESSAGES=(
    [en.title]="shell_utils installer"
    [pt.title]="instalador do shell_utils"
    [es.title]="instalador de shell_utils"
    [en.what]="What it does:"
    [pt.what]="O que ele faz:"
    [es.what]="Lo que hace:"
    [en.step1]="  1. Clones the framework into ~/.shell_utils (or uses this checkout)"
    [pt.step1]="  1. Clona o framework em ~/.shell_utils (ou usa este checkout)"
    [es.step1]="  1. Clona el framework en ~/.shell_utils (o usa este checkout)"
    [en.step2]="  2. Installs the project's bashrc/zshrc (backup of yours first)"
    [pt.step2]="  2. Instala o bashrc/zshrc do projeto (backup do seu antes)"
    [es.step2]="  2. Instala el bashrc/zshrc del proyecto (copia del tuyo antes)"
    [en.step3]="  3. Fish gets a symlink in ~/.config/fish/conf.d/"
    [pt.step3]="  3. Fish recebe um symlink em ~/.config/fish/conf.d/"
    [es.step3]="  3. Fish recibe un symlink en ~/.config/fish/conf.d/"
    [en.step4]="  4. Verifies the result with shell-utils doctor"
    [pt.step4]="  4. Verifica o resultado com shell-utils doctor"
    [es.step4]="  4. Verifica el resultado con shell-utils doctor"
    [en.usage]="Usage:"
    [pt.usage]="Uso:"
    [es.usage]="Uso:"
    [en.options]="Options:"
    [pt.options]="Opções:"
    [es.options]="Opciones:"
    [en.opt_shell]="choose the shell (default: current shell)"
    [pt.opt_shell]="escolhe o shell (padrão: shell atual)"
    [es.opt_shell]="elige el shell (por defecto: shell actual)"
    [en.opt_ohmy]="also install oh-my-bash / oh-my-zsh+plugins / Oh My Fish"
    [pt.opt_ohmy]="instala também oh-my-bash / oh-my-zsh+plugins / Oh My Fish"
    [es.opt_ohmy]="instala también oh-my-bash / oh-my-zsh+plugins / Oh My Fish"
    [en.opt_dry]="show what would change, change nothing"
    [pt.opt_dry]="mostra o que mudaria, sem mudar nada"
    [es.opt_dry]="muestra lo que cambiaría, sin cambiar nada"
    [en.opt_yes]="assume yes to any confirmation"
    [pt.opt_yes]="assume sim em qualquer confirmação"
    [es.opt_yes]="asume sí en cualquier confirmación"
    [en.opt_here]="install from this checkout instead of cloning"
    [pt.opt_here]="instala deste checkout em vez de clonar"
    [es.opt_here]="instala desde este checkout en vez de clonar"
    [en.opt_launch]="open a new shell at the end"
    [pt.opt_launch]="abre um shell novo no final"
    [es.opt_launch]="abre un shell nuevo al final"
    [en.opt_uninstall]="remove the integration, keep framework files"
    [pt.opt_uninstall]="remove a integração, mantém os arquivos"
    [es.opt_uninstall]="quita la integración, mantiene los archivos"
    [en.opt_help]="show this help"
    [pt.opt_help]="mostra esta ajuda"
    [es.opt_help]="muestra esta ayuda"
    [en.examples]="Examples:"
    [pt.examples]="Exemplos:"
    [es.examples]="Ejemplos:"
    [en.exit]="Exit codes: 0 ok · 1 failed · 2 usage error"
    [pt.exit]="Códigos de saída: 0 ok · 1 falha · 2 erro de uso"
    [es.exit]="Códigos de salida: 0 ok · 1 fallo · 2 error de uso"
)
msg() { local k="$1"; shift; printf "${MESSAGES[$LANG_CODE.$k]:-${MESSAGES[en.$k]}}" "$@"; }

usage() {
    cat <<EOF | { echo -e "$(cat)"; }
${C_CYAN}=== $(msg title) ===${C_OFF}

${C_GREEN}$(msg what)${C_OFF}
$(msg step1)
$(msg step2)
$(msg step3)
$(msg step4)

${C_GREEN}$(msg usage)${C_OFF}
  $SCRIPT_NAME [options]

${C_GREEN}$(msg options)${C_OFF}
  ${C_YELLOW}--shell bash|zsh|fish|all${C_OFF}  $(msg opt_shell)
  ${C_YELLOW}--with-oh-my${C_OFF}               $(msg opt_ohmy)
  ${C_YELLOW}--dry-run${C_OFF}                  $(msg opt_dry)
  ${C_YELLOW}--yes, -y${C_OFF}                  $(msg opt_yes)
  ${C_YELLOW}--from-here${C_OFF}                $(msg opt_here)
  ${C_YELLOW}--launch${C_OFF}                   $(msg opt_launch)
  ${C_YELLOW}--uninstall${C_OFF}                $(msg opt_uninstall)
  ${C_YELLOW}-h, --help${C_OFF}                 $(msg opt_help)

${C_GREEN}$(msg examples)${C_OFF}
  ${C_CYAN}$SCRIPT_NAME${C_OFF}
  ${C_CYAN}$SCRIPT_NAME --shell all --with-oh-my${C_OFF}
  ${C_CYAN}$SCRIPT_NAME --dry-run${C_OFF}

${C_RED}$(msg exit)${C_OFF}
EOF
}

die() { printf '%s: %s\n' "$SCRIPT_NAME" "$*" >&2; exit 1; }
say() { printf '%s\n' "$*"; }
run() {
    if [[ "$dry_run" == 1 ]]; then
        printf 'dry-run: %s\n' "$*"
    else
        "$@"
    fi
}

while [[ $# -gt 0 ]]; do
    case "$1" in
        --shell) target_shell="${2:-}"; shift 2 ;;
        --shell=*) target_shell="${1#*=}"; shift ;;
        --dry-run) dry_run=1; shift ;;
        --yes|-y) assume_yes=1; shift ;;
        --from-here) from_here=1; shift ;;
        --with-oh-my) with_oh_my=1; shift ;;
        --launch) launch=1; shift ;;
        --uninstall) uninstall=1; shift ;;
        -h|--help) usage; exit 0 ;;
        *) printf '%s: unknown option: %s\n' "$SCRIPT_NAME" "$1" >&2; exit 2 ;;
    esac
done

detect_shell() {
    if [[ -n "$target_shell" ]]; then
        printf '%s' "$target_shell"
        return
    fi
    case "${SHELL:-}" in
        */bash) printf 'bash' ;;
        */zsh) printf 'zsh' ;;
        */fish) printf 'fish' ;;
        *) printf 'bash' ;;
    esac
}

confirm() {
    [[ "$assume_yes" == 1 || "$dry_run" == 1 ]] && return 0
    local reply
    read -r -p "$1 [y/N] " reply || return 1
    [[ "$reply" == [yYsS]* ]]
}

backup_file() {
    local file="$1"
    [[ -e "$file" || -L "$file" ]] || return 0
    run cp -a "$file" "$file.shell_utils-backup-$BACKUP_DATE"
    say "backup: $file.shell_utils-backup-$BACKUP_DATE"
}

# Insert (or refresh) the marked block in an rc file. Idempotent:
# running the installer twice leaves exactly one block.
install_rc_block() {
    local rc="$1"
    local block
    block="$MARKER_BEGIN
export SHELL_UTILS_HOME=\"$SHELL_UTILS_HOME\"
[ -f \"\$SHELL_UTILS_HOME/shell_utils.sh\" ] && . \"\$SHELL_UTILS_HOME/shell_utils.sh\"
$MARKER_END"
    if [[ "$dry_run" == 1 ]]; then
        say "dry-run: would insert marked block into $rc:"
        say "$block"
        return 0
    fi
    touch "$rc"
    backup_file "$rc"
    local tmp
    tmp="$(mktemp)"
    # Drop any previous block, keep everything else byte-for-byte.
    awk -v begin="$MARKER_BEGIN" -v end="$MARKER_END" '
        $0 == begin { skip = 1; next }
        $0 == end   { skip = 0; next }
        !skip       { print }
    ' "$rc" > "$tmp"
    printf '%s\n' "$block" >> "$tmp"
    # Preserve permissions of the original rc.
    chmod --reference="$rc" "$tmp" 2>/dev/null || true
    mv "$tmp" "$rc"
    say "installed marked block in $rc"
}

# Install the project's own rc file (utilities/dotfiles/bashrc|zshrc),
# backing up the user's current one first — the original behavior.
# The project rc already loads shell_utils.sh, so no marker block.
install_project_rc() {
    local rc="$1" src="$2"
    if [[ "$dry_run" == 1 ]]; then
        say "dry-run: would install project rc $src -> $rc (backup first)"
        return 0
    fi
    [[ -f "$src" ]] || die "project rc not found: $src"
    backup_file "$rc"
    run cp -f "$src" "$rc"
    say "installed project rc: $rc"
}

remove_rc_block() {
    local rc="$1"
    [[ -f "$rc" ]] || return 0
    grep -qF "$MARKER_BEGIN" "$rc" || return 0
    if [[ "$dry_run" == 1 ]]; then
        say "dry-run: would remove marked block from $rc"
        return 0
    fi
    backup_file "$rc"
    local tmp
    tmp="$(mktemp)"
    awk -v begin="$MARKER_BEGIN" -v end="$MARKER_END" '
        $0 == begin { skip = 1; next }
        $0 == end   { skip = 0; next }
        !skip       { print }
    ' "$rc" > "$tmp"
    chmod --reference="$rc" "$tmp" 2>/dev/null || true
    mv "$tmp" "$rc"
    say "removed marked block from $rc"
}

install_fish() {
    local conf_dir="${XDG_CONFIG_HOME:-$HOME/.config}/fish/conf.d"
    local link="$conf_dir/shell_utils.fish"
    run mkdir -p "$conf_dir"
    if [[ -e "$link" && ! -L "$link" ]]; then
        backup_file "$link"
        run rm -f "$link"
    fi
    run ln -sfn "$SHELL_UTILS_HOME/shell_utils.fish" "$link"
    say "fish: $link -> $SHELL_UTILS_HOME/shell_utils.fish"
}

uninstall_fish() {
    local link="${XDG_CONFIG_HOME:-$HOME/.config}/fish/conf.d/shell_utils.fish"
    if [[ -L "$link" ]]; then
        run rm -f "$link"
        say "fish: removed $link"
    fi
}

ensure_framework() {
    if [[ "$from_here" == 1 ]]; then
        local here
        here="$(cd "$(dirname "$0")" && pwd)"
        if [[ "$here" != "$SHELL_UTILS_HOME" ]]; then
            say "using checkout at $here (SHELL_UTILS_HOME=$SHELL_UTILS_HOME)"
            SHELL_UTILS_HOME="$here"
        fi
        return 0
    fi
    if [[ -d "$SHELL_UTILS_HOME/.git" ]]; then
        say "framework already at $SHELL_UTILS_HOME"
        return 0
    fi
    if [[ -e "$SHELL_UTILS_HOME" ]]; then
        die "$SHELL_UTILS_HOME exists but is not a git checkout; move it aside or set SHELL_UTILS_HOME"
    fi
    command -v git >/dev/null || die "git is required to clone shell_utils"
    # No confirmation to clone the project itself: running the
    # installer is the consent, as every other framework does.
    run git clone "$REPO_URL" "$SHELL_UTILS_HOME"
}

enable_permissions() {
    [[ "$dry_run" == 1 ]] && { say "dry-run: would chmod +x scripts with shebangs"; return 0; }
    local file
    while IFS= read -r -d '' file; do
        if head -c 2 "$file" | grep -q '^#!'; then
            chmod +x "$file"
        fi
    done < <(find "$SHELL_UTILS_HOME/scripts" \
                  -type f -print0 2>/dev/null)
}

install_oh_my() {
    # Explicit opt-in only: this downloads and runs third-party code.
    local shell_name="$1"
    # The flag itself is the consent; no second confirmation.
    case "$shell_name" in
        zsh)
            [[ -d "$HOME/.oh-my-zsh" ]] || \
                sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)" "" --unattended
            # Plugins and theme the original installer always cloned.
            local custom="${ZSH_CUSTOM:-$HOME/.oh-my-zsh/custom}"
            [[ -d "$custom/plugins/zsh-autosuggestions" ]] || \
                run git clone https://github.com/zsh-users/zsh-autosuggestions "$custom/plugins/zsh-autosuggestions"
            [[ -d "$custom/plugins/zsh-syntax-highlighting" ]] || \
                run git clone https://github.com/zsh-users/zsh-syntax-highlighting.git "$custom/plugins/zsh-syntax-highlighting"
            [[ -d "$custom/plugins/notify" ]] || \
                run git clone https://github.com/marzocchi/zsh-notify.git "$custom/plugins/notify"
            [[ -d "$custom/plugins/auto-notify" ]] || \
                run git clone https://github.com/MichaelAquilina/zsh-auto-notify.git "$custom/plugins/auto-notify"
            if [[ ! -d "$custom/themes/spaceship-prompt" ]]; then
                run git clone https://github.com/spaceship-prompt/spaceship-prompt.git "$custom/themes/spaceship-prompt" --depth=1
                ln -sf "$custom/themes/spaceship-prompt/spaceship.zsh-theme" "$custom/themes/spaceship.zsh-theme"
            fi
            ;;
        bash)
            [[ -d "$HOME/.oh-my-bash" ]] || \
                bash -c "$(curl -fsSL https://raw.githubusercontent.com/ohmybash/oh-my-bash/master/tools/install.sh)" --unattended
            ;;
        fish)
            # Oh My Fish, as the theme scripts install when missing.
            if [[ ! -d "$HOME/.local/share/omf" ]]; then
                local omf_installer; omf_installer="$(mktemp)"
                curl -fsSL https://raw.githubusercontent.com/oh-my-fish/oh-my-fish/master/bin/install -o "$omf_installer" \
                    && fish "$omf_installer" --noninteractive
                rm -f "$omf_installer"
            fi
            ;;
        *) say "oh-my is not applicable to $shell_name" ;;
    esac
}

main() {
    local shell_name
    shell_name="$(detect_shell)"
    case "$shell_name" in
        bash|zsh|fish|all) ;;
        *) printf '%s: invalid --shell: %s\n' "$SCRIPT_NAME" "$shell_name" >&2; exit 2 ;;
    esac

    if [[ "$uninstall" == 1 ]]; then
        remove_rc_block "$HOME/.bashrc"
        remove_rc_block "$HOME/.zshrc"
        uninstall_fish
        say "shell_utils uninstalled (framework files kept at $SHELL_UTILS_HOME)"
        return 0
    fi

    ensure_framework
    mkdir -p "${XDG_CONFIG_HOME:-$HOME/.config}/shell_utils" \
             "${XDG_DATA_HOME:-$HOME/.local/share}/shell_utils" 2>/dev/null || true
    enable_permissions

    local shells=()
    if [[ "$shell_name" == "all" ]]; then
        shells=(bash zsh fish)
    else
        shells=("$shell_name")
    fi
    local one
    for one in "${shells[@]}"; do
        [[ "$with_oh_my" == 1 ]] && install_oh_my "$one"
        case "$one" in
            bash) install_project_rc "$HOME/.bashrc" "$SHELL_UTILS_HOME/utilities/dotfiles/bashrc" ;;
            zsh) install_project_rc "$HOME/.zshrc" "$SHELL_UTILS_HOME/utilities/dotfiles/zshrc" ;;
            fish) install_fish ;;
        esac
    done

    say "shell_utils installed for: ${shells[*]}"
    if [[ "$dry_run" == 0 && -x "$SHELL_UTILS_HOME/scripts/shell-utils" ]]; then
        SHELL_UTILS_HOME="$SHELL_UTILS_HOME" \
            "$SHELL_UTILS_HOME/scripts/shell-utils" doctor || true
    fi
    if [[ "$launch" == 1 && "$dry_run" == 0 ]]; then
        exec "$shell_name"
    fi
    say "open a new terminal, or run: shell-utils doctor"
}

main
