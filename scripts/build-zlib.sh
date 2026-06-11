#!/usr/bin/env bash
source "$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)/common.sh"

log "Building zlib ${ZLIB_VERSION}"
download "https://github.com/madler/zlib/archive/refs/tags/v${ZLIB_VERSION}.tar.gz" "zlib-${ZLIB_VERSION}.tar.gz"
extract "zlib-${ZLIB_VERSION}.tar.gz" "zlib-${ZLIB_VERSION}"

cd "$WORK_DIR/zlib-${ZLIB_VERSION}"
./configure --static --prefix="$PREFIX"
make -j"$JOBS"
make install
