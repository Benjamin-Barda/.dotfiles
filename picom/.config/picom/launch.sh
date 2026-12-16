#!/usr/bin/env bash
pkill -u "$UID" -x picom
while pgrep -u "$UID" -x picom >/dev/null; do sleep 0.1; done
exec picom --config ~/.config/picom/picom.conf
