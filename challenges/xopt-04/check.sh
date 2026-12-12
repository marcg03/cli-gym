#!/usr/bin/env bash
fail() { echo "failed: $1"; exit 1; }
[ -f part.bin ] || fail "part.bin does not exist yet"
cmp -s part.bin <(tail -c +101 blob.bin | head -c 100) || fail "part.bin is not bytes 100 to 199 of blob.bin"
echo right
