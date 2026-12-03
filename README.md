bash <(curl -fsSL https://raw.githubusercontent.com/igolwb/dotfiles/main/install.sh)

# My Dotfiles Setup

This is my first Linux rice and after spending plenty of time tweaking it to my needs, learning how to rice and getting confused on what to use i have reached a point where i am satisfied with the result

## Showcase

<p align="center">
  <img src="./showcase/showcase1.png" style="width: 100%;">
</p>

<p align="center">
  <img src="./showcase/showcase2.png" style="width: 100%;">
</p>

<p align="center">
  <img src="./showcase/showcase3.png" style="width: 100%;">
</p>

<p align="center">
  <img src="./showcase/showcase4.png" style="width: 100%;">
</p>

## Dependencies

List of important dependencies to know before applying the config:

[hyprland 0.55+](https://github.com/hyprwm/Hyprland),
[Noctalia V5.0.0beta1+](https://github.com/noctalia-dev/noctalia),
[Mapple Mono NF](https://font.subf.dev/en/),

Maple Mono needs homebrew to be installed so run this script or find it on their [website](https://brew.sh/)

```bash
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
```

then you can install the font with:

```bash
brew install --cask font-maple-mono-nf
```

## Installing Packages & Applying Config

to apply the config you can run this command which will run the [install.sh](https://github.com/igolwb/dotfiles/blob/main/install.sh) script

```bash
bash <(curl -fsSL https://raw.githubusercontent.com/igolwb/dotfiles/main/install.sh)
```

or you can clone the repo and run the command on your machine

```bash
git clone https://github.com/igolwb/dotfiles
cd dotfiles
sh ./install.sh
```

Please read all of [keybinds.lua](https://github.com/igolwb/dotfiles/blob/main/dot_config/hypr/config/keybinds.lua) which is at ~/.config/hypr/config/keybinds.lua to see all of the keybinds

After applying the config you'll need to configure your keyboard and monitor at [~/.config/hypr/config/inputs.lua](https://github.com/igolwb/dotfiles/blob/main/dot_config/hypr/config/inputs.lua) and [~/.config/hypr/config/monitors.lua](https://github.com/igolwb/dotfiles/blob/main/dot_config/hypr/config/monitors.lua).
