#!/usr/bin/env bash
# File: /801-docker/_apt.sh
# ──────────────────────────────────────────────────────────────────────────────
# 📰🍊🐳 Installing docker, on Ubuntu (apt).
# Ubuntu's own package lags behind, using Docker's official apt repository.
# ──────────────────────────────────────────────────────────────────────────────

_SSDF_DOCKER_KEYRING='/etc/apt/keyrings/docker.asc'
_SSDF_DOCKER_KEYRING_TMP="$(mktemp)"

# Always refreshing the key, in case Docker replaces it
if curl -fsSL https://download.docker.com/linux/ubuntu/gpg -o "${_SSDF_DOCKER_KEYRING_TMP}"; then
    sudo mkdir -p -m 755 /etc/apt/keyrings
    sudo install -m 644 "${_SSDF_DOCKER_KEYRING_TMP}" "${_SSDF_DOCKER_KEYRING}"
    echo "deb [arch=$(dpkg --print-architecture) signed-by=${_SSDF_DOCKER_KEYRING}] https://download.docker.com/linux/ubuntu $(. /etc/os-release && echo "${VERSION_CODENAME}") stable" \
        | sudo tee /etc/apt/sources.list.d/docker.list > /dev/null
    sudo apt-get update -qq
fi
rm -f "${_SSDF_DOCKER_KEYRING_TMP}"

sudo apt-get -qqy install docker-ce docker-ce-cli containerd.io \
    docker-buildx-plugin docker-compose-plugin

# Allows running docker without sudo (applied on next login)
sudo usermod -aG docker "$(id -un)"
