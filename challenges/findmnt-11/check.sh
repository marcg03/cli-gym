#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

want=$(findmnt -D -n -o SIZE /scratch)
[ "$(cat out.txt 2>/dev/null)" = "$want" ] || fail "out.txt does not hold /scratch's size"
echo right
