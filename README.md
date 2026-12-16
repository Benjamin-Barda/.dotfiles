# Dotfiles

Personal .dotfiles meant to be managed with stow.

## i3 desktop

Catppuccin Mocha, for X11. Needs the JetBrainsMono Nerd Font.

```bash
./install/i3.sh
stow --no-folding i3 x11 picom polybar rofi kitty dunst
```

Then pick **i3** from the gear icon on the login screen. To undo the links, run the
same `stow` command with `-D`.

Laptop-specific values: `Xft.dpi` in `x11/.Xresources`, `dpi` in `rofi/config.rasi`,
and the battery, adapter and backlight names in `polybar/config.ini`.
