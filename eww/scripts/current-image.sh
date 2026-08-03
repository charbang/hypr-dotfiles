#!/usr/bin/env bash

jq -r '.file' ~/.config/eww/data/state.json \
| sed "s|^|$HOME/Pictures/Wallpapers/Thumbnails/|"
