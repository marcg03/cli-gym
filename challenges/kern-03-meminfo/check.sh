#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

want=$(awk '/^MemTotal:/ { print $2 }' /proc/meminfo)
[ "$(cat out.txt 2>/dev/null)" = "$want" ] || fail "out.txt does not hold MemTotal"
echo right
