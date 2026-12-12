#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

[ -f big.log.gz ] || fail "big.log.gz does not exist yet"
[ -e big.log ] && fail "big.log should be replaced, not kept"
zcat big.log.gz 2>/dev/null | head -n 1 | grep -qx 'request 0 ok' || fail "big.log.gz does not hold big.log"
echo right
