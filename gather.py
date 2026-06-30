import os
import shutil

# Target sync repository directory
SYNC_DIR = "/Users/baizid_alhamid/macbook-rice-sync"
HOME = os.path.expanduser("~")

# List of simple files to backup (source -> relative repo path)
FILES_TO_BACKUP = {
    os.path.join(HOME, ".zshrc"): "dotfiles/.zshrc",
    os.path.join(HOME, ".zshenv"): "dotfiles/.zshenv",
    os.path.join(HOME, ".zprofile"): "dotfiles/.zprofile",
    os.path.join(HOME, ".p10k.zsh"): "dotfiles/.p10k.zsh",
    os.path.join(HOME, ".gitconfig"): "dotfiles/.gitconfig",
    os.path.join(HOME, ".gitignore_global"): "dotfiles/.gitignore_global",
    os.path.join(HOME, ".config/starship.toml"): "config/starship.toml",
    os.path.join(HOME, ".config/omniwm/settings.toml"): "config/omniwm/settings.toml",
    os.path.join(HOME, ".config/skhd/skhdrc"): "config/skhdrc",
    os.path.join(HOME, ".config/atuin/config.toml"): "config/atuin/config.toml",
    os.path.join(HOME, "Library/Preferences/com.googlecode.iterm2.plist"): "iterm2/com.googlecode.iterm2.plist",
    os.path.join(HOME, ".gemini/antigravity-cli/settings.json"): "gemini/settings.json",
}

# List of folders to copy entirely
FOLDERS_TO_BACKUP = {
    os.path.join(HOME, ".agent"): "agent",
    os.path.join(HOME, ".gemini/antigravity-cli/mcp"): "gemini/mcp",
}

def backup():
    # Make sure base directories exist
    os.makedirs(os.path.join(SYNC_DIR, "dotfiles"), exist_ok=True)
    os.makedirs(os.path.join(SYNC_DIR, "config"), exist_ok=True)
    os.makedirs(os.path.join(SYNC_DIR, "iterm2"), exist_ok=True)
    os.makedirs(os.path.join(SYNC_DIR, "gemini"), exist_ok=True)

    # 1. Copy files
    for src, rel_dest in FILES_TO_BACKUP.items():
        dest = os.path.join(SYNC_DIR, rel_dest)
        if os.path.exists(src):
            os.makedirs(os.path.dirname(dest), exist_ok=True)
            shutil.copy2(src, dest)
            print(f"Copied file: {src} -> {dest}")
        else:
            print(f"File not found: {src}")

    # 2. Copy folders
    for src, rel_dest in FOLDERS_TO_BACKUP.items():
        dest = os.path.join(SYNC_DIR, rel_dest)
        if os.path.exists(src):
            if os.path.exists(dest):
                shutil.rmtree(dest)
            shutil.copytree(src, dest, ignore=shutil.ignore_patterns("*.log", "*.pyc", "__pycache__", "conversations", "brain", "cache"))
            print(f"Copied folder: {src} -> {dest}")
        else:
            print(f"Folder not found: {src}")

if __name__ == "__main__":
    backup()
