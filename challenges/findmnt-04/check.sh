#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

want=$(findmnt -n -o SOURCE /media/archive)
[ "$(cat out.txt 2>/dev/null)" = "$want" ] || fail "out.txt does not hold the device of /media/archive"
echo right
