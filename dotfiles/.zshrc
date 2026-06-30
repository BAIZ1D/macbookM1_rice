# Initialization code that may require console input (password prompts, [y/n]
# confirmations, etc.) or produces console output must go above this block.

# Disable P10k instant prompt to prevent startup warnings and screen corruption
typeset -g POWERLEVEL9K_INSTANT_PROMPT='off'

# Enable Powerlevel10k instant prompt (now disabled by the parameter above)
if [[ -r "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh" ]]; then
  source "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
fi

# Path to your Oh My Zsh installation.
export ZSH="$HOME/.oh-my-zsh"

# Set name of the theme to load
ZSH_THEME="powerlevel10k/powerlevel10k"

# Which plugins would you like to load?
plugins=(
  git
  zsh-autosuggestions
  zsh-syntax-highlighting
  fzf
  zsh-history-substring-search
  web-search
)

source $ZSH/oh-my-zsh.sh

# fzf-git.sh
source ~/.fzf-git.sh/fzf-git.sh

# User configuration
alias ls="eza --icons --group-directories-first"
alias ll="eza -l --icons --group-directories-first"
alias la="eza -a --icons --group-directories-first"
alias lla="eza -la --icons --group-directories-first"
alias cat="/opt/homebrew/bin/bat --paging=never"
alias top="btm"
alias htop="btm"
alias btop="btm"
alias find="fd"
alias du="dust"
alias cd="z"

# Initialize tools
eval "$(zoxide init zsh --cmd z)"
source <(fzf --zsh)

# To customize prompt, run `p10k configure` or edit ~/.p10k.zsh.
[[ ! -f ~/.p10k.zsh ]] || source ~/.p10k.zsh
export PATH="$HOME/.agent/scripts:$PATH"

# Yazi shell wrapper to change directory on exit
function y() {
	local tmp="$(mktemp -t "yazi-cwd.XXXXXX")"
	yazi "$@" --cwd-file="$tmp"
	if cwd="$(/bin/cat -- "$tmp")" && [ -n "$cwd" ] && [ "$cwd" != "$PWD" ]; then
		builtin cd -- "$cwd"
	fi
	rm -f -- "$tmp"
}

# Ultimate Search Tools Configuration
export FZF_DEFAULT_COMMAND="fd --type f --strip-cwd-prefix --hidden --follow --exclude .git"
export FZF_CTRL_T_COMMAND="$FZF_DEFAULT_COMMAND"
export FZF_ALT_C_COMMAND="fd --type d --hidden --follow --exclude .git"

# Optimized fzf previews
export FZF_DEFAULT_OPTS="--height 40% --layout=reverse --border"

# Aliases for speed
alias grep="rg"
export PATH="$HOME/.agent/bin:$HOME/.agent/scripts:$PATH"

# Fuzzy File Navigation
function f() {
  local file
  file=$(fd --type f --hidden --follow --exclude .git | fzf --query="$1" --select-1 --exit-0)
  if [ -n "$file" ]; then
    if command -v code > /dev/null 2>&1; then
      code "$file"
    else
      ${EDITOR:-vi} "$file"
    fi
  fi
}

eval "$(starship init zsh)"
eval "$(atuin init zsh)"

# Increase file descriptor limit
ulimit -n 4096

# Added by yterm
export PATH="$HOME/.local/bin:$PATH"
fastfetch
ulimit -n 65536


# Added by Antigravity CLI installer
export PATH="/Users/baizid_alhamid/.local/bin:$PATH"

# Headroom Proxy Daemon Autostart & Wrapper
if ! curl -s http://127.0.0.1:8787/health >/dev/null 2>&1; then
    /Users/baizid_alhamid/Library/Python/3.12/bin/headroom proxy --port 8787 > /dev/null 2>&1 &
    (sleep 2 && open http://127.0.0.1:8787/dashboard) >/dev/null 2>&1 &
fi

function agy() {
    open http://127.0.0.1:8787/dashboard >/dev/null 2>&1 &
    export CLOUDCODE_SERVER_URL="http://127.0.0.1:8787"
    export CLOUD_CODE_SERVER_URL="http://127.0.0.1:8787"
    /Users/baizid_alhamid/.local/bin/agy ""
}

# Added by Antigravity IDE
export PATH="/Users/baizid_alhamid/.antigravity-ide/antigravity-ide/bin:$PATH"
