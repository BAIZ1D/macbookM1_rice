#!/bin/bash
# Crash-Proof Mission Control HUD Launcher
# This script ensures lnav runs in a clean environment and doesn't close on error.

# 1. Disable aggressive ZSH theme features just in case
export POWERLEVEL9K_INSTANT_PROMPT=off

# 2. Hard clear the terminal screen and scrollback
/usr/bin/printf "\e[1;1H\e[2J\e[3J"

echo "🛰️ MISSION CONTROL HUD INITIALIZING..."
echo "--------------------------------------"

# 3. Define paths (Absolute to avoid expansion issues)
LOG_FILE="/Users/baizid_alhamid/.gemini/mission_control.log"
LNAV_BIN="/opt/homebrew/bin/lnav"

# 4. Check if log file exists
if [ ! -f "$LOG_FILE" ]; then
    echo "⚠️ Error: Log file not found at $LOG_FILE"
    echo "Creating it now..."
    touch "$LOG_FILE"
fi

# 5. Run lnav
echo "Starting lnav..."
$LNAV_BIN "$LOG_FILE"

# 6. If lnav exits, keep the window open so the user can see the output/error
echo ""
echo "--------------------------------------"
echo "❌ HUD process exited (lnav closed)."
echo "Press [ENTER] to close this window."
read
