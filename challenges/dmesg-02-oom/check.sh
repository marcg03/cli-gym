#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
typed() { grep -qE "$1" .bash_history 2>/dev/null; }
[ -s out.txt ] || fail "out.txt is empty"
dmesg | grep -q "Killed process" || fail "no OOM kill in the log yet: wait a moment"
[ "$(cat out.txt 2>/dev/null)" = python3 ] || fail "out.txt holds: $(cat out.txt)"
echo right
