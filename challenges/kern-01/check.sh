#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

[ "$(cat out.txt 2>/dev/null)" = "$(cat /proc/cmdline)" ] || fail "out.txt does not hold the kernel command line"
echo right
