# Raven's Dotfiles

Minimal, practical rice configuration — no branding, just what works.

## Quick Setup

```bash
# Clone or copy these files to your home
git clone https://github.com/ravvdevv/dotfiles.git ~/.dotfiles
cd ~/.dotfiles
bash install.sh
```

## Configuration Included

### btop (`~/.config/btop/`)
- **live_wallpaper theme** — matches main.mp4 (`#020104` bg, `#8c1c1d` accent)
- Vim keys (h/j/k/l/g/G)
- Process tree + aggregation
- Per-core CPU + graphs per process
- Braille graphs (highest resolution)
- 1000ms updates, rounded corners, terminal sync
- AMD Barcelo GPU detected & named
- Kernel process filter + hide userland threads
- Custom clock format with hostname/user/uptime

### tty-clock (`~/.local/bin/clock`)
- `clk` — red, centered, box, blink, seconds
- `clk-min` — minimal, no box
- `clk-date` — with date
- `clk-fancy` — UTC, 12h, date
- `clk-saver` — screensaver mode

### Hyprland (`~/.config/hypr/`)
- **Super+O** — toggle opacity for all foot terminals
- **Super+Tab** — previous workspace (toggle last two)
- **Ctrl+Super+1-9** — workspace groups
- **Super+1-9** — direct workspace jump
- Terminal opacity, blur, rounding controls
- Window rules for foot terminals

### Shell (`~/.bashrc`)
- `bt` — launch btop
- `clk` — launch tty-clock
- `bt-theme` / `bt-themes` / `bt-edit` / `bt-reload` / `bt-status`
- `bt-docker` / `bt-sensors` / `bt-keys`
- No "rice" branding in prompts or aliases

## Files Structure

```
~/.dotfiles/
├── README.md
├── .bashrc                              # Shell aliases & prompt
├── config/
│   ├── btop/
│   │   ├── btop.conf                    # btop config
│   │   └── themes/
│   │       └── live_wallpaper.theme     # main.mp4 matching theme
│   └── hypr/
│       ├── variables.lua                # Keybinds & settings
│       └── keybinds.lua                 # Hyprland keybinds
└── local/
    ├── btop-launcher                    # bt, bt-theme, etc.
    └── clock                            # clk, clk-min, etc.
```

## License

MIT — do what you want, just don't blame me if it breaks your setup.