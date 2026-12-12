#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

want=$(lsblk -bndo SIZE /dev/vda)
[ "$(cat out.txt 2>/dev/null)" = "$want" ] || fail "out.txt does not hold vda's size in bytes"
echo right
