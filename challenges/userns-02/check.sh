#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

[ "$(cat out.txt 2>/dev/null)" = 101000 ] || fail "out.txt does not hold the machine uid of uid 1000"
echo right
