#!/usr/bin/env bash
cava -p "$HOME/.config/cava/conky-config" | while IFS= read -r line; do
  printf '%s\n' "$line" > /tmp/cava.line
done
