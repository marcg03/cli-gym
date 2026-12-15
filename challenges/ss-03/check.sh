#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
[ -s out.txt ] || fail "out.txt is empty"
want=$(ss -Hlun)
[ "$(cat out.txt)" = "$want" ] || { echo "failed: out.txt doesn't hold that list yet. It holds:"; cat out.txt; exit 1; }
echo right
