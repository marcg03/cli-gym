#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

want=$(dmesg | sed -n 's/.*RIP: [0-9a-f]*:\([a-zA-Z0-9_]*\)+.*/\1/p' | head -1)
[ "$(cat out.txt 2>/dev/null)" = "$want" ] || fail "out.txt does not hold the function the warning came from"
echo right
