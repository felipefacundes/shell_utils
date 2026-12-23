# shellcheck shell=bash
# shell.sh — who is running us, without forking ps/awk at every startup.
if [[ -n "${ZSH_VERSION:-}" ]]; then
    shell_current="zsh"
elif [[ -n "${BASH_VERSION:-}" ]]; then
    shell_current="bash"
else
    shell_current="unknown"
fi
shell_default="${SHELL:-}"
export shell_current shell_default
