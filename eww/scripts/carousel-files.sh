#!/usr/bin/env bash

STATE="$HOME/.config/eww/data/carousel-state.json"
BASE="$HOME/Pictures/Wallpapers/Thumbnails"

jq -r '
[
  .left2.file,
  .left1.file,
  .center.file,
  .right1.file,
  .right2.file
] | @tsv
' "$STATE" | while IFS=$'\t' read -r L2 L1 C R1 R2
do
cat <<EOF
left2=$BASE/$L2
left1=$BASE/$L1
center=$BASE/$C
right1=$BASE/$R1
right2=$BASE/$R2
EOF
done
