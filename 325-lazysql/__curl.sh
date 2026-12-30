#!/usr/bin/env bash
# File: /325-lazysql/__curl.sh
# ──────────────────────────────────────────────────────────────────────────────
# 📰🌐🗃️ Installing lazysql (curl).
# ──────────────────────────────────────────────────────────────────────────────

_SSDF_TMP_DIR="$(mktemp -d)"
_SSDF_RELEASES="https://github.com/jorgerojas26/lazysql/releases"
_SSDF_VERSION="$(basename "$(curl -fsSLI -o /dev/null -w '%{url_effective}' "${_SSDF_RELEASES}/latest")")"
_SSDF_VERSION="${_SSDF_VERSION#v}"
_SSDF_DOWNLOAD="${_SSDF_RELEASES}/download/v${_SSDF_VERSION}"

case "$(uname -m)" in
    aarch64|arm64) _SSDF_ARCH='arm64' ;;
    *) _SSDF_ARCH='x86_64' ;;
esac
_SSDF_ARCHIVE="lazysql_Linux_${_SSDF_ARCH}.tar.gz"

(
    cd "${_SSDF_TMP_DIR}" \
        && curl -fsSLO "${_SSDF_DOWNLOAD}/${_SSDF_ARCHIVE}" \
        && curl -fsSLo checksums.txt "${_SSDF_DOWNLOAD}/lazysql_${_SSDF_VERSION}_checksums.txt" \
        && grep " ${_SSDF_ARCHIVE}\$" checksums.txt | sha256sum -c --quiet - \
        && tar -xzf "${_SSDF_ARCHIVE}" lazysql \
        && mkdir -p "${HOME}/.local/bin" \
        && install -m 755 lazysql "${HOME}/.local/bin/lazysql"
)

rm -rf "${_SSDF_TMP_DIR}"
