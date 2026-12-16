#!/usr/bin/env bash
# Clipboard history (text and images). Started by i3; safe to run again to apply changes.
# The settings live here because CopyQ rewrites its own copyq.conf.
dir=~/.config/copyq

copyq --start-server >/dev/null 2>&1
for _ in {1..50}; do
  copyq eval 1 >/dev/null 2>&1 && break
  sleep 0.1
done

# Enter copies the item, closes the window and pastes into the window used before.
# check_selection: text that is only selected with the mouse is not stored.
copyq config \
  maxitems 200 \
  check_clipboard true \
  check_selection false \
  copy_clipboard false \
  copy_selection false \
  activate_closes true \
  activate_focuses true \
  activate_pastes true \
  close_on_unfocus true \
  hide_main_window true \
  hide_toolbar true \
  hide_tabs true \
  item_popup_interval 0 \
  autostart false >/dev/null
copyq loadTheme "$dir/catppuccin.ini" >/dev/null
