#!/usr/bin/env bash
set -euo pipefail
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

bash "$SCRIPT_DIR/build-zlib.sh"
bash "$SCRIPT_DIR/build-openssl.sh"
bash "$SCRIPT_DIR/build-cares.sh"
bash "$SCRIPT_DIR/build-curl.sh"
bash "$SCRIPT_DIR/assemble.sh"
