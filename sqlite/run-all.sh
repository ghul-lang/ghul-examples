#!/usr/bin/env bash
# Runs the example for native and wasm and checks each prints run.expected.
# Needs ghul, libsqlite3.so.0 and Node.js 24 or later.
set -euo pipefail
cd "$(dirname "$0")"

status=0

for target in native wasm; do
    if ghul run --target "$target" | diff -u run.expected -; then
        echo "$target: same"
    else
        echo "$target: differs"
        status=1
    fi
done

exit $status
