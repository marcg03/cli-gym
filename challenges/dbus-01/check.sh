#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

want=$(busctl list --no-legend | awk '$1 == "org.freedesktop.login1" { print $2 }')
[ "$(cat out.txt 2>/dev/null)" = "$want" ] || fail "out.txt does not hold the PID behind org.freedesktop.login1"
echo right
