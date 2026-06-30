#!/bin/bash
# Singleton Mission Control Manager
# Logic: Checks if window exists, if not, spawns it using the robust launcher.

WINDOW_NAME="🚀 MISSION CONTROL"
LAUNCHER="/Users/baizid_alhamid/.agent/scripts/launch-hud.sh"

# 1. Check if a window with this name exists
if osascript -e 'tell application "iTerm" to get name of windows' | grep -q "$WINDOW_NAME"; then
    exit 0
fi

# 2. Spawn the new window
osascript <<EOT
tell application "iTerm"
    activate
    set newWindow to (create window with default profile)
    tell current session of newWindow
        set name to "$WINDOW_NAME"
        -- We send the command to the bash shell. 
        -- We use absolute path to our launcher script.
        write text "bash $LAUNCHER"
    end tell
end tell
EOT
