#!/usr/bin/env bash

STATE="$HOME/.config/eww/data/state.json"
DB="$HOME/.config/eww/data/wallpapers.json"

CURRENT=$(jq -r '.selected' "$STATE")
TOTAL=$(jq length "$DB")

NEXT=$(( (CURRENT + 1) % TOTAL ))

jq -c ".[$NEXT]" "$DB" | \
jq '{
  selected: .id,
  title: .title,
  file: .file
}' > "$STATE"

~/.config/eww/scripts/update-carousel.sh
~/.config/eww/scripts/apply.sh
