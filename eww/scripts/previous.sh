#!/usr/bin/env bash

STATE="$HOME/.config/eww/data/state.json"
DB="$HOME/.config/eww/data/wallpapers.json"

TOTAL=$(jq length "$DB")
CURRENT=$(jq '.selected' "$STATE")

PREVIOUS=$(( (CURRENT - 1 + TOTAL) % TOTAL ))

jq ".[$PREVIOUS]" "$DB" | jq '{
    selected: .id,
    title: .title,
    file: .file
}' > "$STATE"

~/.config/eww/scripts/update-carousel.sh
~/.config/eww/scripts/apply.sh
