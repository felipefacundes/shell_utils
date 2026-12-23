# commons.fish — environment defaults. Idempotent, and values the user
# already set are never overwritten.

if not set -q DISPLAY; and not set -q SSH_CONNECTION
    if set -q XDG_SESSION_TYPE; and test "$XDG_SESSION_TYPE" != tty
        set -gx DISPLAY :0
    end
end
set -q __NV_PRIME_RENDER_OFFLOAD; or set -gx __NV_PRIME_RENDER_OFFLOAD 0
set -q vblank_mode; or set -gx vblank_mode 0
set -q __GL_SYNC_TO_VBLANK; or set -gx __GL_SYNC_TO_VBLANK 0

set -q PYENV_ROOT; or set -gx PYENV_ROOT $HOME/.pyenv
set -q SHELL_UTILS_HOME; or set -gx SHELL_UTILS_HOME $HOME/.shell_utils
set -gx SHELL_UTILS $SHELL_UTILS_HOME
set -gx SHELL_UTILS_USERS $HOME/.local/share/shell_utils
if set -q XDG_DATA_HOME; and test -n "$XDG_DATA_HOME"
    set -gx SHELL_UTILS_USERS $XDG_DATA_HOME/shell_utils
end

# NOTE: scripts/faqs is deliberately NOT on PATH: it contains
# files named find/curl/dd/ssh that would shadow system commands.
# fish_add_path is idempotent: reloading never grows PATH.
fish_add_path --append $HOME/.local/bin $HOME/.local/scripts \
    $SHELL_UTILS/bin $SHELL_UTILS/scripts $SHELL_UTILS_USERS/scripts \
    $SHELL_UTILS/scripts/utils \
    $SHELL_UTILS_USERS/scripts/utils $SHELL_UTILS/scripts/Freds_img \
    $HOME/.local/share/gem/ruby/3.0.0/bin $PYENV_ROOT/bin $HOME/.perl5/bin

# Perl local::lib, preserving the user's existing value exactly once.
if not string match -q "*:$HOME/.perl5/lib/perl5:*" -- ":$PERL5LIB:"
    if test -n "$PERL5LIB"
        set -gx PERL5LIB "$HOME/.perl5/lib/perl5:$PERL5LIB"
    else
        set -gx PERL5LIB "$HOME/.perl5/lib/perl5"
    end
end
if not string match -q "*:$HOME/.perl5:*" -- ":$PERL_LOCAL_LIB_ROOT:"
    if test -n "$PERL_LOCAL_LIB_ROOT"
        set -gx PERL_LOCAL_LIB_ROOT "$HOME/.perl5:$PERL_LOCAL_LIB_ROOT"
    else
        set -gx PERL_LOCAL_LIB_ROOT "$HOME/.perl5"
    end
end
set -q PERL_MB_OPT; or set -gx PERL_MB_OPT "--install_base \"$HOME/.perl5\""
set -q PERL_MM_OPT; or set -gx PERL_MM_OPT "INSTALL_BASE=$HOME/.perl5"

# Favourite editor: first available wins, existing choice respected.
# (The old version piped $EDITOR into `string length -q`, consuming it
# and exporting an empty EDITOR.)
if not set -q EDITOR; or test -z "$EDITOR"
    for editor in nvim vim emacs nano
        if command -v $editor >/dev/null 2>&1
            set -gx EDITOR $editor
            break
        end
    end
    set -q EDITOR; or set -gx EDITOR vi
end
set -q VISUAL; or set -gx VISUAL $EDITOR

true
