#!/usr/bin/env bash

if eww active-windows | grep -q "^archive$"; then
    eww close archive
else
    ~/.config/eww/scripts/update-carousel.sh
    eww open archive
fi
