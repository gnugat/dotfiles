#!/usr/bin/env bash
# File: /313-fzf/_apt.sh
# ──────────────────────────────────────────────────────────────────────────────
# 📰🍊🌸 Installing fzf, on Ubuntu (apt).
# The apt version is too old (0.44 on Ubuntu 24.04): `--zsh` needs 0.48,
# and the `selected-bg` colour needs 0.52, so doing it manually with curl.
# ──────────────────────────────────────────────────────────────────────────────

_SSDF_PACKAGE_DIR="$(dirname "$(readlink -f "${BASH_SOURCE[0]:-$0}")")"

source "${_SSDF_PACKAGE_DIR}/__curl.sh"
