#!/usr/bin/env bash
# Runs the example natively and checks it prints run.expected. Needs ghul-cli and
# the system's zlib, which nearly every Linux has installed (see README.md).
set -euo pipefail
cd "$(dirname "$0")"

mkdir -p build
ghul run --target native > build/native.out || true

if diff -u run.expected build/native.out; then
    echo "native: same"
else
    echo "native: differs"
    exit 1
fi
