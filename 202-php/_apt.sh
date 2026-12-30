#!/usr/bin/env bash
# File: /202-php/_apt.sh
# ─────────────────────────────────────────────────────────────────────────────
# 📰🍊🐘 Installing php, on Ubuntu (apt).
# ─────────────────────────────────────────────────────────────────────────────

sudo apt-get -qqy install \
    "php${SSDF_PHP_VERSION}" \
    "php${SSDF_PHP_VERSION}"-{bcmath,cli,curl,dev,fpm,intl,mbstring,pgsql,xml,zip} \
    autoconf automake libtool m4 make gcc # for PIE
