#!/usr/bin/env bash
# File: /605-tailscale/install.sh
# ──────────────────────────────────────────────────────────────────────────────
# 🕸️ Tailscale
# ──────────────────────────────────────────────────────────────────────────────

_SSDF_PACKAGE_DIR="$(dirname "$(readlink -f "${BASH_SOURCE[0]:-$0}")")"
SSDF_ROOT_DIR="$(realpath "${_SSDF_PACKAGE_DIR}/..")"
source "${SSDF_ROOT_DIR}/000-_ssdf/functions.sh"

_SSDF_PACKAGE_NAME="tailscale"

_ssdf_echo_section_title "Installing ${_SSDF_PACKAGE_NAME}..."

## ─────────────────────────────────────────────────────────────────────────────
## 📦 Call to `./_<package-manager>.sh` script.
## ─────────────────────────────────────────────────────────────────────────────

_ssdf_select_package_manager
_ssdf_install_with_package_manager "${_SSDF_PACKAGE_DIR}" "${SSDF_PACKAGE_MANAGER}"

## ─────────────────────────────────────────────────────────────────────────────
## 🔗 Symbolic links.
## ─────────────────────────────────────────────────────────────────────────────

## ~/.ssh/config isn't symlinked, as OrbStack also writes in it
mkdir -p "${HOME}/.ssh/config.d"
chmod 700 "${HOME}/.ssh"
ln -nsf \
    "${_SSDF_PACKAGE_DIR}/config/ssh/blackadder.conf" \
    "${HOME}/.ssh/config.d/blackadder.conf"

## ─────────────────────────────────────────────────────────────────────────────
## ➕ Additional config / install
## ─────────────────────────────────────────────────────────────────────────────

## Added at the top: after a `Host` block, the Include would only apply to that host
_SSDF_SSH_CONFIG="${HOME}/.ssh/config"
_ssdf_ensure_file_is_created "${_SSDF_SSH_CONFIG}"
if ! grep -qF 'Include config.d/*.conf' "${_SSDF_SSH_CONFIG}"; then
    _SSDF_SSH_CONFIG_CONTENT="$(cat "${_SSDF_SSH_CONFIG}")"
    printf 'Include config.d/*.conf\n\n%s\n' "${_SSDF_SSH_CONFIG_CONTENT}" > "${_SSDF_SSH_CONFIG}"
fi

_ssdf_echo_success "${_SSDF_PACKAGE_NAME} installed"

## ─────────────────────────────────────────────────────────────────────────────
## 🧹 Cleaning up local variables
## ─────────────────────────────────────────────────────────────────────────────

_ssdf_unset_envvars
