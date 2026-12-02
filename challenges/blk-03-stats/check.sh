#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

want=$(awk '{ print $1 }' /sys/block/vda/stat)
[ "$(cat out.txt 2>/dev/null)" = "$want" ] || fail "out.txt does not hold vda's completed reads"
echo right
