#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

want=$(lsblk -nro TYPE /dev/vda | grep -c part)
[ "$(cat out.txt 2>/dev/null)" = "$want" ] || fail "out.txt does not hold the number of partitions on vda"
echo right
