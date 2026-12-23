# shellcheck shell=bash
# Pick an alias with fzf and run it. (The old two-liner returned 1 in
# bash because the zsh test was the last command, so the loader
# reported this module as broken.)
if [[ -n ${BASH_VERSION:-} ]]; then
    alias aliases='eval $(compgen -a | fzf)'
elif [[ -n ${ZSH_VERSION:-} ]]; then
    alias aliases='eval $(print -l ${(k)aliases} | fzf)'
fi
