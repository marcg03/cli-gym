#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

want=$(ip -4 -o addr show lab7 | awk '{ print $4 }' | cut -d/ -f1)
[ "$(cat out.txt 2>/dev/null)" = "$want" ] || fail "out.txt does not hold lab7's address"
echo right
