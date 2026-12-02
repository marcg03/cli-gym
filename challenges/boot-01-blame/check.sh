#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

want=$(systemd-analyze blame --no-pager | awk 'NR == 1 { print $2 }')
[ "$(cat out.txt 2>/dev/null)" = "$want" ] || fail "out.txt does not hold the slowest unit"
echo right
