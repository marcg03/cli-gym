#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
typed() { grep -qE "$1" .bash_history 2>/dev/null; }
[ -s out.txt ] || fail "out.txt is empty"
[ "$(cat out.txt)" = "{42, 68, 18, 47, 36, 87, 71, 57, 69, 31, 22, 2}" ] || fail "out.txt holds: $(cat out.txt)"
echo right
