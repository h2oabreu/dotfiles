# Shared by macOS and Linux (Homebrew on Linux). macOS-only entries are guarded
# with `if OS.mac?` so `brew bundle` succeeds on both.

# Taps
tap "asmvik/formulae" if OS.mac? # formerly koekeishiya/formulae (yabai, skhd)
tap "common-fate/granted"

# --- Terminal & Shell ---
cask "ghostty" if OS.mac?
brew "herdr" # default multiplexer; autostarts from zshrc
brew "tmux"  # kept as a fallback, no longer autostarts
brew "fzf"
brew "neovim"
brew "bash" # macOS ships bash 3.2; SDKMAN and other installers need 4+

# --- Dev Tools ---
brew "git"
brew "gh"
brew "jq"
brew "ripgrep"
brew "fd"
brew "tree"
brew "k9s"

# --- Languages & Runtimes ---
brew "node"
brew "python"
brew "ruby"
brew "openssl@3"

# --- Containers & K8s ---
cask "podman-desktop" if OS.mac?
brew "kubectl"
brew "kind"
brew "helm"

# --- Cloud / AWS ---
brew "awscli"
brew "granted"

# --- Window Management (macOS only) ---
brew "asmvik/formulae/yabai", trusted: true if OS.mac? # Homebrew 6+ refuses untrusted third-party taps
brew "asmvik/formulae/skhd", trusted: true if OS.mac?

# --- Apps ---
cask "1password" if OS.mac?
cask "1password-cli"

# --- tmux ---
brew "tpm"

# --- SSH ---
brew "sshpass"

# --- Add more below ---
