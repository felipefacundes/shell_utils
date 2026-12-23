# Alt+H interactive history search widget for Zsh using fzf
# Requires fzf: https://github.com/junegunn/fzf
# Add to ~/.zshrc:
#   source /path/to/this/file
#   bindkey '^[h' __history_fzf_widget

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

    # Build list from the history array (most recent first, deduplicated)
    # $history holds raw commands without event numbers or timestamps
    local selected
    selected=$(print -rl -- "${(@Oa)history}" \
        | awk '!seen[$0]++' \
        | fzf --height=40% --reverse --prompt='History> ' \
              --bind='ctrl-r:toggle-sort' \
              --header='Enter: insert | Ctrl-R: sort | Esc: cancel')

    # Abort if nothing was selected
    if [[ -z "$selected" ]]; then
        return 0
    fi

    # Place the selected command into the current input line
    LBUFFER="$selected"
}

zle -N __history_fzf_widget
