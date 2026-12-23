#!/usr/bin/env bash

options="Region (Copy)\nRegion (Annotate)\nActive Window (Copy)\nFullscreen (Copy)"
chosen=$(printf "$options" | rofi -dmenu -i -p "Screenshot")

case "$chosen" in
  "Region (Copy)")
    sleep 0.2 && grim -g "$(slurp)" - | wl-copy
    ;;
  "Region (Annotate)")
    sleep 0.2 && grim -g "$(slurp)" - | satty -f - --copy-command wl-copy -o "$HOME/Pictures/Screenshots/%Y%m%d_%H%M%S.png"
    ;;
  "Active Window (Copy)")
    sleep 0.2
    geom=$(hyprctl activewindow -j | jq -r '"\(.at[0]),\(.at[1]) \(.size[0])x\(.size[1])"')
    grim -g "$geom" - | wl-copy
    ;;
  "Fullscreen (Copy)")
    sleep 0.2 && grim - | wl-copy
    ;;
esac
