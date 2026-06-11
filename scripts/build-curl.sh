#!/usr/bin/env bash
source "$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)/common.sh"

log "Building curl ${CURL_VERSION}"
download "https://curl.se/download/curl-${CURL_VERSION}.tar.xz" "curl-${CURL_VERSION}.tar.xz"
extract "curl-${CURL_VERSION}.tar.xz" "curl-${CURL_VERSION}"

cd "$WORK_DIR/curl-${CURL_VERSION}"

# static OpenSSL 3.x makes configure's link probes need pthread/dl
export LIBS="-lpthread -ldl ${LIBS:-}"

./configure \
    --host=i686-pc-linux-gnu --build=i686-pc-linux-gnu --prefix="$PREFIX" \
    --disable-shared --enable-static \
    --with-openssl="$PREFIX" --with-zlib="$PREFIX" --enable-ares="$PREFIX" \
    --enable-http --enable-ftp --enable-proxy --without-ca-bundle --without-ca-path \
    --disable-ldap --disable-ldaps --disable-rtsp --disable-dict --disable-telnet \
    --disable-tftp --disable-pop3 --disable-imap --disable-smtp --disable-gopher \
    --disable-mqtt --disable-smb \
    --without-libpsl --without-libidn2 --without-brotli --without-zstd \
    --without-nghttp2 --without-ngtcp2 --without-librtmp --without-libssh2 \
    --without-libssh --without-libgsasl
make -j"$JOBS"
make install
