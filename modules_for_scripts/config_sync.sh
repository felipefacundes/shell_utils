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

case "${LC_ALL:-${LC_MESSAGES:-${LANG:-en}}}" in
    pt*) _CONFIG_SYNC_LANG="pt" ;;
    es*) _CONFIG_SYNC_LANG="es" ;;
    *)   _CONFIG_SYNC_LANG="en" ;;
esac
declare -A _CONFIG_SYNC_MESSAGES=(
    [en.usage]="Usage: %s-config [--yes] [--dry-run]\n"
    [pt.usage]="Uso: %s-config [--yes] [--dry-run]\n"
    [es.usage]="Uso: %s-config [--yes] [--dry-run]\n"
    [en.unknown]="%s-config: unknown option: %s\n"
    [pt.unknown]="%s-config: opção desconhecida: %s\n"
    [es.unknown]="%s-config: opción desconocida: %s\n"
    [en.no_source]="Error: source not found at %s\n"
    [pt.no_source]="Erro: origem não encontrada em %s\n"
    [es.no_source]="Error: origen no encontrado en %s\n"
    [en.identical]="Already identical. Nothing to do.\n"
    [pt.identical]="Os arquivos são idênticos. Nenhuma ação necessária.\n"
    [es.identical]="Ya son idénticos. Nada que hacer.\n"
    [en.dry_run]="dry-run: %s would be replaced by %s\n"
    [pt.dry_run]="dry-run: %s seria substituído por %s\n"
    [es.dry_run]="dry-run: %s sería reemplazado por %s\n"
    [en.confirm]="%s config exists and differs. Replace it (with backup)? (y/n): "
    [pt.confirm]="A configuração de %s já existe e é diferente. Substituir (com backup)? (y/n): "
    [es.confirm]="La configuración de %s ya existe y es diferente. ¿Reemplazarla (con backup)? (y/n): "
    [en.no_changes]="No changes were made.\n"
    [pt.no_changes]="Nenhuma alteração foi feita.\n"
    [es.no_changes]="No se hicieron cambios.\n"
    [en.backup]="Backup saved to %s\n"
    [pt.backup]="Backup em %s\n"
    [es.backup]="Backup guardado en %s\n"
    [en.installed]="%s configuration installed at %s\n"
    [pt.installed]="Configuração de %s instalada em %s\n"
    [es.installed]="Configuración de %s instalada en %s\n"
)
_config_sync_msg() { local key="$1"; shift; printf "${_CONFIG_SYNC_MESSAGES[$_CONFIG_SYNC_LANG.$key]:-${_CONFIG_SYNC_MESSAGES[en.$key]}}" "$@"; }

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
                _config_sync_msg usage "$app"
                return 0 ;;
            *) _config_sync_msg unknown "$app" "$arg" >&2; return 2 ;;
        esac
    done

    if [[ ! -e "$src" ]]; then
_config_sync_msg no_source "$src" >&2
        return 1
    fi

    if [[ -e "$dst" ]] && [[ "$(_config_sync_checksum "$src")" == \
                               "$(_config_sync_checksum "$dst")" ]]; then
_config_sync_msg identical
        return 0
    fi

    if [[ "$dry_run" == 1 ]]; then
_config_sync_msg dry_run "$dst" "$src"
        if [[ -d "$src" && -d "$dst" ]]; then
            diff -rq "$src" "$dst" 2>/dev/null | head -n 50 || true
        elif [[ -f "$src" && -f "$dst" ]]; then
            diff -u "$dst" "$src" | head -n 50 || true
        fi
        return 0
    fi

    if [[ -e "$dst" && "$assume_yes" != 1 ]]; then
        local reply
        read -r -p "$(_config_sync_msg confirm "$app")" reply || return 1
        case "${reply,,}" in
            y|yes|s|sim|si|sí) ;;
            *) _config_sync_msg no_changes; return 0 ;;
        esac
    fi

    mkdir -p "$(dirname "$dst")" || return 1
    if [[ -e "$dst" ]]; then
        local backup
        backup="${dst}.bak-$(date +%Y%m%d%H%M%S)"
        cp -a "$dst" "$backup" || return 1
        _config_sync_msg backup "$backup"
        rm -rf "$dst"
    fi
    cp -a "$src" "$dst" || return 1
_config_sync_msg installed "$app" "$dst"
}
