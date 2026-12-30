#!/usr/bin/env bash
# File: /326-gh/_apt.sh
# ──────────────────────────────────────────────────────────────────────────────
# 📰🍊🐙 Installing gh, on Ubuntu (apt).
# gh is not in Ubuntu's default registry, using GitHub's official apt repository.
# ──────────────────────────────────────────────────────────────────────────────

_SSDF_GH_KEYRING='/etc/apt/keyrings/githubcli-archive-keyring.gpg'
_SSDF_GH_KEYRING_TMP="$(mktemp)"

# Always refreshing the key, as GitHub replaces it when it expires (eg 2026-09-05)
if curl -fsSL https://cli.github.com/packages/githubcli-archive-keyring.gpg -o "${_SSDF_GH_KEYRING_TMP}"; then
    sudo mkdir -p -m 755 /etc/apt/keyrings
    sudo install -m 644 "${_SSDF_GH_KEYRING_TMP}" "${_SSDF_GH_KEYRING}"
    echo "deb [arch=$(dpkg --print-architecture) signed-by=${_SSDF_GH_KEYRING}] https://cli.github.com/packages stable main" \
        | sudo tee /etc/apt/sources.list.d/github-cli.list > /dev/null
    sudo apt-get update -qq
fi
rm -f "${_SSDF_GH_KEYRING_TMP}"

sudo apt-get -qqy install gh
