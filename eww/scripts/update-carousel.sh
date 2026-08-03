#!/usr/bin/env bash

STATE="$HOME/.config/eww/data/state.json"
DB="$HOME/.config/eww/data/wallpapers.json"

SELECTED=$(jq -r '.selected' "$STATE")
TOTAL=$(jq length "$DB")

get_file() {
    local OFFSET=$1
    local INDEX=$(( (SELECTED + OFFSET + TOTAL) % TOTAL ))

    jq -r ".[$INDEX].file" "$DB"
}

BASE="$HOME/Pictures/Wallpapers/Thumbnails"

LEFT2="$BASE/$(get_file -2)"
LEFT1="$BASE/$(get_file -1)"
CENTER="$BASE/$(get_file 0)"
RIGHT1="$BASE/$(get_file 1)"
RIGHT2="$BASE/$(get_file 2)"

eww update \
    left2="$LEFT2" \
    left1="$LEFT1" \
    center="$CENTER" \
    right1="$RIGHT1" \
    right2="$RIGHT2"
