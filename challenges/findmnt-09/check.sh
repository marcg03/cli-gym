#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

want=$(findmnt -P -o SOURCE,FSTYPE /media/archive)
[ "$(cat out.txt 2>/dev/null)" = "$want" ] || fail "out.txt does not hold the KEY="value" line"
echo right
