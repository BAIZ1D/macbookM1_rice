# macOS Workstation Configuration Sync

This repository contains the configuration profiles, dotfiles, tool shims, and application settings required to replicate a riced developer workstation environment across Apple Silicon Macs.

<p align="center">
  <img src="images/header.svg" width="450" alt="Workstation Sync Header" />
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
├── config/                  # App specifications (OmniWM, Starship, skhd, Atuin)
├── agent/                   # Custom scripts, shims, and agent behaviors
├── gemini/                  # Antigravity CLI and MCP settings
└── iterm2/                  # iTerm2 profiles (plist)
```

## Quick Start

On the destination MacBook, execute the installation commands as demonstrated below:

<p align="center">
  <img src="images/install.svg" width="500" alt="Installation Terminal Console Demo" />
</p>

## License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.
