#!/usr/bin/env bash
# File: /319-nvm/__curl.sh
# ──────────────────────────────────────────────────────────────────────────────
# 📰🌐🚦 Installing nvm (curl).
# ──────────────────────────────────────────────────────────────────────────────

# The nvm installer uses `~/.nvm` by default, and requires `NVM_DIR` to exist
export NVM_DIR="${HOME}/.config/nvm"
mkdir -p "${NVM_DIR}"

PROFILE=/dev/null \
    bash -c 'curl -o- https://raw.githubusercontent.com/nvm-sh/nvm/v0.40.3/install.sh | bash'
