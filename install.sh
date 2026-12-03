
#!/usr/bin/env bash

set -euo pipefail

if [[ "$EUID" -eq 0 ]]; then
    echo "Do not run this script as root."
    exit 1
fi

echo "Installing dependencies..."

sudo pacman -S --needed --noconfirm \
    yay zed zen-browser foot yazi lazydocker ddcutil nvim httpie vesktop rocm-smi-lib nemo nemo-fileroller docker docker-compose docker-buildx github-cli github-copilot-cli protonup-qt prismlauncher lact


if [[ -d "$DOTFILES_DIR/.git" ]]; then
    echo "Dotfiles repository already exists. Skipping clone."
elif [[ -d "$HOME/dotfiles" ]]; then
    echo "Directory exists but is not a Git repository. Aborting."
    exit 1
else
    git clone https://github.com/igolwb/dotfiles "$HOME/dotfiles"
fi

cd "$DOTFILES_DIR"

# Copy configuration files
echo "Copying configuration files..."

mkdir -p "$HOME/.config"

cp -a "config/." "$HOME/.config/"
cp -a "Wallpapers/." "$HOME/"
cp "README.md" "$HOME/"

echo "Configuration files copied successfully."

rm -rf

echo "Setup completed successfully."
