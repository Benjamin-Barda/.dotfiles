# Dotfiles

Personal .dotfiles meant to be managed with stow.

| Folder | What it sets up |
|---|---|
| `bash` | Shell: history, completion, aliases (`.bashrc.d/modern.sh`) |
| `starship` | Prompt |
| `tmux` | tmux and the `tmux-sessionizer` script |
| `nvim` | Neovim config and AppImage |
| `opencode` | OpenCode skills |
| `i3`, `x11`, `picom`, `polybar`, `rofi`, `kitty`, `dunst`, `gtk`, `copyq` | i3 desktop, see below |
| `install` | Install scripts (not a stow package) |

## Shell

```bash
./install/create_env.sh
stow --no-folding bash starship
```

On a new machine, move the default `~/.bashrc` out of the way first.

## i3 desktop

Catppuccin Mocha, for X11. Needs the JetBrainsMono Nerd Font.

```bash
./install/i3.sh
./install/i3lock-color.sh   # lock screen, optional: plain i3lock is the fallback
stow --no-folding i3 x11 picom polybar rofi kitty dunst gtk copyq
```

Then pick **i3** from the gear icon on the login screen. To undo the links, run the
same `stow` command with `-D`.

Laptop-specific values: `Xft.dpi` in `x11/.Xresources`, `dpi` in `rofi/config.rasi`,
and the battery, adapter and backlight names in `polybar/config.ini`.
