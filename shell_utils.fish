# shell_utils.fish — Fish port of the shell_utils framework loader
# Compatible with Fish 3.1+

# If not an interactive shell, do nothing.
# This prevents errors with scp and sftp.
status --is-interactive; or exit

set -g zsh_history ~/.zsh_history
set -g bash_history ~/.bash_history
set -g shell_utils ~/.shell_utils
set -g shell_utils_users ~/.local/share/shell_utils
set -g shell_utils_configs ~/.config/shell_utils

# DEBUG log on/off
# exec 2>/tmp/shell_utils_debug

# ---------------------------------------------------------------------------
# Localized messages
# Fish has no associative arrays; use global vars MESSAGES_<key>.
# ---------------------------------------------------------------------------
set -g lang_lc (string lower -- "$LANG")

if string match -q 'pt_*' -- "$lang_lc"
    set -g MESSAGES_user_load_error "Aviso: Erro ao carregar o arquivo do usuário: %s"
    set -g MESSAGES_clone_error     "shell_utils: erro no clone — pulando carga"
else if string match -q 'es_*' -- "$lang_lc"
    set -g MESSAGES_user_load_error "Advertencia: Error al cargar el archivo del usuario: %s"
    set -g MESSAGES_clone_error     "shell_utils: error al clonar — omitiendo carga"
else
    set -g MESSAGES_user_load_error "Warning: Error loading user file: %s"
    set -g MESSAGES_clone_error     "shell_utils: clone error — skipping load"
end

# ---------------------------------------------------------------------------
# Termux: ensure USER is set
# ---------------------------------------------------------------------------
if test -n "$TERMUX_VERSION"
    set -l u (id -un) ; or set u $LOGNAME
    set -gx USER $u
end

# ---------------------------------------------------------------------------
# Path to your shell_utils installation.
# ---------------------------------------------------------------------------
function clone_shell_utils
    if test -d "$shell_utils"
        return 0
    end
    if not git clone --depth 1 https://github.com/felipefacundes/shell_utils "$shell_utils"
        printf '%s\n' "$MESSAGES_clone_error" >&2
        return 1
    end
end

clone_shell_utils ; or exit 1

# ---------------------------------------------------------------------------
# Backward compatibility: migrate legacy config directory
# ---------------------------------------------------------------------------
set -l old_config "$HOME/.shell_utils_configs"
if test -d "$old_config"; and test "$old_config" != "$shell_utils_configs"
    echo "Migrating legacy config from $old_config to $shell_utils_configs ..."

    # Ensure destination exists
    mkdir -p "$shell_utils_configs"

    # Copy everything, including hidden files, without overwriting existing ones
    if cp -an "$old_config"/. "$shell_utils_configs"/ 2>/dev/null
        # Update shell rc files that still reference the old path
        for rc in "$HOME/.bashrc" "$HOME/.zshrc" "$HOME/.profile" \
                  "$HOME/.config/fish/config.fish"
            if test -f "$rc"; and grep -q '\.shell_utils_configs' "$rc" 2>/dev/null
                cp -p "$rc" "$rc.bak."(date +%Y%m%d%H%M%S)
                sed -i 's|\.shell_utils_configs|.config/shell_utils|g' "$rc"
                echo "Updated $rc (backup saved)"
            end
        end

        # Mark the old directory as migrated instead of deleting it
        mv "$old_config" "$old_config.migrated"
        echo "Legacy config migrated. Old directory renamed to $old_config.migrated"
    else
        echo "Warning: failed to migrate legacy config; leaving $old_config untouched." >&2
    end
end

# ---------------------------------------------------------------------------
# Path to your shell_utils configs
# ---------------------------------------------------------------------------
if not test -d "$shell_utils_configs"
    mkdir -p "$shell_utils_configs"
end

for d in priority variables functions aliases scripts/helps/markdowns scripts/utils
    if not test -d "$shell_utils_users/$d"
        mkdir -p "$shell_utils_users/$d"
    end
end

# ---------------------------------------------------------------------------
# sourced: generate a .fish file with source lines for all .fish under source_dir
# Uses mktemp + cmp + mv (atomic) like the sh version.
# ---------------------------------------------------------------------------
function sourced
    set -l source_dir $argv[1]
    if test -z "$source_dir"
        return
    end

    # Fallback for TMPDIR (Termux sets it; desktop Linux may not)
    set -q TMPDIR; and test -n "$TMPDIR"; or set -l TMPDIR /tmp

    set -l output_file "$source_dir.fish"
    set -l tmp (mktemp "$TMPDIR/sourced.XXXXXX") ; or return

    if not test -d "$source_dir"
        rm -f -- "$output_file" "$tmp"
        return
    end

    # Generate "source <escaped path>" lines for every .fish file
    for f in (find "$source_dir" -type f -name '*.fish' 2>/dev/null)
        printf 'source %s\n' (string escape -- $f)
    end > "$tmp" 2>>"$TMPDIR/shell_utils_sourced.log"

    if test -s "$tmp"
        if not cmp -s "$tmp" "$output_file"
            mv -f -- "$tmp" "$output_file" 2>>"$TMPDIR/shell_utils_sourced.log"
        end
    else
        rm -f -- "$output_file"
    end
    rm -f -- "$tmp"
end

# ---------------------------------------------------------------------------
# load_path: source a directory's generated .fish plus user overrides
# ---------------------------------------------------------------------------
function load_path
    set -l name $argv[1]
    if test -z "$name"
        return
    end

    sourced "$shell_utils/$name"

    if test -f "$shell_utils/$name.fish"
        source "$shell_utils/$name.fish" ; or true
    end

    if not test -d "$shell_utils_users/$name"
        mkdir -p "$shell_utils_users/$name"
    end

    sourced "$shell_utils_users/$name"

    if test -f "$shell_utils_users/$name.fish"
        if not source "$shell_utils_users/$name.fish"
            printf '%s\n' (string replace '%s' -- "$name.fish" -- "$MESSAGES_user_load_error") >&2
        end
    end
end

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

########################################
### USER SCRIPTS / HELPS / MARKDOWNS ###
if not test -d "$shell_utils_users/scripts/helps/markdowns"
    mkdir -p "$shell_utils_users/scripts/helps/markdowns"
end

if not test -d "$shell_utils_users/scripts/utils"
    mkdir -p "$shell_utils_users/scripts/utils"
end

##### History
if not test -f "$zsh_history"
    touch "$zsh_history"
end
if not test -f "$bash_history"
    touch "$bash_history"
end
if not test -f ~/.local/share/fish/fish_history
    touch ~/.local/share/fish/fish_history
end

##### SECURITY
# Fish-specific history sanitization (kept from the old fish version)
sed -i 's#cmd: rm #cmd: rm_locked #g' ~/.local/share/fish/fish_history
sed -i 's#cmd: sudo rm #cmd: rm_locked #g' ~/.local/share/fish/fish_history
sed -i 's#cmd: doas rm #cmd: rm_locked #g' ~/.local/share/fish/fish_history
sed -i 's#cmd: mv #cmd: mv_locked #g' ~/.local/share/fish/fish_history
sed -i 's#cmd: sudo mv #cmd: mv_locked #g' ~/.local/share/fish/fish_history
sed -i 's#cmd: doas mv #cmd: mv_locked #g' ~/.local/share/fish/fish_history
sed -i 's|/dev/sd[abcdefghij][123456789]|/dev/sdX|g' ~/.local/share/fish/fish_history
sed -i 's|/dev/sd[abcdefghij]|/dev/sdX|g' ~/.local/share/fish/fish_history

# Also run the framework's security script (like the sh version)
"$shell_utils/scripts/utils/shell-history-security" ; or true

if status is-interactive
    # Load ASCII Theme Art
    "$shell_utils/scripts/utils/ascii-theme-select" ; or true

    # SHELL_UTILS AUTO UPDATE
    "$shell_utils/scripts/utils/shell-utils-update" ; or true
end

########################################
# NOTE: MESSAGES is unset before sourcing external scripts so each
# sourced script can define its own localized MESSAGES array without
# colliding with this one.
functions -e sourced load_path clone_shell_utils 2>/dev/null
set -e shell_utils shell_utils_users shell_utils_configs lang_lc old_config \
       MESSAGES_user_load_error MESSAGES_clone_error 2>/dev/null
########################################

# Fish-specific keybinding (kept from the old fish version)
bind \ex 'commands; commandline -f execute'

if test -n "$TERMUX_VERSION"
    if test -d /sdcard
        cd /sdcard ; or true
    end
end