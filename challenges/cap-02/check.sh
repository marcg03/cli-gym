#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

want=$(getcap /root/pinger | awk '{ print $2 }')
[ "$(cat out.txt 2>/dev/null)" = "$want" ] || fail "out.txt does not hold pinger's capabilities"
echo right
