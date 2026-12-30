#!/usr/bin/env bash
# File: /322-gemini-cli/__npm.sh
# ──────────────────────────────────────────────────────────────────────────────
# 📰🌐♊ Installing gemini-cli (nvm).
# ──────────────────────────────────────────────────────────────────────────────

# `npm` comes from nvm, which isn't loaded in non interactive shells
if [ -s "${HOME}/.config/nvm/nvm.sh" ]; then
    source "${HOME}/.config/nvm/nvm.sh"
fi

npm install -g @google/gemini-cli
