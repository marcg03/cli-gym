#!/usr/bin/env bash
fail() { echo "failed: $1"; exit 1; }
[ -f head.bin ] || fail "head.bin does not exist yet"
cmp -s head.bin <(dd if=blob.bin bs=16 count=1 status=none) || fail "head.bin is not the first 16 bytes of blob.bin"
echo right
