#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

[ "$(cat out.txt 2>/dev/null)" = "LABEL=archive" ] || fail "out.txt does not hold the device fstab gives for /media/old"
echo right
