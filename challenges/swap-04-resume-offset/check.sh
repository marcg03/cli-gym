#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

want=$(filefrag -v /mnt/swapfile | awk '$1 == "0:" { sub(/\.\./, "", $4); print $4 }')
[ "$(cat out.txt 2>/dev/null)" = "$want" ] || fail "out.txt does not hold the resume offset of /mnt/swapfile"
echo right
