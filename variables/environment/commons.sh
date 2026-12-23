# shellcheck shell=bash
# commons.sh — environment defaults. Idempotent: sourcing ten times
# produces the same environment as sourcing once, and values the user
# already set are never overwritten.

# Only default DISPLAY on a local graphical session that has none;
# forcing :0 breaks Wayland, SSH, Termux and multi-seat setups.
if [[ -z "${DISPLAY:-}" && -z "${SSH_CONNECTION:-}" \
      && -n "${XDG_SESSION_TYPE:-}" && "${XDG_SESSION_TYPE}" != "tty" ]]; then
    export DISPLAY=":0"
fi
export __NV_PRIME_RENDER_OFFLOAD="${__NV_PRIME_RENDER_OFFLOAD:-0}"
export vblank_mode="${vblank_mode:-0}"
export __GL_SYNC_TO_VBLANK="${__GL_SYNC_TO_VBLANK:-0}"

export PYENV_ROOT="${PYENV_ROOT:-$HOME/.pyenv}"
SHELL_UTILS="${SHELL_UTILS_HOME:-$HOME/.shell_utils}"
export SHELL_UTILS
SHELL_UTILS_USERS="${XDG_DATA_HOME:-$HOME/.local/share}/shell_utils"
export SHELL_UTILS_USERS

# PATH: append each directory at most once. scripts/faqs is
# deliberately NOT on PATH: it contains files named find/curl/dd/ssh
# that would shadow system commands (and once hung the fish loader). The old version embedded
# $PATH three times in one assignment, multiplying PATH on every reload.
_shell_utils_path_add() {
    case ":$PATH:" in
        *":$1:"*) ;;
        *) PATH="${PATH:+$PATH:}$1" ;;
    esac
}
for _shell_utils_dir in \
    "$HOME/.local/bin" "$HOME/.local/scripts" \
    "$SHELL_UTILS/bin" "$SHELL_UTILS/scripts" \
    "$SHELL_UTILS_USERS/scripts" "$SHELL_UTILS/scripts/utils" "$SHELL_UTILS_USERS/scripts/utils" \
    "$SHELL_UTILS/scripts/Freds_img" \
    "$HOME/.local/share/gem/ruby/3.0.0/bin" \
    "$PYENV_ROOT/bin" "$HOME/.perl5/bin"; do
    _shell_utils_path_add "$_shell_utils_dir"
done
unset _shell_utils_dir
unset -f _shell_utils_path_add
export PATH

# Perl local::lib, preserving whatever the user already had.
case ":${PERL5LIB:-}:" in
    *":$HOME/.perl5/lib/perl5:"*) ;;
    *) PERL5LIB="$HOME/.perl5/lib/perl5${PERL5LIB:+:$PERL5LIB}" ;;
esac
export PERL5LIB
case ":${PERL_LOCAL_LIB_ROOT:-}:" in
    *":$HOME/.perl5:"*) ;;
    *) PERL_LOCAL_LIB_ROOT="$HOME/.perl5${PERL_LOCAL_LIB_ROOT:+:$PERL_LOCAL_LIB_ROOT}" ;;
esac
export PERL_LOCAL_LIB_ROOT
export PERL_MB_OPT="${PERL_MB_OPT:---install_base \"$HOME/.perl5\"}"
export PERL_MM_OPT="${PERL_MM_OPT:-INSTALL_BASE=$HOME/.perl5}"

# Favourite editor: first available wins, existing choice respected.
if [[ -z "${EDITOR:-}" ]]; then
    for _shell_utils_editor in nvim vim emacs nano; do
        if command -v "$_shell_utils_editor" >/dev/null 2>&1; then
            EDITOR="$_shell_utils_editor"
            break
        fi
    done
    unset _shell_utils_editor
    export EDITOR="${EDITOR:-vi}"
fi
export VISUAL="${VISUAL:-$EDITOR}"
