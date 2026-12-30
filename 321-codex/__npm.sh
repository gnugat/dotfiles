#!/usr/bin/env bash
# File: /321-codex/__npm.sh
# ──────────────────────────────────────────────────────────────────────────────
# 📰🌐⌘ Installing codex (nvm).
# ──────────────────────────────────────────────────────────────────────────────

# `npm` comes from nvm, which isn't loaded in non interactive shells
if [ -s "${HOME}/.config/nvm/nvm.sh" ]; then
    source "${HOME}/.config/nvm/nvm.sh"
fi

npm install -g @openai/codex
