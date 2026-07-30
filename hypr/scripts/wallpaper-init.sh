#!/bin/bash

# ==========================
# Wallpaper Manager
# ==========================

WALL_DIR="$HOME/Pictures/Wallpapers/Originals"

CONFIG_DIR="$HOME/.config/hypr/wallpaper"

MODE_FILE="$CONFIG_DIR/mode"

CURRENT_FILE="$CONFIG_DIR/current"


# Esperar a que swww esté listo
sleep 0.5


# Leer modo
MODE=$(cat "$MODE_FILE")


if [ "$MODE" = "random" ]; then

    WALL=$(find "$WALL_DIR" -maxdepth 1 -type f \
        \( -iname "*.jpg" -o -iname "*.jpeg" -o -iname "*.png" -o -iname "*.webp" \) \
        | shuf -n 1)

    echo "$WALL" > "$CURRENT_FILE"

else

    WALL=$(cat "$CURRENT_FILE")

    if [ ! -f "$WALL" ]; then

        WALL=$(find "$WALL_DIR" -maxdepth 1 -type f \
            \( -iname "*.jpg" -o -iname "*.jpeg" -o -iname "*.png" -o -iname "*.webp" \) \
            | head -n 1)

        echo "$WALL" > "$CURRENT_FILE"

    fi

fi


~/.config/hypr/scripts/wallpaper-set.sh "$WALL"
