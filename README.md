# dots

My Arch + sway laptop setup.

> [!WARNING]
> These dotfiles are made for my AMD laptop, changes include kernel parameters, power management settings, and swapping the default `EEVDF` scheduler for `scx_lavd`. Read the `Makefile` before running it so it doesn't overwrite your local settings.

## Setup

You'll need `base-devel`, `git`, and `stow`:

```bash
sudo pacman -S --needed base-devel git stow
git clone https://github.com/yeslamm/dots ~/dots
```

If you don't have `yay`, build it from the AUR:

```bash
git clone https://aur.archlinux.org/yay.git /tmp/yay && cd /tmp/yay && makepkg -si
```

## Install

```bash
cd ~/dots
make bootstrap
```

Or step by step:

```bash
make pkgs   # 1.
make system # 2.
make stow   # 3.

# optional package groups
make pkgs-gaming
make pkgs-virt
```

## Local config

```bash
# replace <firefox_user> with your profile folder
mkdir -p ~/.mozilla/firefox/<firefox_user>/chrome
ln -sf ~/dots/manual/firefox/userChrome.css ~/.mozilla/firefox/<firefox_user>/chrome/userChrome.css
```

Add these kernel parameters to `/boot/loader/entries/*.conf`:

```text
options ... loglevel=3 pcie_aspm.policy=powersave nowatchdog
```
