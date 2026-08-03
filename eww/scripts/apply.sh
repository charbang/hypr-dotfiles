#!/usr/bin/env bash

STATE="$HOME/.config/eww/data/state.json"

FILE=$(jq -r '.file' "$STATE")

awww img \
"$HOME/Pictures/Wallpapers/Originals/$FILE" \
--transition-type fade \
--transition-duration 0.6
