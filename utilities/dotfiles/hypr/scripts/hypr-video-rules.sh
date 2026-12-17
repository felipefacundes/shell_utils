#!/usr/bin/env bash

# Desativar eDP-1
hyprctl eval 'hl.monitor({ output = "eDP-1", disabled = true })'

# Configurar DP-1
hyprctl eval 'hl.monitor({ output = "DP-1", mode = "1920x1080", position = "auto", scale = 1 })'

# Configurar HDMI-A-1 (transform = 2 significa rotação de 180°)
hyprctl eval 'hl.monitor({ output = "HDMI-A-1", mode = "1920x1080", position = "auto", scale = 1, transform = 2 })'