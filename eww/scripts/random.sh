#!/usr/bin/env bash

STATE="$HOME/.config/eww/data/state.json"
DB="$HOME/.config/eww/data/wallpapers.json"

TOTAL=$(jq length "$DB")

RANDOM_ID=$(( RANDOM % TOTAL ))

jq ".[$RANDOM_ID]" "$DB" | jq '{
    selected: .id,
    title: .title,
    file: .file
}' > "$STATE"

~/.config/eww/scripts/update-carousel.sh
~/.config/eww/scripts/apply.sh
