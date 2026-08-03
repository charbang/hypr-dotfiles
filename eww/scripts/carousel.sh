#!/usr/bin/env bash

STATE="$HOME/.config/eww/data/state.json"
DB="$HOME/.config/eww/data/wallpapers.json"

SELECTED=$(jq -r '.selected' "$STATE")
TOTAL=$(jq length "$DB")

RESULT="[]"

for OFFSET in -2 -1 0 1 2
do
    INDEX=$(( (SELECTED + OFFSET + TOTAL) % TOTAL ))

    ITEM=$(jq ".[$INDEX]" "$DB")

    RESULT=$(jq --argjson item "$ITEM" '. + [$item]' <<< "$RESULT")
done

echo "$RESULT"
