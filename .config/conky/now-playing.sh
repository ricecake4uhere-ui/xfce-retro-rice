#!/usr/bin/env bash
CACHE="$HOME/.cache/nowplaying"; mkdir -p "$CACHE"

if playerctl status >/dev/null 2>&1; then SRC=mpris
elif cmus-remote -Q >/dev/null 2>&1; then SRC=cmus
else SRC=none; fi

meta() {
  case $SRC in
    mpris) playerctl metadata "$1" 2>/dev/null ;;
    cmus)  cmus-remote -Q | sed -n "s/^tag $1 //p" ;;
    *)     [ "$1" = title ] && echo "Nothing playing" ;;
  esac
}
pos() {
  case $SRC in
    mpris) playerctl position 2>/dev/null | cut -d. -f1 ;;
    cmus)  cmus-remote -Q | sed -n 's/^position //p' ;;
  esac
}
len() {
  case $SRC in
    mpris) l=$(playerctl metadata mpris:length 2>/dev/null); echo $(( ${l:-0} / 1000000 )) ;;
    cmus)  cmus-remote -Q | sed -n 's/^duration //p' ;;
  esac
}
fmt() { printf '%d:%02d' $(($1/60)) $(($1%60)); }

case "$1" in
  title)  meta title  | cut -c1-26 ;;
  artist) meta artist | cut -c1-30 ;;
  status)
    case $SRC in
      mpris) playerctl status | tr 'A-Z' 'a-z' ;;
      cmus)  cmus-remote -Q | sed -n 's/^status //p' ;;
      *)     echo stopped ;;
    esac ;;
  pct)
    p=$(pos); l=$(len); p=${p:-0}; l=${l:-0}
    [ "$l" -gt 0 ] && echo $(( p * 100 / l )) || echo 0 ;;
  time)
    p=$(pos); l=$(len); echo "$(fmt ${p:-0}) / $(fmt ${l:-0})" ;;
  art)
    [ "$SRC" = mpris ] || exit 0
    url=$(playerctl metadata mpris:artUrl 2>/dev/null)
    [ -n "$url" ] || exit 0
    if [ "$url" != "$(cat "$CACHE/lasturl" 2>/dev/null)" ]; then
      case "$url" in
        file://*) cp "${url#file://}" "$CACHE/cover.jpg" ;;
        http*)    curl -sL "$url" -o "$CACHE/cover.jpg" ;;
      esac
      echo "$url" > "$CACHE/lasturl"
    fi ;;
esac
