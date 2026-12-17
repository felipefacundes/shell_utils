zsh_history=~/.zsh_history
bash_history=~/.bash_history
shell_utils=~/.shell_utils
shell_utils_users=~/.local/share/shell_utils
shell_utils_configs=~/.config/shell_utils

# DEBUG log on/off
# exec 2>/tmp/shell_utils_debug

typeset -A MESSAGES

if [[ -n "$ZSH_VERSION" ]]; then

    lang_lc=${LANG:l}

    if [[ "$lang_lc" == pt_* ]]; then
        MESSAGES=(
            user_load_error "Aviso: Erro ao carregar o arquivo do usuário: %s"
            clone_error     "shell_utils: erro no clone — pulando carga"
        )
    elif [[ "$lang_lc" == es_* ]]; then
        MESSAGES=(
            user_load_error "Advertencia: Error al cargar el archivo del usuario: %s"
            clone_error     "shell_utils: error al clonar — omitiendo carga"
        )
    else
        MESSAGES=(
            user_load_error "Warning: Error loading user file: %s"
            clone_error     "shell_utils: clone error — skipping load"
        )
    fi

elif [[ -n "$BASH_VERSION" ]]; then

    # Check the system language and assign messages accordingly
    if [[ "${LANG,,}" == pt_* ]]; then
        MESSAGES=(
            ["user_load_error"]="Aviso: Erro ao carregar o arquivo do usuário: %s"
            ["clone_error"]="shell_utils: erro no clone — pulando carga"
        )
    elif [[ "${LANG,,}" == es_* ]]; then
        MESSAGES=(
            ["user_load_error"]="Advertencia: Error al cargar el archivo del usuario: %s"
            ["clone_error"]="shell_utils: error al clonar — omitiendo carga"
        )
    else
        MESSAGES=(
            ["user_load_error"]="Warning: Error loading user file: %s"
            ["clone_error"]="shell_utils: clone error — skipping load"
        )
    fi

else
    printf '%s\n' 'Supported only in Bash or Zsh.' >&2
    return 1 2>/dev/null || exit 1
fi

if [[ -n "$TERMUX_VERSION" ]]; then
    USER=$(id -un) || USER=$LOGNAME
    export USER
fi

# Path to your shell_utils installation.
clone_shell_utils() {
    if [[ -d "$shell_utils" ]]; then
        return 0
    fi
    if ! git clone --depth 1 https://github.com/felipefacundes/shell_utils "$shell_utils"; then
        printf '%s\n' "${MESSAGES[clone_error]}" >&2
        return 1
    fi
}

clone_shell_utils || { return 1 2>/dev/null || exit 1; }

# Backward compatibility: migrate legacy config directory
old_config="$HOME/.shell_utils_configs"
if [ -d "$old_config" ] && [ "$old_config" != "$shell_utils_configs" ]; then
    echo "Migrating legacy config from $old_config to $shell_utils_configs ..."

    # Ensure destination exists
    mkdir -p "$shell_utils_configs"

    # Copy everything, including hidden files, without overwriting existing ones
    if cp -an "$old_config"/. "$shell_utils_configs"/ 2>/dev/null; then
        # Update shell rc files that still reference the old path
        for rc in "$HOME/.bashrc" "$HOME/.zshrc" "$HOME/.profile" \
                  "$HOME/.config/fish/config.fish"; do
            if [ -f "$rc" ] && grep -q '\.shell_utils_configs' "$rc" 2>/dev/null; then
                cp -p "$rc" "$rc.bak.$(date +%Y%m%d%H%M%S)"
                sed -i 's|\.shell_utils_configs|.config/shell_utils|g' "$rc"
                echo "Updated $rc (backup saved)"
            fi
        done

        # Mark the old directory as migrated instead of deleting it
        mv "$old_config" "${old_config}.migrated"
        echo "Legacy config migrated. Old directory renamed to ${old_config}.migrated"
    else
        echo "Warning: failed to migrate legacy config; leaving $old_config untouched." >&2
    fi
fi

# Path to your shell_utils configs
if [ ! -d "$shell_utils_configs" ]; then
    mkdir -p "$shell_utils_configs"
fi

for d in priority variables functions aliases scripts/helps/markdowns scripts/utils; do
    [[ -d "$shell_utils_users/$d" ]] || mkdir -p "$shell_utils_users/$d"
done

# Loops through all .sh files in the source directory and its subdirectories
sourced() {
    local source_dir="${1:-}"
    [[ -n "$source_dir" ]] || return

    local output_file="${source_dir}.sh"
    local tmp; tmp=$(mktemp "${TMPDIR:-/tmp}/sourced.XXXXXX") || return

    [[ -d "$source_dir" ]] || { rm -f -- "$output_file" "$tmp"; return; }

    ( set +C; find "$source_dir" -type f -name '*.sh' -exec printf '. %q\n' {} + >| "$tmp" 2>>"${TMPDIR:-/tmp}/shell_utils_sourced.log" )

    if [[ -s "$tmp" ]]; then
        cmp -s "$tmp" "$output_file" || mv -f -- "$tmp" "$output_file" 2>>"${TMPDIR:-/tmp}/shell_utils_sourced.log"
    else
        rm -f -- "$output_file"
    fi
    rm -f -- "$tmp"
}

load_path() {
    local name="${1:-}"
    [[ -n "$name" ]] || return

    sourced "${shell_utils}/${name}"
    
    # shellcheck source=/dev/null
    if [[ -f "${shell_utils}/${name}.sh" ]]; then
        . "${shell_utils}/${name}.sh" || true
    fi

    [[ -d "${shell_utils_users}/${name}" ]] || mkdir -p "${shell_utils_users}/${name}"

    sourced "${shell_utils_users}/${name}"

    # shellcheck source=/dev/null
    if [[ -f "${shell_utils_users}/${name}.sh" ]]; then 
        . "${shell_utils_users}/${name}.sh" \
            || { printf '%s\n' "${MESSAGES[user_load_error]//%s/${name}.sh}" >&2; }
    fi
}

# Priority
# What should be started before
load_path priority
load_path variables
load_path functions
########################################
############### ALIASES ###############
# Example aliases:
# alias bashconfig="vim ~/.bashrc"
# alias zshconfig="vim ~/.zshrc"
load_path aliases

##### History
[[ -f "$zsh_history" ]] || touch "$zsh_history"
[[ -f "$bash_history" ]] || touch "$bash_history"

##### SECURITY
"$shell_utils/scripts/utils/shell-history-security" || true

if [[ "$-" == *i* ]]; then
    # Load ASCII Theme Art
    # ( "$shell_utils/scripts/utils/ascii-theme-select" & ) || true
    "$shell_utils/scripts/utils/ascii-theme-select" || true

    # SHELL_UTILS AUTO UPDATE
    "$shell_utils/scripts/utils/shell-utils-update" || true
fi

########################################
# NOTE: MESSAGES is unset before sourcing external scripts so each
# sourced script can define its own localized MESSAGES array without
# colliding with this one.
unset -f sourced load_path 2>/dev/null
unset shell_utils shell_utils_users shell_utils_configs lang_lc old_config MESSAGES 2>/dev/null
########################################

#shellcheck source=/dev/null
if [[ -n "$BASH_VERSION" ]]; then
	. ~/.shell_utils/utilities/sources/install-bash-smartcd || true
fi

if [[ -n "$TERMUX_VERSION" ]]; then
    if [[ -d /sdcard ]]; then
        cd /sdcard || true
    fi
fi