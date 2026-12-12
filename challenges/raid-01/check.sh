#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

want=$(awk '/^md0/ { print $4 }' /proc/mdstat)
[ "$(cat out.txt 2>/dev/null)" = "$want" ] || fail "out.txt does not hold md0's RAID level"
echo right
