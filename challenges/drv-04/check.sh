#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

want=$(udevadm info -q property --property=ID_PATH --value /dev/vda)
[ "$(cat out.txt 2>/dev/null)" = "$want" ] || fail "out.txt does not hold ID_PATH of /dev/vda"
echo right
