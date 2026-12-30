#!/usr/bin/env bash
# File: /207-gnupg/install.sh
# ──────────────────────────────────────────────────────────────────────────────
# 🔐 GPG
# ──────────────────────────────────────────────────────────────────────────────

_SSDF_PACKAGE_DIR="$(dirname "$(readlink -f "${BASH_SOURCE[0]:-$0}")")"
SSDF_ROOT_DIR="$(realpath "${_SSDF_PACKAGE_DIR}/..")"
source "${SSDF_ROOT_DIR}/000-_ssdf/functions.sh"

_SSDF_PACKAGE_NAME="gnupg"

_ssdf_echo_section_title "Installing ${_SSDF_PACKAGE_NAME}..."

## ─────────────────────────────────────────────────────────────────────────────
## 📦 Call to `./_<package-manager>.sh` script.
## ─────────────────────────────────────────────────────────────────────────────

_ssdf_select_package_manager
_ssdf_install_with_package_manager "${_SSDF_PACKAGE_DIR}" "${SSDF_PACKAGE_MANAGER}"

## ─────────────────────────────────────────────────────────────────────────────
## 🔗 Symbolic links.
## ─────────────────────────────────────────────────────────────────────────────

mkdir -p "${HOME}/.config/gnupg"
chmod 700 "${HOME}/.config/gnupg"
ln -nsf \
    "${_SSDF_PACKAGE_DIR}/config/envvars.gnupg.sh" \
    "${HOME}/.config/gnupg/envvars.gnupg.sh"

## `gpg-agent.conf` uses pinentry-mac, elsewhere we rely on the system's pinentry
_SSDF_GPG_AGENT_CONFIG_FILE='gpg-agent.conf'
if [ "Darwin" != "$(uname)" ]; then
    _SSDF_GPG_AGENT_CONFIG_FILE='gpg-agent.linux.conf'
fi
ln -nsf \
    "${_SSDF_PACKAGE_DIR}/config/${_SSDF_GPG_AGENT_CONFIG_FILE}" \
    "${HOME}/.config/gnupg/gpg-agent.conf"

## Directories (eg `private-keys-v1.d`) need `x`, or gpg can't open the keys
find "${HOME}/.config/gnupg" -type d -exec chmod 700 {} +
find "${HOME}/.config/gnupg" -type f -exec chmod 600 {} +

## ─────────────────────────────────────────────────────────────────────────────
## ➕ Additional config / install
## ─────────────────────────────────────────────────────────────────────────────

_ssdf_append_source \
    "${HOME}/.config/shell/envvars.local.sh" \
    "${HOME}/.config/gnupg/envvars.gnupg.sh"

_ssdf_echo_success "${_SSDF_PACKAGE_NAME} installed"

## ─────────────────────────────────────────────────────────────────────────────
## 🧹 Cleaning up local variables
## ─────────────────────────────────────────────────────────────────────────────

_ssdf_unset_envvars
