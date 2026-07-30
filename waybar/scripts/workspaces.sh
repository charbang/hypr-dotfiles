#!/bin/bash

active=$(hyprctl activeworkspace -j | jq '.id')

text=$(hyprctl workspaces -j | jq -r '
    sort_by(.id)
    | map(.id)
    | join(" ")
')

echo "{\"text\":\"$text\", \"class\":\"active\"}"
