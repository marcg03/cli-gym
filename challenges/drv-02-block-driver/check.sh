#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

want=$(basename "$(readlink /sys/block/vda/device/driver)")
[ "$(cat out.txt 2>/dev/null)" = "$want" ] || fail "out.txt does not hold the driver of /dev/vda"
echo right
