# macOS Workstation Configuration Sync

This repository contains the configuration profiles, dotfiles, tool shims, and application settings required to replicate a riced developer workstation environment across Apple Silicon Macs.

<p align="center">
  <svg width="400" height="80" viewBox="0 0 400 80" xmlns="http://www.w3.org/2000/svg">
    <rect width="100%" height="100%" rx="10" fill="#1e1e2e"/>
    <text x="50%" y="45%" dominant-baseline="middle" text-anchor="middle" fill="#cdd6f4" font-family="monospace" font-size="20" font-weight="bold">WORKSTATION SYNC</text>
    <text x="50%" y="70%" dominant-baseline="middle" text-anchor="middle" fill="#a6adc8" font-family="monospace" font-size="12">Apple Silicon Developer Environment</text>
  </svg>
</p>

## Overview

The setup automates the installation and configuration of the following workspace layers:
*   **Shell Profiles**: Customizable profiles for zsh and bash.
*   **Visual Styling**: Powerlevel10k theme configuration and Starship prompt.
*   **Command Shims**: Legacy utility wrappers routed to modern CLI equivalents.
*   **Window Management**: OmniWM configurations, workspaces, and shortcut settings.
*   **HUD Engine**: iTerm2-driven log visualizer (lnav) and event logs.
*   **AI Integrations**: Headroom AI proxy and Antigravity CLI workspace links.

## Prerequisites

*   macOS Apple Silicon (M-series processor).
*   Active internet connection for package installs.
*   Sudo privileges on the destination machine.

## Repository Structure

```
├── setup.sh                 # Master deployment script
├── gather.py                # State recovery script
├── dotfiles/                # Shell and command configs (zsh, git, p10k, agy)
├── config/                  # App specifications (OmniWM, Starship, skhd)
├── agent/                   # Custom scripts, shims, and agent behaviors
├── gemini/                  # Antigravity CLI and MCP settings
└── iterm2/                  # iTerm2 profiles (plist)
```

## Quick Start

On the destination MacBook, run the following commands in the terminal:

```bash
# Clone the repository
git clone git@github.com:BAIZ1D/macbookM1_rice.git ~/.macbook-rice

# Navigate to the setup folder
cd ~/.macbook-rice

# Run the installation script
bash setup.sh
```

After the installation completes, reload your terminal session:
```bash
source ~/.zshrc
```

## Syncing Updates

If you modify configurations on your primary machine and want to push them to this repository:

1.  Run the gather script to update local repository files:
    ```bash
    python3 gather.py
    ```
2.  Compress the `agy` binary if it was updated:
    ```bash
    tar -czf dotfiles/agy.tar.gz -C ~/.local/bin agy
    ```
3.  Commit and push to GitHub:
    ```bash
    git add .
    git commit -m "Update workstation configurations"
    git push
    ```
