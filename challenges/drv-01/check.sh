#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

want=$(ls /sys/bus/pci/devices | wc -l)
[ "$(cat out.txt 2>/dev/null)" = "$want" ] || fail "out.txt does not hold the number of PCI devices"
echo right
