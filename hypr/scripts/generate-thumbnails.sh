#!/bin/bash

WALL_DIR="$HOME/Pictures/Wallpapers/Originals"
THUMB_DIR="$HOME/.config/hypr/wallpaper/thumbs"

mkdir -p "$THUMB_DIR"

find "$WALL_DIR" -maxdepth 1 -type f \
\( -iname "*.jpg" -o -iname "*.jpeg" -o -iname "*.png" -o -iname "*.webp" \) |
while read -r img; do

    name=$(basename "$img")

    thumb="$THUMB_DIR/$name"

    if [[ ! -f "$thumb" ]]; then

        echo "Generating $name"

        magick "$img" \
            -thumbnail 420x240^ \
            -gravity center \
            -extent 420x240 \
            "$thumb"

    fi

done

echo
echo "Done."
