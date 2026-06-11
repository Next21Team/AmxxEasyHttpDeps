set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
ROOT_DIR="$(cd "$SCRIPT_DIR/.." && pwd)"
# shellcheck disable=SC1091
source "$ROOT_DIR/versions.env"

WORK_DIR="${WORK_DIR:-$ROOT_DIR/work}"
DOWNLOAD_DIR="${DOWNLOAD_DIR:-$WORK_DIR/downloads}"
PREFIX="${PREFIX:-$WORK_DIR/prefix}"
ARTIFACTS_DIR="${ARTIFACTS_DIR:-$ROOT_DIR/artifacts}"
JOBS="${JOBS:-$(nproc 2>/dev/null || echo 2)}"

mkdir -p "$WORK_DIR" "$DOWNLOAD_DIR" "$PREFIX/lib" "$PREFIX/include"

# i386, PIC, non-exec-stack (glibc 2.41+), built against the 14.04 glibc (2.19)
export CC="${CC:-gcc}"
export CXX="${CXX:-g++}"
export CFLAGS="-m32 -fPIC -O2 -Wa,--noexecstack ${CFLAGS:-}"
export CXXFLAGS="-m32 -fPIC -O2 -Wa,--noexecstack ${CXXFLAGS:-}"
export LDFLAGS="-m32 -Wl,-z,noexecstack -L${PREFIX}/lib ${LDFLAGS:-}"
export CPPFLAGS="-I${PREFIX}/include ${CPPFLAGS:-}"
export PKG_CONFIG_PATH="${PREFIX}/lib/pkgconfig:${PKG_CONFIG_PATH:-}"

log() { echo ""; echo "==== [$(date +%H:%M:%S)] $* ===="; }

download() {
    local url="$1" out="$2"
    if [ -f "$DOWNLOAD_DIR/$out" ]; then log "Using cached $out"; return 0; fi
    log "Downloading $out"
    wget -q -O "$DOWNLOAD_DIR/$out.part" "$url"
    mv "$DOWNLOAD_DIR/$out.part" "$DOWNLOAD_DIR/$out"
}

extract() {
    rm -rf "$WORK_DIR/$2"
    tar -xf "$DOWNLOAD_DIR/$1" -C "$WORK_DIR"
}
