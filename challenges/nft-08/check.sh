#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

s=$(nft list set inet filter blocked 2>/dev/null) || fail "there is no set blocked in inet filter"
echo "$s" | grep -q 'type ipv4_addr' || fail "blocked is not a set of ipv4_addr"
for a in 10.0.0.5 10.0.0.6; do echo "$s" | grep -q "$a" || fail "blocked does not hold $a"; done
nft list chain inet filter input | grep -q 'ip saddr @blocked drop' || fail "no rule ip saddr @blocked drop in input"
echo right
