#!/usr/bin/env bash
# File: /323-copilot/install.sh
# ──────────────────────────────────────────────────────────────────────────────
# 👨‍✈️ copilot
# ──────────────────────────────────────────────────────────────────────────────

_SSDF_PACKAGE_DIR="$(dirname "$(readlink -f "${BASH_SOURCE[0]:-$0}")")"
SSDF_ROOT_DIR="$(realpath "${_SSDF_PACKAGE_DIR}/..")"
source "${SSDF_ROOT_DIR}/000-_ssdf/functions.sh"

_SSDF_PACKAGE_NAME="copilot"

_ssdf_echo_section_title "Installing ${_SSDF_PACKAGE_NAME}..."

## ─────────────────────────────────────────────────────────────────────────────
## 📦 Call to `./_<package-manager>.sh` script.
## ─────────────────────────────────────────────────────────────────────────────

_ssdf_select_package_manager
_ssdf_install_with_package_manager "${_SSDF_PACKAGE_DIR}" "${SSDF_PACKAGE_MANAGER}"

## ─────────────────────────────────────────────────────────────────────────────
## 🔗 Symbolic links.
## ─────────────────────────────────────────────────────────────────────────────

mkdir -p "${HOME}/.copilot"
ln -nsf \
    "${_SSDF_PACKAGE_DIR}/config/settings.json" \
    "${HOME}/.copilot/settings.json"
### Same global instructions as Claude Code
ln -nsf \
    "${SSDF_ROOT_DIR}/320-claude/config/CLAUDE.md" \
    "${HOME}/.copilot/copilot-instructions.md"

## ─────────────────────────────────────────────────────────────────────────────
## ➕ Additional config / install
## ─────────────────────────────────────────────────────────────────────────────

### `npx` comes from nvm, which isn't loaded in non interactive shells
if [ -s "${HOME}/.config/nvm/nvm.sh" ]; then
    source "${HOME}/.config/nvm/nvm.sh"
fi

### 🧠 Skills (https://github.com/mattpocock/skills), into ~/.agents/skills
npx -y skills@latest add mattpocock/skills --global --agent github-copilot --skill '*' --yes

_ssdf_echo_success "${_SSDF_PACKAGE_NAME} installed"

## ─────────────────────────────────────────────────────────────────────────────
## 🧹 Cleaning up local variables
## ─────────────────────────────────────────────────────────────────────────────

_ssdf_unset_envvars
