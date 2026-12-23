# notifications.fish — optional beep/desktop notification after each command.
# Config: ~/.config/shell_utils/shell_utils_notifications.conf (BEEP=0|1,
# NOTIFY=0|1), parsed with a whitelist, never sourced. Same file as bash/zsh.
# License: GPLv3 · Credits: Felipe Facundes

set -g __shell_utils_notify_conf $HOME/.config/shell_utils/shell_utils_notifications.conf
if set -q XDG_CONFIG_HOME; and test -n "$XDG_CONFIG_HOME"
    set -g __shell_utils_notify_conf $XDG_CONFIG_HOME/shell_utils/shell_utils_notifications.conf
end
set -q BEEP; or set -gx BEEP 0
set -q NOTIFY; or set -gx NOTIFY 0

if not test -f $__shell_utils_notify_conf
    mkdir -p (dirname $__shell_utils_notify_conf) 2>/dev/null
    printf '# shell_utils notifications\nBEEP=0\nNOTIFY=0\n' > $__shell_utils_notify_conf 2>/dev/null
end
if test -f $__shell_utils_notify_conf
    for line in (cat $__shell_utils_notify_conf)
        set -l parts (string split -m 1 '=' -- $line)
        if test (count $parts) -eq 2
            switch $parts[1]
                case BEEP
                    contains -- $parts[2] 0 1; and set -gx BEEP $parts[2]
                case NOTIFY
                    contains -- $parts[2] 0 1; and set -gx NOTIFY $parts[2]
            end
        end
    end
end

function beep_sound --description 'Play beep sound silently'
    set -q SHELL_UTILS_HOME; or set -gx SHELL_UTILS_HOME $HOME/.shell_utils
    $SHELL_UTILS_HOME/scripts/beep-sound -d >/dev/null 2>&1 &
end

# Named handler, not fish_postexec itself: never clobber the user's own.
function __shell_utils_notify_hook --on-event fish_postexec
    set -l exit_status $status
    if test "$BEEP" = 1
        beep_sound
    end
    if test "$NOTIFY" = 1; and command -v notify-send >/dev/null 2>&1
        notify-send "Command finished" "Status: $exit_status"
    end
end

function __shell_utils_notify_set --argument-names key value persist
    set -gx $key $value
    if test "$persist" = 1
        mkdir -p (dirname $__shell_utils_notify_conf) 2>/dev/null
        set -l tmp (mktemp)
        if test -f $__shell_utils_notify_conf
            grep -v "^$key=" $__shell_utils_notify_conf > $tmp; or true
        end
        echo "$key=$value" >> $tmp
        mv $tmp $__shell_utils_notify_conf
        echo "$key=$value (saved)"
    else
        echo "$key=$value (this session)"
    end
end

function beep_toggle
    test "$BEEP" = 1; and __shell_utils_notify_set BEEP 0 0; or __shell_utils_notify_set BEEP 1 0
end
function notify_toggle
    test "$NOTIFY" = 1; and __shell_utils_notify_set NOTIFY 0 0; or __shell_utils_notify_set NOTIFY 1 0
end
function enable_beep;    __shell_utils_notify_set BEEP 1 1; end
function disable_beep;   __shell_utils_notify_set BEEP 0 1; end
function enable_notify;  __shell_utils_notify_set NOTIFY 1 1; end
function disable_notify; __shell_utils_notify_set NOTIFY 0 1; end
