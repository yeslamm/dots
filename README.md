# dotfiles

My Arch + sway laptop setup.

> [!WARNING]
> These dotfiles are made for my AMD ASUS laptop. Read the `Makefile` before running it so it doesn't overwrite your local settings.

## Dependencies

```bash
# sway
yay -S --needed \
  sway swaybg swayidle swaylock waybar foot fuzzel mako libnotify \
  wl-clipboard cliphist chafa grim slurp satty wayfreeze-git jq \
  wlsunset wayland-pipewire-idle-inhibit playerctl brightnessctl pulsemixer \
  polkit-gnome xdg-utils xdg-desktop-portal-gtk xdg-desktop-portal-wlr \
  zathura zathura-pdf-mupdf

# cli
yay -S --needed \
  neovim git github-cli stow less man-db fd ripgrep fzf bat \
  zoxide yazi btop fastfetch tree-sitter-cli unzip npm

# system
yay -S --needed \
  pipewire pipewire-pulse wireplumber noise-suppression-for-voice swh-plugins \
  bluez bluez-utils power-profiles-daemon asusctl keyd \
  scx-scheds scx-tools zram-generator

# theming
yay -S --needed \
  ttf-jetbrains-mono-nerd vazirmatn-fonts terminus-font adw-gtk-theme \
  papirus-icon-theme capitaine-cursors qt6ct qt6-wayland
```

## Setup

```bash
sudo pacman -S --needed base-devel git stow
git clone https://github.com/yeslamm/dotfiles ~/dotfiles
cd ~/dotfiles
make bootstrap
```

Or step by step:

```bash
make system # 1.
make stow   # 2.
```

## Local config

- Add these kernel parameters to `/boot/loader/entries/*.conf`:
    ```text
    options ... loglevel=3 pcie_aspm.policy=powersave nowatchdog
    ```

- Put machine-specific sway rules in `~/.config/sway/local.conf`.
- Symlink `manual/firefox/chrome` into your Firefox profile directory.
