#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

[ "$(cat out.txt 2>/dev/null)" = "$(cat /sys/module/firmware_class/parameters/path)" ] || fail "out.txt does not hold the firmware path"
echo right
