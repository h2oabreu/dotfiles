#!/usr/bin/env bash
# Bootstrap for macOS and Linux. Both use Homebrew + the Brewfile, then the
# shared pipeline in install-common.sh.
set -euo pipefail

DOTFILES="$(cd "$(dirname "$0")" && pwd)"
export DOTFILES

info()  { printf "\033[1;34m[dotfiles]\033[0m %s\n" "$1"; }
ok()    { printf "\033[1;32m[dotfiles]\033[0m %s\n" "$1"; }
warn()  { printf "\033[1;33m[dotfiles]\033[0m %s\n" "$1"; }
export -f info ok warn

OS="$(uname -s)"

# ─── Linux prerequisites ────────────────────────────────────
# Homebrew on Linux needs a compiler toolchain plus these; zsh is the login
# shell. Skipped when everything is already present, so re-runs don't sudo.
if [[ "$OS" == "Linux" ]]; then
  missing=0
  for cmd in zsh gcc make curl file git; do
    command -v "$cmd" &>/dev/null || missing=1
  done

  if (( missing )); then
    if command -v apt-get &>/dev/null; then
      info "Installing Homebrew prerequisites via apt..."
      sudo apt-get update -qq
      sudo apt-get install -y build-essential procps curl file git zsh
    elif command -v dnf &>/dev/null; then
      info "Installing Homebrew prerequisites via dnf..."
      sudo dnf install -y gcc gcc-c++ make procps-ng curl file git zsh
    else
      warn "No supported package manager found (need apt-get or dnf)"
      exit 1
    fi
  fi
  ok "System prerequisites present"
fi

# ─── Homebrew ───────────────────────────────────────────────
find_brew() {
  local candidate
  for candidate in /opt/homebrew/bin/brew /usr/local/bin/brew \
                   /home/linuxbrew/.linuxbrew/bin/brew "$HOME/.linuxbrew/bin/brew"; do
    [[ -x "$candidate" ]] && { echo "$candidate"; return 0; }
  done
  return 1
}

if ! BREW="$(find_brew)"; then
  info "Installing Homebrew..."
  /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
  BREW="$(find_brew)" || { warn "Homebrew install finished but brew was not found"; exit 1; }
fi
eval "$("$BREW" shellenv)"

info "Installing packages from Brewfile..."
# Non-fatal so symlinks still get created, but the failure is re-reported at the
# end of install-common.sh -- otherwise "Setup complete!" hides missing tools.
DOTFILES_BUNDLE_FAILED=0
if ! HOMEBREW_NO_AUTO_UPDATE=1 brew bundle --file="$DOTFILES/Brewfile"; then
  DOTFILES_BUNDLE_FAILED=1
  warn "brew bundle failed — continuing; missing packages are listed at the end"
fi

# ─── Default shell (Linux; macOS already defaults to zsh) ───
if [[ "$OS" == "Linux" ]]; then
  ZSH_PATH="$(command -v zsh)"
  if [[ "$(getent passwd "$(whoami)" | cut -d: -f7)" != "$ZSH_PATH" ]]; then
    if ! grep -qx "$ZSH_PATH" /etc/shells; then
      info "Adding $ZSH_PATH to /etc/shells..."
      echo "$ZSH_PATH" | sudo tee -a /etc/shells >/dev/null
    fi
    info "Changing default shell to zsh..."
    sudo chsh -s "$ZSH_PATH" "$(whoami)"
    ok "Default shell set to zsh"
  else
    ok "zsh is already the default shell"
  fi
fi

source "$DOTFILES/install-common.sh"
