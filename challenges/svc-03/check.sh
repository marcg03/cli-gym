#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

[ "$(cat out.txt 2>/dev/null)" = storage-7 ] || fail "out.txt does not hold the host backup could not reach"
echo right
