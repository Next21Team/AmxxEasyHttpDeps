#!/usr/bin/env bash
source "$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)/common.sh"

log "Building OpenSSL ${OPENSSL_VERSION}"
download "https://github.com/openssl/openssl/releases/download/openssl-${OPENSSL_VERSION}/openssl-${OPENSSL_VERSION}.tar.gz" "openssl-${OPENSSL_VERSION}.tar.gz"
extract "openssl-${OPENSSL_VERSION}.tar.gz" "openssl-${OPENSSL_VERSION}"

cd "$WORK_DIR/openssl-${OPENSSL_VERSION}"
./Configure linux-x86 \
    --prefix="$PREFIX" --openssldir="$PREFIX/ssl" --libdir=lib \
    no-shared no-tests no-apps no-docs \
    -fPIC -m32 -Wa,--noexecstack -Wl,-z,noexecstack
make -j"$JOBS"
make install_sw
