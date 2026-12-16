#!/usr/bin/env bash
# Lock screen, Catppuccin Mocha. Started by xss-lock; runs until the screen is unlocked.
# Uses i3lock-color (install/i3lock-color.sh), or plain i3lock if that is missing or fails.
img=~/.config/i3/lock.png
font='JetBrainsMono Nerd Font'
name=$(getent passwd "$USER" | cut -d: -f5 | cut -d, -f1)
name=${name%% *}; name=${name:-$USER}

text=cdd6f4ff subtext=a6adc8ff mauve=cba6f7ff blue=89b4faff red=f38ba8ff peach=fab387ff
ring=9399b2ff none=00000000

color_lock() {
  exec i3lock-color --nofork --image="$img" --fill --color=1e1e2e \
    --ignore-empty-password --show-failed-attempts \
    --force-clock --indicator --pass-media-keys --pass-volume-keys --pass-screen-keys \
    --time-str='%H:%M' --time-font='JetBrainsMono NF ExtraBold' --time-size=120 --time-color=$text \
    --time-pos='x+w/2:y+h*0.36' \
    --date-str='%A, %d %B' --date-font="$font" --date-size=26 --date-color=$mauve \
    --date-pos='x+w/2:y+h*0.36+55' \
    --ind-pos='x+w/2:y+h*0.62' --radius=60 --ring-width=7 \
    --inside-color=$none --insidever-color=$none --insidewrong-color=$none \
    --ring-color=$ring --ringver-color=$blue --ringwrong-color=$red \
    --line-uses-inside --separator-color=$none --keyhl-color=$mauve --bshl-color=$peach \
    --greeter-text="Hi, ${name^}" --greeter-font="$font" --greeter-size=22 \
    --greeter-color=$text --greeter-pos='x+w/2:y+h*0.62+115' \
    --verif-text='Checking' --wrong-text='Wrong' --noinput-text='Empty' \
    --lock-text='' --lockfailed-text='Lock failed' \
    --verif-font="$font" --wrong-font="$font" --verif-size=16 --wrong-size=16 \
    --verif-color=$blue --wrong-color=$red \
    --modif-size=16 --modif-color=$peach --modif-pos='x+w/2:y+h*0.62+180' \
    --keylayout 1 --layout-font="$font" --layout-size=16 --layout-color=$subtext \
    --layout-pos='x+w/2:y+h*0.62+148'
}
plain_lock() {
  [ -r "$img" ] && set -- --image="$img"
  exec i3lock --nofork --ignore-empty-password --show-failed-attempts --color=1e1e2e "$@"
}

# Hide notifications while locked
paused=$(dunstctl is-paused 2>/dev/null)
[ "$paused" = false ] && dunstctl set-paused true
trap '[ "$paused" = false ] && dunstctl set-paused false' EXIT
trap 'kill "$pid" 2>/dev/null; exit' TERM INT

color_lock & pid=$!
# The locker tells xss-lock when the screen is covered, so let go of our copy,
# otherwise going to sleep would be delayed
if [ -n "${XSS_SLEEP_LOCK_FD:-}" ]; then
  exec {XSS_SLEEP_LOCK_FD}<&-
  unset XSS_SLEEP_LOCK_FD
fi

# Anything but a normal unlock: lock again with plain i3lock
if ! wait "$pid"; then
  plain_lock & pid=$!
  wait "$pid"
fi
