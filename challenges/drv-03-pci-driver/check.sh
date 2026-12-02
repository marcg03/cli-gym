#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

dev=$(readlink -f /sys/block/vda/device/..)
want=$(basename "$(readlink "$dev/driver")")
[ "$(cat out.txt 2>/dev/null)" = "$want" ] || fail "out.txt does not hold the driver of the PCI device"
echo right
