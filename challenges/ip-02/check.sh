#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
[ -s out.txt ] || fail "out.txt is empty"
want=$(ip -4 -o addr show dev lo | awk '{print $4}')
[ "$(cat out.txt)" = "$want" ] || { echo "failed: out.txt doesn't hold those addresses yet. It holds:"; cat out.txt; exit 1; }
echo right
