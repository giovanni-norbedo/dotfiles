#!/bin/bash

pkill -x greenclip
for _ in $(seq 1 20); do
  pgrep -x greenclip >/dev/null || break
  sleep 0.05
done

greenclip clear
xsel -bc
xsel -pc

greenclip daemon </dev/null >/dev/null 2>&1 &
disown
notify-send -t 2000 "Clipboard" "Cleared"
