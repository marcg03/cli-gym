#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
[ "$(cat out.txt 2>/dev/null)" = "$(fgconsole)" ] || fail "out.txt does not hold the number of the shown VT"
echo right
