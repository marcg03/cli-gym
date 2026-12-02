#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

id=$(cat out.txt 2>/dev/null)
[ -n "$id" ] && loginctl list-sessions --no-legend | awk '{ print $1 }' | grep -qx "$id" || fail "out.txt does not hold a session ID"
echo right
