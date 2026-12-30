#!/usr/bin/env bash
# File: /323-copilot/__npm.sh
# ──────────────────────────────────────────────────────────────────────────────
# 📰🌐👨‍✈️ Installing copilot (nvm).
# ──────────────────────────────────────────────────────────────────────────────

# `npm` comes from nvm, which isn't loaded in non interactive shells
if [ -s "${HOME}/.config/nvm/nvm.sh" ]; then
    source "${HOME}/.config/nvm/nvm.sh"
fi

npm install -g @github/copilot
