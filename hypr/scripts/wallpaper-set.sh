#!/bin/bash

CONFIG_DIR="$HOME/.config/hypr/wallpaper"
CURRENT_FILE="$CONFIG_DIR/current"

WALL="$1"

if [ ! -f "$WALL" ]; then
    notify-send "Wallpaper" "No existe el archivo seleccionado."
    exit 1
fi

echo "$WALL" > "$CURRENT_FILE"

awww img "$WALL" \
    --transition-type grow \
    --transition-pos "$(hyprctl cursorpos)" \
    --transition-duration 0.8 \
    --transition-fps 60

