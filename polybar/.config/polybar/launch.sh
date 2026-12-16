#!/usr/bin/env bash
# One bar per monitor. Only the primary one gets the tray.
pkill -u "$UID" -x polybar
while pgrep -u "$UID" -x polybar >/dev/null; do sleep 0.1; done

primary=$(polybar --list-monitors | awk -F: '/primary/ {print $1; exit}')
for m in $(polybar --list-monitors | cut -d: -f1); do
  bar=secondary
  if [ "$m" = "$primary" ] || [ -z "$primary" ]; then bar=main; primary=${primary:-$m}; fi
  MONITOR=$m polybar "$bar" &
done
