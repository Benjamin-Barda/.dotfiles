#!/usr/bin/env bash
# The desktop portal tells apps whether to use dark mode. It breaks when the previous
# session's display closes, so give it the new display and restart it at every login.
dbus-update-activation-environment --systemd DISPLAY XAUTHORITY XDG_CURRENT_DESKTOP
systemctl --user reset-failed xdg-desktop-portal-gtk.service xdg-desktop-portal.service 2>/dev/null
systemctl --user restart xdg-desktop-portal-gtk.service xdg-desktop-portal.service
