#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

ip -d link show br0 2>/dev/null | grep -q bridge || fail "br0 is not a bridge"
for i in dummy0 dummy1; do
  ip -o link show $i | grep -q 'master br0' || fail "$i is not attached to br0"
done
true
echo right
