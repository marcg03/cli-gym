#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

pid=$(pgrep -n -x sleep) || fail "./run is not running"
[ "$(cat out.txt 2>/dev/null)" = "$(awk '/^VmRSS/ { print $2 }' /proc/$pid/status)" ] || fail "out.txt does not hold its RSS in KiB"
echo right
