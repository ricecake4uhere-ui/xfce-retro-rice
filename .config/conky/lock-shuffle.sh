#!/usr/bin/env bash
f=$(find "$HOME/Pictures/wallpapers" -maxdepth 1 -type f \( -name '*.png' -o -name '*.jpg' \) | shuf -n1)
[ -n "$f" ] && cp "$f" /usr/share/backgrounds/lockscreen.png
