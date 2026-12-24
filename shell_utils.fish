# shell_utils.fish — framework loader for Fish (>= 3.1).
#
# Installed as ~/.config/fish/conf.d/shell_utils.fish (symlink) or sourced
# manually. conf.d files must NEVER call `exit`: that kills the whole
# fish process, including scp/sftp sessions. This loader only `return`s.
#
# The updater runs at startup and gates itself by its config file
# (~/.config/shell_utils/shell_utils_update.conf, auto-created enabled;
# SHELL_UTILS_AUTO_UPDATE=0 there disables it). Tools managing their
# own config files are called unconditionally and decide themselves.
#   set -gx SHELL_UTILS_PROFILE minimal   # priority+variables only
#   set -gx SHELL_UTILS_DEBUG 1           # per-module load report
#   set -gx SHELL_UTILS_QUIET 1           # silence load warnings
# License: GPLv3 · Credits: Felipe Facundes

status is-interactive; or return 0

set -q SHELL_UTILS_HOME; or set -gx SHELL_UTILS_HOME $HOME/.shell_utils
set -gx SHELL_UTILS_VERSION 2.0.0

if not test -d "$SHELL_UTILS_HOME"
    printf 'shell_utils: %s not found. Install with install.sh first.\n' \
        "$SHELL_UTILS_HOME" >&2
    return 1
end

set -l user_home $HOME/.local/share/shell_utils
if set -q XDG_DATA_HOME; and test -n "$XDG_DATA_HOME"
    set user_home $XDG_DATA_HOME/shell_utils
end
set -l config_home $HOME/.config/shell_utils
if set -q XDG_CONFIG_HOME; and test -n "$XDG_CONFIG_HOME"
    set config_home $XDG_CONFIG_HOME/shell_utils
end

set -l load_error 'Warning: error loading module: %s'
switch (string lower -- "$LANG")
    case 'pt_*'
        set load_error 'Aviso: erro ao carregar o módulo: %s'
    case 'es_*'
        set load_error 'Advertencia: error al cargar el módulo: %s'
end

if test -d $HOME/.shell_utils_configs; and not set -q SHELL_UTILS_QUIET
    printf 'shell_utils: legacy config at ~/.shell_utils_configs; move it to %s when convenient.\n' \
        "$config_home" >&2
end

mkdir -p "$config_home" 2>/dev/null
for dir in priority variables functions aliases scripts/helps/markdowns scripts/utils
    mkdir -p "$user_home/$dir" 2>/dev/null
end

# Append (never prepend): system commands win name collisions.
# fish_add_path is idempotent, so reloading never grows PATH.
fish_add_path --append "$SHELL_UTILS_HOME/scripts" "$SHELL_UTILS_HOME/scripts/utils"

function __shell_utils_load_dir --argument-names dir load_error
    test -d "$dir"; or return 0
    for file in (command find "$dir" -type f -name '*.fish' 2>/dev/null | LC_ALL=C command sort)
        if set -q SHELL_UTILS_DEBUG
            printf 'shell_utils: loading %s\n' (string replace "$SHELL_UTILS_HOME/" '' -- "$file") >&2
        end
        if not source "$file"
            if not set -q SHELL_UTILS_QUIET
                printf "$load_error\n" "$file" >&2
            end
        end
    end
end

set -l categories priority variables functions aliases
if test "$SHELL_UTILS_PROFILE" = minimal
    set categories priority variables
end

for category in $categories
    __shell_utils_load_dir "$SHELL_UTILS_HOME/$category" "$load_error"
    __shell_utils_load_dir "$user_home/$category" "$load_error"
end
functions -e __shell_utils_load_dir

# Framework tools that manage their own configuration files under
# ~/.config/shell_utils/ are called unconditionally: each script
# reads its own config and decides whether to act. Inventing loader
# environment gates for them silently disabled working tools.
"$SHELL_UTILS_HOME/scripts/utils/shell-history-security"; or true
"$SHELL_UTILS_HOME/scripts/utils/ascii-theme-select"; or true
"$SHELL_UTILS_HOME/scripts/utils/shell-utils-update"; or true
if set -q TERMUX_VERSION; and test -d /sdcard
    cd /sdcard; or true
end
