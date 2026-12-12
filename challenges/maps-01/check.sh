#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

pid=$(pgrep -n -x sleep) || fail "./run is not running"
want=$(awk '$6 ~ /\.so/ { print $6 }' /proc/$pid/maps | sort -u)
[ "$(sort -u out.txt 2>/dev/null)" = "$want" ] || fail "out.txt does not list its libraries"
echo right
