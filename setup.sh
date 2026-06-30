#!/bin/bash
# ==============================================================================
# MACBOOK RICE & AGY WORKSTATION SYNC SETUP SCRIPT
# ==============================================================================
# This script configures your new MacBook with the exact same environment:
# - Homebrew + Riced Shell Utilities (e.g. eza, bat, fd, ripgrep, delta, btop, starship)
# - Custom commands & shims (~/.agent/bin)
# - HUD logging engine (lnav + mission-control)
# - Headroom AI proxy autostart + browser daemon
# - OmniWM config
# - iTerm2 configurations & profile plist
# - Antigravity CLI (agy)
# ==============================================================================

set -e

echo "[INFO] Beginning Workstation Sync..."
REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
HOME_DIR="$HOME"

# 1. Install Homebrew if not installed
if ! command -v brew &>/dev/null; then
    echo "[INFO] Installing Homebrew..."
    /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
    eval "$(/opt/homebrew/bin/brew shellenv)"
else
    echo "[INFO] Homebrew already installed."
fi

# Ensure brew is loaded
eval "$(/opt/homebrew/bin/brew shellenv)" || true

# 2. Install Brew Packages
echo "[INFO] Installing Homebrew dependencies..."
brew install lnav bat eza fd ripgrep git-delta ouch btop procs duf xh doggo tldr viddy tokei atuin starship skhd python@3.12

# 3. Install Applications via Brew Cask
echo "[INFO] Installing UI Applications (iTerm2 & OmniWM)..."
brew install --cask iterm2 omniwm || true

# 4. Create Directory Structures
echo "[INFO] Creating configuration directories..."
mkdir -p "$HOME_DIR"/.local/bin
mkdir -p "$HOME_DIR"/.config/omniwm
mkdir -p "$HOME_DIR"/.config/skhd
mkdir -p "$HOME_DIR"/.gemini/antigravity-cli/mcp
mkdir -p "$HOME_DIR"/.agent/bin
mkdir -p "$HOME_DIR"/.agent/scripts
mkdir -p "$HOME_DIR"/Library/Preferences

# 5. Restore Dotfiles
echo "[INFO] Restoring dotfiles..."
cp "$REPO_DIR"/dotfiles/.zshrc "$HOME_DIR"/.zshrc
cp "$REPO_DIR"/dotfiles/.zshenv "$HOME_DIR"/.zshenv
cp "$REPO_DIR"/dotfiles/.zprofile "$HOME_DIR"/.zprofile
cp "$REPO_DIR"/dotfiles/.p10k.zsh "$HOME_DIR"/.p10k.zsh
cp "$REPO_DIR"/dotfiles/.gitconfig "$HOME_DIR"/.gitconfig
cp "$REPO_DIR"/dotfiles/.gitignore_global "$HOME_DIR"/.gitignore_global

# 6. Restore Configs (Starship, OmniWM, skhd)
echo "[INFO] Restoring system and application configs..."
cp "$REPO_DIR"/config/starship.toml "$HOME_DIR"/.config/starship.toml
cp "$REPO_DIR"/config/omniwm/settings.toml "$HOME_DIR"/.config/omniwm/settings.toml
cp "$REPO_DIR"/config/skhdrc "$HOME_DIR"/.config/skhd/skhdrc

# 7. Restore Agent Shims & Workflows
echo "[INFO] Restoring Agent configuration and workflows..."
cp -r "$REPO_DIR"/agent/* "$HOME_DIR"/.agent/

# 8. Restore Antigravity & MCP Settings
echo "[INFO] Restoring Antigravity settings and MCP schemas..."
cp "$REPO_DIR"/gemini/settings.json "$HOME_DIR"/.gemini/antigravity-cli/settings.json
cp -r "$REPO_DIR"/gemini/mcp/* "$HOME_DIR"/.gemini/antigravity-cli/mcp/

# 9. Restore iTerm2 plist configuration
echo "[INFO] Restoring iTerm2 profile..."
cp "$REPO_DIR"/iterm2/com.googlecode.iterm2.plist "$HOME_DIR"/Library/Preferences/com.googlecode.iterm2.plist
# Clear cache of preferences daemon to load new plist
killall cfprefsd || true

# 9.5. Replace Hardcoded Home Paths dynamically
echo "[INFO] Updating hardcoded paths for the new user home directory..."
CURRENT_USER_HOME="/Users/baizid_alhamid"
NEW_USER_HOME="$HOME_DIR"

escaped_current=$(echo "$CURRENT_USER_HOME" | sed 's/\//\\\//g')
escaped_new=$(echo "$NEW_USER_HOME" | sed 's/\//\\\//g')

files_to_replace=(
    "$HOME_DIR/.zshrc"
    "$HOME_DIR/.zshenv"
    "$HOME_DIR/.zprofile"
    "$HOME_DIR/.gemini/antigravity-cli/settings.json"
    "$HOME_DIR/.agent/scripts/mission-control.sh"
    "$HOME_DIR/.agent/scripts/launch-hud.sh"
)

for file in "${files_to_replace[@]}"; do
    if [ -f "$file" ]; then
        sed -i.bak "s/$escaped_current/$escaped_new/g" "$file"
        rm -f "$file.bak"
    fi
done

# 10. Copy and Link HUD launcher to Homebrew bin path
echo "[INFO] Configuring Mission Control HUD executable..."
sudo cp "$HOME_DIR"/.agent/scripts/mission-control.sh /opt/homebrew/bin/mission-control
sudo chmod +x /opt/homebrew/bin/mission-control
chmod +x "$HOME_DIR"/.agent/bin/*
chmod +x "$HOME_DIR"/.agent/scripts/*

# 11. Restore agy CLI Binary
echo "[INFO] Extracting agy binary..."
tar -xzf "$REPO_DIR"/dotfiles/agy.tar.gz -C "$HOME_DIR"/.local/bin/
chmod +x "$HOME_DIR"/.local/bin/agy

# 12. Python & Headroom AI installation
echo "[INFO] Installing python dependencies & headroom-ai..."
/opt/homebrew/bin/python3.12 -m pip install --break-system-packages --user 'headroom-ai[all]'

echo "=============================================================================="
echo "Setup Completed Successfully!"
echo "Please restart your terminal or run: source ~/.zshrc"
echo "=============================================================================="
