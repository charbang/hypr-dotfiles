#!/bin/bash

WALL_DIR="$HOME/Pictures/Wallpapers/Originals"
CONFIG_DIR="$HOME/.config/hypr/wallpaper"
CURRENT_FILE="$CONFIG_DIR/current"

# Obtener todos los wallpapers ordenados
mapfile -t WALLS < <(
    find "$WALL_DIR" -maxdepth 1 -type f \
    \( -iname "*.jpg" -o -iname "*.jpeg" -o -iname "*.png" -o -iname "*.webp" \) \
    | sort
)

# Si no hay wallpapers, salir
[ ${#WALLS[@]} -eq 0 ] && exit 1

CURRENT=$(cat "$CURRENT_FILE" 2>/dev/null)

INDEX=0

for i in "${!WALLS[@]}"; do
    if [[ "${WALLS[$i]}" == "$CURRENT" ]]; then
        INDEX=$((i + 1))
        break
    fi
done

# Volver al primero si llegamos al final
if [ "$INDEX" -ge "${#WALLS[@]}" ]; then
    INDEX=0
fi

NEXT="${WALLS[$INDEX]}"

echo "$NEXT" > "$CURRENT_FILE"

~/.config/hypr/scripts/wallpaper-set.sh "$NEXT"
