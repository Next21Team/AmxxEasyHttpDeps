#!/usr/bin/env bash
source "$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)/common.sh"

log "Assembling artifacts"
rm -rf "$ARTIFACTS_DIR"

copy_lib() { mkdir -p "$ARTIFACTS_DIR/$1/include" "$ARTIFACTS_DIR/$1/lib"; }

copy_lib zlib
cp -a "$PREFIX/include/zlib.h" "$PREFIX/include/zconf.h" "$ARTIFACTS_DIR/zlib/include/"
cp -a "$PREFIX/lib/libz.a" "$ARTIFACTS_DIR/zlib/lib/"

copy_lib openssl
cp -a "$PREFIX/include/openssl" "$ARTIFACTS_DIR/openssl/include/"
cp -a "$PREFIX/lib/libssl.a" "$PREFIX/lib/libcrypto.a" "$ARTIFACTS_DIR/openssl/lib/"

copy_lib cares
cp -a "$PREFIX"/include/ares*.h "$ARTIFACTS_DIR/cares/include/"
cp -a "$PREFIX/lib/libcares.a" "$ARTIFACTS_DIR/cares/lib/"

copy_lib curl
cp -a "$PREFIX/include/curl" "$ARTIFACTS_DIR/curl/include/"
cp -a "$PREFIX/lib/libcurl.a" "$ARTIFACTS_DIR/curl/lib/"

cat > "$ARTIFACTS_DIR/VERSIONS.txt" <<EOF
zlib ${ZLIB_VERSION}
openssl ${OPENSSL_VERSION}
c-ares ${CARES_VERSION}
curl ${CURL_VERSION}
EOF

log "Artifacts ready in $ARTIFACTS_DIR"
find "$ARTIFACTS_DIR" -name '*.a' -printf '  %p (%s bytes)\n'
