#!/usr/bin/env bash

case "$1" in
  delete)
    cliphist list | rofi -dmenu -i -display-columns 2 -p "Delete Clip" | cliphist delete
    ;;
  wipe)
    cliphist wipe
    ;;
  *)
    cliphist list | rofi -dmenu -i -display-columns 2 -p "Clipboard" | cliphist decode | wl-copy
    ;;
esac
