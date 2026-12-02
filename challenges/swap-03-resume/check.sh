#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

want=$(lsblk -ndo MAJ:MIN /dev/vda | tr -d ' ')
[ "$(cat /sys/power/resume)" = "$want" ] || fail "/sys/power/resume is $(cat /sys/power/resume), not $want (vda)"
echo right
