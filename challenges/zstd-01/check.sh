#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

[ -f big.log.zst ] || fail "big.log.zst does not exist yet"
[ -e big.log ] && fail "big.log should be replaced, not kept"
zstd -dc < big.log.zst 2>/dev/null | head -n 1 | grep -qx 'request 0 ok' || fail "big.log.zst does not hold big.log"
echo right
