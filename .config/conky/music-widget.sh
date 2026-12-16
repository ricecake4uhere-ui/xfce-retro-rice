#!/usr/bin/env bash
if pgrep -x conky >/dev/null; then
  pkill -x conky
  pkill -f cava-feed.sh
  pkill -x cava
  exit 0
fi
nohup "$HOME/.config/conky/cava-feed.sh" >/dev/null 2>&1 &
sleep 1
nohup conky -c "$HOME/.config/conky/nowplaying.conf" >/dev/null 2>&1 &
