# shellcheck shell=bash
# config_sync.sh — shared engine for the *-config scripts.
#
# config_sync <app> <source> <destination> [--yes] [--dry-run]
#
# Installs the framework's dotfiles for <app> into <destination>:
#   * identical trees (paths, modes, symlink targets AND contents —
#     the old checksum hashed contents only, so renames were invisible)
#     are reported and left alone;
#   * a differing destination is backed up to <destination>.bak-<ts>
#     before being replaced (the old cp -rf merged, so files removed
#     from the base lived forever in the destination);
#   * --dry-run shows what differs and changes nothing;
#   * confirmation accepts y/yes/s/sim; EOF means no.
# License: GPLv3 · Credits: Felipe Facundes

_config_sync_checksum() {
    local target="$1"
    if [[ -f "$target" ]]; then
        sha256sum "$target" | awk '{print $1}'
        return
    fi
    (
        cd "$target" || exit 1
        find . -printf '%y %m %p %l\n' | LC_ALL=C sort
        find . -type f -exec sha256sum {} + | LC_ALL=C sort -k 2
    ) | sha256sum | awk '{print $1}'
}

config_sync() {
    local app="$1" src="$2" dst="$3"
    shift 3
    local assume_yes=0 dry_run=0 arg
    for arg in "$@"; do
        case "$arg" in
            --yes|-y) assume_yes=1 ;;
            --dry-run) dry_run=1 ;;
            -h|--help)
                printf 'Usage: %s-config [--yes] [--dry-run]\n' "$app"
                return 0 ;;
            *) printf '%s-config: unknown option: %s\n' "$app" "$arg" >&2; return 2 ;;
        esac
    done

    local pt=0
    [[ "${LANG:-}" == pt_* ]] && pt=1
    _config_sync_msg() { if [[ "$pt" == 1 ]]; then printf '%s\n' "$1"; else printf '%s\n' "$2"; fi; }

    if [[ ! -e "$src" ]]; then
        _config_sync_msg "Erro: origem não encontrada em $src" \
             "Error: source not found at $src" >&2
        return 1
    fi

    if [[ -e "$dst" ]] && [[ "$(_config_sync_checksum "$src")" == \
                               "$(_config_sync_checksum "$dst")" ]]; then
        _config_sync_msg "Os arquivos são idênticos. Nenhuma ação necessária." \
             "Already identical. Nothing to do."
        return 0
    fi

    if [[ "$dry_run" == 1 ]]; then
        _config_sync_msg "dry-run: $dst seria substituído por $src" \
             "dry-run: $dst would be replaced by $src"
        if [[ -d "$src" && -d "$dst" ]]; then
            diff -rq "$src" "$dst" 2>/dev/null | head -n 50 || true
        elif [[ -f "$src" && -f "$dst" ]]; then
            diff -u "$dst" "$src" | head -n 50 || true
        fi
        return 0
    fi

    if [[ -e "$dst" && "$assume_yes" != 1 ]]; then
        local reply
        if [[ "$pt" == 1 ]]; then
            read -r -p "A configuração de $app já existe e é diferente. Substituir (com backup)? (y/n): " reply || return 1
        else
            read -r -p "$app config exists and differs. Replace it (with backup)? (y/n): " reply || return 1
        fi
        case "${reply,,}" in
            y|yes|s|sim) ;;
            *) _config_sync_msg "Nenhuma alteração foi feita." "No changes were made."; return 0 ;;
        esac
    fi

    mkdir -p "$(dirname "$dst")" || return 1
    if [[ -e "$dst" ]]; then
        local backup
        backup="${dst}.bak-$(date +%Y%m%d%H%M%S)"
        cp -a "$dst" "$backup" || return 1
        _config_sync_msg "Backup em $backup" "Backup saved to $backup"
        rm -rf "$dst"
    fi
    cp -a "$src" "$dst" || return 1
    _msg "Configuração de $app instalada em $dst" \
         "$app configuration installed at $dst"
}
