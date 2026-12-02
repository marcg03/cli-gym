#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

want=$(LD_LIBRARY_PATH=/root/lib ./report 2>/dev/null)
[ "$(cat out.txt 2>/dev/null)" = "$want" ] || fail "out.txt does not hold what report prints"
echo right
