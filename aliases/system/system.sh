# shellcheck shell=bash
######################################
############### System ###############
alias update-grub='sudo mkinitcpio -P && sudo grub-mkconfig -o /boot/grub/grub.cfg'
# reboot/shutdown/poweroff keep their system meaning; the wait-for-pacman
# variants live under *_wait names (see docs/MIGRATION.md).
alias reboot_wait='~/.shell_utils/scripts/shutdown-wait-pacman -r'
alias shutdown_wait="~/.shell_utils/scripts/shutdown-wait-pacman -p"
alias desligar="shutdown_wait"
alias des="shutdown_wait"
alias poweroff_wait="shutdown_wait"
alias killX='setxkbmap -option "terminate:ctrl_alt_bksp"; xdotool key ctrl+alt+BackSpace'
#alias all_kill="pkill -9 -u $USER"
alias all_kill="killX"
alias kill_all="all_kill"
alias death_all="all_kill"
alias matar_tudo="all_kill"
alias my_current_terminal_is='helps my_current_terminal_is'
alias my_terminal_is='my_current_terminal_is'
alias current_terminal_is='my_current_terminal_is'
alias b='cd ~/.local/bin'
alias bi='b'
alias bin='b'
alias del='echo "Use: rm"'
alias s='sudo'
alias sS='screen -S'
alias sr='screen -r'
alias sls='screen -ls'
alias suspend_log='cat /tmp/suspend_if_inert.log'
alias suspend_if_inert_log='suspend_log'

alias clipboard='clip' #for https://getclipboard.app Use: cb command
alias clipcopy='clip'
alias pbcopy='clip'
alias copy='clip'

alias gpu-list='list-gpu'
alias INTEL='~/.shell_utils/scripts/faqs/intel-modesetting'
alias NVIDIA='~/.shell_utils/scripts/faqs/nvidia-modesetting'
alias kl='echo keyboard layout...'
alias keyboard_layout='kl'
alias diff="diff --color=auto"
alias less='less -R -i'
alias lessh='LESSOPEN="| pygmentize -O style=monokai %s" less -M -R '

if mv --version >/dev/null 2>&1; then
    alias mv='mv -v --backup=t'
fi
alias cpi="cpupower frequency-info"
alias cpu="cpupower frequency-info; lscpu"
alias so="echo source ~/.zshrc; source ~/.zshrc"
alias ref='~/.shell_utils/scripts/faqs/reflector-help'
alias mirror="ref"
alias listmonitor="xrandr --listmonitors ; echo --- ; echo xrandr --listmonitors"
alias monitorlist="listmonitor"
alias gamma="echo 'xrandr --output YOUR_MONITOR --gamma 1:1:1'"
alias gama="gamma"
alias mute="pactl set-sink-mute @DEFAULT_SINK@ toggle"
alias volume="echo 'pactl set-sink-volume 50'"
alias vol="volume"
alias ent='xdotool key Return'
alias enter='ent'
alias min='xdotool windowminimize $(xdotool getactivewindow)'
alias f='fff'
alias fir='firefox'
alias fp='export DISPLAY=":0" && unset HISTFILE && firefox --private-window'
alias firefox_private='fp'
alias private='fp'
alias ex='export'

alias bkp='~/.shell_utils/scripts/faqs/bkp'
alias wine_list='~/.shell_utils/scripts/utils/remote-script https://raw.githubusercontent.com/felipefacundes/PS/master/other_scripts/wine_list.sh'
alias vpn_wgcf_warp_cloudflare='~/.shell_utils/scripts/vpn-wgcf-warp-cloudflare'
alias warp_vpn_cloudflare='vpn_wgcf_warp_cloudflare'
alias udisksctl_mount='echo "udisksctl mount -b /dev/sdX"'
alias udisksctl_unmount='echo "udisksctl unmount -b /dev/sdX"'

# Time Zone Info

alias time_zone_info='~/.shell_utils/scripts/faqs/timezone-info'
alias timezone_select='~/.shell_utils/scripts/faqs/timezone-info'
alias time_zone_select='~/.shell_utils/scripts/faqs/timezone-info'
alias fuso_horario_select='~/.shell_utils/scripts/faqs/timezone-info'
alias fuso_horario_info='~/.shell_utils/scripts/faqs/timezone-info'

# Commands with Help
alias scp_help='helps scp_help'
alias ssh2send="scp_help"

# curl/ssh/sftp/dd keep their system meaning; FAQs are *_help now.
alias curl_help='~/.shell_utils/scripts/faqs/curl'
alias cget_curl='curl_help'
alias ssh_help='~/.shell_utils/scripts/faqs/ssh'
alias sftp_help='~/.shell_utils/scripts/faqs/sftp'

alias wget_help='helps wget_help'
alias dd_faq='~/.shell_utils/scripts/faqs/dd'
alias rsync_help='helps rsync_help'
alias rsync2ssh="helps rsync_help"

# Smart command with chatgpt
alias ci='tgpt -s'
alias comando_inteligente='ci'
alias smart_command='ci'
alias sc='ci'
alias cli_ai='tgpt -s'
