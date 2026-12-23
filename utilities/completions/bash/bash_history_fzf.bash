# Alt+H interactive history search widget using fzf
# Requires fzf: https://github.com/junegunn/fzf
# Add to ~/.bashrc:
#   source /path/to/this/file
#   bind -x '"\eh": __history_fzf_widget'

__history_fzf_widget() {
    # Check if fzf is installed
    if ! command -v fzf >/dev/null 2>&1; then
        echo "fzf is not installed. Please install it:"
        echo "  Debian/Ubuntu: sudo apt install fzf"
        echo "  Fedora:        sudo dnf install fzf"
        echo "  Arch:          sudo pacman -S fzf"
        echo "  macOS:         brew install fzf"
        return 1
    fi

    # Select a command from history using fzf
    local selected
    selected=$(HISTTIMEFORMAT='' history \
        | sed 's/^[[:space:]]*[0-9]*[[:space:]]*//' \
        | tac \
        | awk '!seen[$0]++' \
        | fzf --height=40% --reverse --prompt='History> ' \
              --bind='ctrl-r:toggle-sort' \
              --header='Enter: run | Ctrl-R: sort | Esc: cancel')

    # Abort if nothing was selected
    if [ -z "$selected" ]; then
        return 0
    fi

    # Place the selected command into the current input line
    READLINE_LINE="$selected"
    READLINE_POINT=${#READLINE_LINE}
}
