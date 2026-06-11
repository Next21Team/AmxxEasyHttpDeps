#!/usr/bin/env bash
# Ubuntu 14.04's TLS is too old to reach github.com / curl.se; fetch on the host.
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
ROOT_DIR="$(cd "$SCRIPT_DIR/.." && pwd)"
# shellcheck disable=SC1091
source "$ROOT_DIR/versions.env"

DOWNLOAD_DIR="$ROOT_DIR/work/downloads"
CMAKE_DIR="$ROOT_DIR/work/cmake"
mkdir -p "$DOWNLOAD_DIR"

fetch() {
    if [ -f "$DOWNLOAD_DIR/$2" ]; then echo "cached  $2"; return 0; fi
    echo "fetch   $1"
    curl -fSL --retry 3 --retry-delay 2 -o "$DOWNLOAD_DIR/$2.part" "$1"
    mv "$DOWNLOAD_DIR/$2.part" "$DOWNLOAD_DIR/$2"
}

fetch "https://github.com/madler/zlib/archive/refs/tags/v${ZLIB_VERSION}.tar.gz" "zlib-${ZLIB_VERSION}.tar.gz"
fetch "https://github.com/openssl/openssl/releases/download/openssl-${OPENSSL_VERSION}/openssl-${OPENSSL_VERSION}.tar.gz" "openssl-${OPENSSL_VERSION}.tar.gz"
fetch "https://github.com/c-ares/c-ares/releases/download/v${CARES_VERSION}/c-ares-${CARES_VERSION}.tar.gz" "c-ares-${CARES_VERSION}.tar.gz"
fetch "https://curl.se/download/curl-${CURL_VERSION}.tar.xz" "curl-${CURL_VERSION}.tar.xz"

if [ ! -x "$CMAKE_DIR/bin/cmake" ]; then
    fetch "https://github.com/Kitware/CMake/releases/download/v${CMAKE_VERSION}/cmake-${CMAKE_VERSION}-linux-x86_64.tar.gz" "cmake-${CMAKE_VERSION}-linux-x86_64.tar.gz"
    mkdir -p "$CMAKE_DIR"
    tar -xzf "$DOWNLOAD_DIR/cmake-${CMAKE_VERSION}-linux-x86_64.tar.gz" -C "$CMAKE_DIR" --strip-components=1
fi
