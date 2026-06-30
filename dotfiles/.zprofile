# Set PATH, MANPATH, etc., for Homebrew.
eval "$(/opt/homebrew/bin/brew shellenv)"
# Set PATH, MANPATH, etc., for Homebrew.
eval "$(/opt/homebrew/bin/brew shellenv)"

##
# Your previous /Users/baizid_alhamid/.zprofile file was backed up as /Users/baizid_alhamid/.zprofile.macports-saved_2023-12-17_at_15:24:41
##

# MacPorts Installer addition on 2023-12-17_at_15:24:41: adding an appropriate PATH variable for use with MacPorts.
export PATH="/opt/local/bin:/opt/local/sbin:$PATH"
# Finished adapting your PATH environment variable for use with MacPorts.


# MacPorts Installer addition on 2023-12-17_at_15:24:41: adding an appropriate MANPATH variable for use with MacPorts.
export MANPATH="/opt/local/share/man:$MANPATH"
# Finished adapting your MANPATH environment variable for use with MacPorts.


# Added by OrbStack: command-line tools and integration
# This won't be added again if you remove it.
source ~/.orbstack/shell/init.zsh 2>/dev/null || :
export PATH="$HOME/.agent/bin:$HOME/.agent/scripts:$PATH"





# Added by yterm
export PATH="$HOME/.local/bin:$PATH"


# Added by Antigravity CLI installer
export PATH="/Users/baizid_alhamid/.local/bin:$PATH"
