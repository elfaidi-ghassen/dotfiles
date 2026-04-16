#!/bin/bash
# fresh.sh - Install everything on a brand new PC

set -e  # Stop on any error

# Install packages
sudo apt update && sudo apt install -y git curl

command_exists() {
    command -v "$1" &> /dev/null
}

# Install zoxide
echo -e "Installing zoxide..."
if command_exists zoxide; then
    echo "zoxide already installed"
else
    curl -sSfL https://raw.githubusercontent.com/ajeetdsouza/zoxide/main/install.sh | sh
    echo -e "zoxide was installed"
fi



# Clone dotfiles
git clone https://github.com/elfaidi-ghassen/dotfiles ~/dotfiles


# Run setup
cd ~/dotfiles && chmod +x setup.sh && ./setup.sh

