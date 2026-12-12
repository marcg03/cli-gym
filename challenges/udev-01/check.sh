#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

want=/dev/disk/by-uuid/$(blkid -s UUID -o value /dev/vda)
[ "$(cat out.txt 2>/dev/null)" = "$want" ] || fail "out.txt does not hold the by-uuid path of /dev/vda"
echo right
