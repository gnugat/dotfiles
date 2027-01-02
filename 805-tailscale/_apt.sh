#!/usr/bin/env bash
# File: /805-tailscale/_apt.sh
# ──────────────────────────────────────────────────────────────────────────────
# 📰🍊🕸️ Installing tailscale and the ssh server, on Ubuntu (apt).
# tailscale is not in Ubuntu's default registry, using its official apt repository.
# ──────────────────────────────────────────────────────────────────────────────

_SSDF_TAILSCALE_URL='https://pkgs.tailscale.com/stable/ubuntu'
_SSDF_TAILSCALE_CODENAME="$(. /etc/os-release && echo "${VERSION_CODENAME}")"
_SSDF_TAILSCALE_KEYRING='/usr/share/keyrings/tailscale-archive-keyring.gpg'
_SSDF_TAILSCALE_KEYRING_TMP="$(mktemp)"

# Always refreshing the key, in case Tailscale replaces it
if curl -fsSL "${_SSDF_TAILSCALE_URL}/${_SSDF_TAILSCALE_CODENAME}.noarmor.gpg" -o "${_SSDF_TAILSCALE_KEYRING_TMP}"; then
    sudo install -m 644 "${_SSDF_TAILSCALE_KEYRING_TMP}" "${_SSDF_TAILSCALE_KEYRING}"
    echo "deb [signed-by=${_SSDF_TAILSCALE_KEYRING}] ${_SSDF_TAILSCALE_URL} ${_SSDF_TAILSCALE_CODENAME} main" \
        | sudo tee /etc/apt/sources.list.d/tailscale.list > /dev/null
    sudo apt-get update -qq
fi
rm -f "${_SSDF_TAILSCALE_KEYRING_TMP}"

sudo apt-get -qqy install tailscale openssh-server
