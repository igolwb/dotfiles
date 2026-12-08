#!/usr/bin/env bash
set -euo pipefail

if [[ "$EUID" -eq 0 ]]; then
    echo "Do not run this script as root."
    exit 1
fi

echo "Installing dependencies..."
# yay installs from both the official repos and the AUR
sudo pacman -S --needed --noconfirm yay zed zen-browser-bin foot yazi lazydocker ddcutil neovim httpie vesktop rocm-smi-lib nemo nemo-fileroller docker docker-compose docker-buildx github-cli github-copilot-cli protonup-qt prismlauncher lact

echo "Enabling docker service..."
sudo usermod -aG docker "$(id -un)"

if [[ -d "$HOME/dotfiles/.git" ]]; then
    echo "Dotfiles repository already exists. Skipping clone."
elif [[ -e "$HOME/dotfiles" ]]; then
    echo "$HOME/dotfiles exists but is not a Git repository. Aborting."
    exit 1
else
    git clone https://github.com/igolwb/dotfiles "$HOME/dotfiles"
fi

cd "$HOME/dotfiles"

echo "Copying configuration files..."
mkdir -p "$HOME/.config" "$HOME/Pictures/Wallpapers"
cp -a config/. "$HOME/.config/"
cp -a Wallpapers/. "$HOME/Pictures/Wallpapers/"

echo "Setup completed. Log out and back in so the docker group takes effect."
