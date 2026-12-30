#!/usr/bin/env bash
# File: /313-fzf/__curl.sh
# ──────────────────────────────────────────────────────────────────────────────
# 📰🌐🌸 Installing fzf (curl).
# ──────────────────────────────────────────────────────────────────────────────

_SSDF_TMP_DIR="$(mktemp -d)"
_SSDF_RELEASES="https://github.com/junegunn/fzf/releases"
_SSDF_VERSION="$(basename "$(curl -fsSLI -o /dev/null -w '%{url_effective}' "${_SSDF_RELEASES}/latest")")"
_SSDF_VERSION="${_SSDF_VERSION#v}"
_SSDF_DOWNLOAD="${_SSDF_RELEASES}/download/v${_SSDF_VERSION}"

case "$(uname -m)" in
    aarch64|arm64) _SSDF_ARCH='arm64' ;;
    *) _SSDF_ARCH='amd64' ;;
esac
_SSDF_ARCHIVE="fzf-${_SSDF_VERSION}-linux_${_SSDF_ARCH}.tar.gz"

(
    cd "${_SSDF_TMP_DIR}" \
        && curl -fsSLO "${_SSDF_DOWNLOAD}/${_SSDF_ARCHIVE}" \
        && curl -fsSLo checksums.txt "${_SSDF_DOWNLOAD}/fzf_${_SSDF_VERSION}_checksums.txt" \
        && grep " ${_SSDF_ARCHIVE}\$" checksums.txt | sha256sum -c --quiet - \
        && tar -xzf "${_SSDF_ARCHIVE}" fzf \
        && mkdir -p "${HOME}/.local/bin" \
        && install -m 755 fzf "${HOME}/.local/bin/fzf"
)

rm -rf "${_SSDF_TMP_DIR}"
