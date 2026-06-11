#!/usr/bin/env bash
source "$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)/common.sh"

log "Building c-ares ${CARES_VERSION}"
download "https://github.com/c-ares/c-ares/releases/download/v${CARES_VERSION}/c-ares-${CARES_VERSION}.tar.gz" "c-ares-${CARES_VERSION}.tar.gz"
extract "c-ares-${CARES_VERSION}.tar.gz" "c-ares-${CARES_VERSION}"

cd "$WORK_DIR"
rm -rf build-cares
cmake -S "c-ares-${CARES_VERSION}" -B build-cares \
    -DCMAKE_BUILD_TYPE=Release -DCMAKE_INSTALL_PREFIX="$PREFIX" -DCMAKE_INSTALL_LIBDIR=lib \
    -DCARES_STATIC=ON -DCARES_SHARED=OFF -DCARES_STATIC_PIC=ON \
    -DCARES_BUILD_TESTS=OFF -DCARES_BUILD_TOOLS=OFF \
    -DCMAKE_C_FLAGS="-m32 -fPIC -O2 -Wa,--noexecstack" -DCMAKE_EXE_LINKER_FLAGS="-m32"
cmake --build build-cares -j "$JOBS"
cmake --install build-cares
