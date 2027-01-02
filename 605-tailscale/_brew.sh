#!/usr/bin/env bash
# File: /605-tailscale/_brew.sh
# ──────────────────────────────────────────────────────────────────────────────
# 📰🍏🕸️ Installing tailscale, on Mac OS (brew).
# ──────────────────────────────────────────────────────────────────────────────

HOMEBREW_NO_ENV_HINTS=1 brew install -q --cask tailscale-app
