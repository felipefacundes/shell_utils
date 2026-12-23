# shellcheck shell=bash
alias permissions='helps permissions'
alias default_user='helps default_user'
alias my_user_default='default_user'
alias user_default='default_user'

if [[ "$(uname -s)" == Linux ]]; then
    alias grep='grep --color=auto'
    alias ls='ls --color=auto'
fi

# clear keeps its system meaning; the art variant is clear_art.
alias clear_art='~/.shell_utils/scripts/utils/ascii-theme-select; echo'
alias c='clear'

alias clear_wine_shortcuts="rm -rf ~/.local/share/applications/*wine*"
alias wine_clear_shortcuts='clear_wine_shortcuts'
alias remove_wine_desktop_shortcuts="clear_wine_shortcuts"
alias limpa_atalhos_do_wine="clear_wine_shortcuts"
