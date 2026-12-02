#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

want=$(getent hosts cache.internal | awk '{ print $1 }')
[ "$(cat out.txt 2>/dev/null)" = "$want" ] || fail "out.txt does not hold cache.internal's address"
echo right
