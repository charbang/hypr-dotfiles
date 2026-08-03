#!/usr/bin/env bash

set -euo pipefail

ORIGINALS="$HOME/Pictures/Wallpapers/Originals"
THUMBNAILS="$HOME/Pictures/Wallpapers/Thumbnails"
OUTPUT="$HOME/.config/eww/data/wallpapers.json"

command -v jq >/dev/null || {
    echo "jq is not installed."
    exit 1
}

[[ -d "$ORIGINALS" ]] || {
    echo "Originals folder not found."
    exit 1
}

[[ -d "$THUMBNAILS" ]] || {
    echo "Thumbnails folder not found."
    exit 1
}

mapfile -t FILES < <(

find "$ORIGINALS" \
    -maxdepth 1 \
    -type f \
    \( \
        -iname "*.png" \
        -o -iname "*.jpg" \
        -o -iname "*.jpeg" \
        -o -iname "*.webp" \
    \) \
| sort

)

JSON='[]'

ID=0

for IMAGE in "${FILES[@]}"
do

    FILE=$(basename "$IMAGE")

    TITLE="${FILE%.*}"

    TITLE="${TITLE//_/ }"

    THUMB="$THUMBNAILS/$FILE"

echo "Checking:"
echo "Original: $IMAGE"
echo "Thumb:    $THUMB"

if [[ ! -f "$THUMB" ]]; then
    echo "Skipping $FILE (thumbnail missing)"
    continue
fi
JSON=$(jq \
    --arg id "$ID" \
    --arg title "$TITLE" \
    --arg file "$FILE" \
    '
    . += [{
        id: ($id|tonumber),
        title: $title,
        file: $file
    }]
    ' <<< "$JSON")
ID=$((ID + 1))

done

echo "$JSON" | jq '.' > "$OUTPUT"

echo
echo "Database generated successfully."

echo "Wallpapers: $ID"

echo "Output: $OUTPUT"
