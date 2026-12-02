#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
typed() { grep -qE "$1" .bash_history 2>/dev/null; }
[ -s out.txt ] || fail "out.txt is empty or missing"
[ "$(cat out.txt)" = "$(df --output=fstype . | tail -n 1)" ] || fail "out.txt does not hold the type"
echo right
