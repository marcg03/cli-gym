#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
want=$(systemctl list-units --no-legend --plain 'serial-getty@*' | awk '{print $1}')
[ -n "$want" ] || fail "no serial getty is running here"
[ "$(cat out.txt 2>/dev/null)" = "$want" ] || fail "out.txt does not hold the serial getty's unit"
echo right
