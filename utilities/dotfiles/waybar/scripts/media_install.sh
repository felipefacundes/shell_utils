#!/bin/bash
arg="$1"

## Install Cargo (download first, confirm, then run — never curl|sh)
rustup_installer="$(mktemp)" || exit 1
curl https://sh.rustup.rs -sSf -o "$rustup_installer" || { rm -f "$rustup_installer"; exit 1; }
echo "rustup installer downloaded to: $rustup_installer"
read -rp "Run it now? [y/N] " answer
if [[ "$answer" == [yY] ]]; then
    sh "$rustup_installer"
else
    echo "Skipped. Inspect it and run manually: sh $rustup_installer"
    exit 1
fi
rm -f "$rustup_installer"


## Install playerctl
sudo pacman -Sy playerctl --needed --noconfirm
if [ "$arg" == "yes" ]; then
 sudo pacman -Sy otf-font-awesome --needed --noconfirm
fi

source "$HOME/.cargo/env"

## Install Module
cargo install waybar_media_display

echo -e "Waybar Media Display Module Installed.
Run waybar_media_display --help for options"
