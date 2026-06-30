# macOS Workstation Configuration Sync

This repository contains the configuration profiles, dotfiles, tool shims, and application settings required to replicate a riced developer workstation environment across Apple Silicon Macs.

<p align="center">
  <svg width="450" height="100" viewBox="0 0 450 100" xmlns="http://www.w3.org/2000/svg">
    <style>
      @keyframes pulse {
        0%, 100% { opacity: 0.8; }
        50% { opacity: 0.3; }
      }
      @keyframes slide {
        0% { transform: translateY(5px); opacity: 0; }
        100% { transform: translateY(0); opacity: 1; }
      }
      .bg { fill: #1e1e2e; rx: 10px; }
      .title { fill: #cdd6f4; font-family: monospace; font-size: 22px; font-weight: bold; animation: slide 1s ease-out; }
      .subtitle { fill: #a6adc8; font-family: monospace; font-size: 13px; animation: slide 1.2s ease-out; }
      .status-dot { fill: #a6e3a1; animation: pulse 2s infinite ease-in-out; }
    </style>
    <rect width="100%" height="100%" class="bg"/>
    <circle cx="30" cy="50" r="6" class="status-dot"/>
    <text x="50" y="45" class="title">WORKSTATION SYNC</text>
    <text x="50" y="72" class="subtitle">Apple Silicon Developer Environment</text>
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
├── config/                  # App specifications (OmniWM, Starship, skhd, Atuin)
├── agent/                   # Custom scripts, shims, and agent behaviors
├── gemini/                  # Antigravity CLI and MCP settings
└── iterm2/                  # iTerm2 profiles (plist)
```

## Quick Start

On the destination MacBook, execute the installation commands as demonstrated below:

<p align="center">
  <svg width="500" height="130" viewBox="0 0 500 130" xmlns="http://www.w3.org/2000/svg">
    <style>
      @keyframes blink {
        0%, 100% { opacity: 1; }
        50% { opacity: 0; }
      }
      @keyframes drawLine1 {
        0% { clip-path: inset(0 100% 0 0); }
        50%, 100% { clip-path: inset(0 0 0 0); }
      }
      @keyframes drawLine2 {
        0%, 50% { clip-path: inset(0 100% 0 0); }
        90%, 100% { clip-path: inset(0 0 0 0); }
      }
      @keyframes moveCursor {
        0% { transform: translateX(0px) translateY(0px); }
        50% { transform: translateX(415px) translateY(0px); }
        50.1% { transform: translateX(0px) translateY(30px); }
        90% { transform: translateX(290px) translateY(30px); }
        100% { transform: translateX(290px) translateY(30px); }
      }
      .cursor {
        animation: blink 1s infinite, moveCursor 6s infinite steps(40);
        fill: #f5c2e7;
      }
      .line1 {
        animation: drawLine1 6s infinite;
      }
      .line2 {
        animation: drawLine2 6s infinite;
      }
    </style>
    <rect width="100%" height="100%" rx="8" fill="#1e1e2e"/>
    <circle cx="20" cy="18" r="6" fill="#f38ba8"/>
    <circle cx="40" cy="18" r="6" fill="#f9e2af"/>
    <circle cx="60" cy="18" r="6" fill="#a6e3a1"/>
    <g font-family="monospace" font-size="13" font-weight="bold">
      <g class="line1">
        <text x="15" y="55" fill="#cdd6f4">
          <tspan fill="#f5c2e7">$ </tspan>git clone git@github.com:BAIZ1D/macbookM1_rice.git ~/.macbook-rice
        </text>
      </g>
      <g class="line2">
        <text x="15" y="85" fill="#cdd6f4">
          <tspan fill="#f5c2e7">$ </tspan>cd ~/.macbook-rice &amp;&amp; bash setup.sh
        </text>
      </g>
      <rect class="cursor" x="35" y="43" width="8" height="15"/>
    </g>
  </svg>
</p>
