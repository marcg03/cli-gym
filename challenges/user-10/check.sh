#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
[ "$(cat out.txt 2>/dev/null)" = backup ] || fail "out.txt does not hold the other account with alice's uid"
echo right
