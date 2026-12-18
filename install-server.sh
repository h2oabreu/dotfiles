#!/usr/bin/env bash
# Kept for muscle memory: Linux now uses the same Homebrew-based bootstrap as macOS.
exec "$(cd "$(dirname "$0")" && pwd)/install.sh" "$@"
