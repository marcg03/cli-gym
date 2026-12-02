#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
[ -f windows.txt ] || fail "windows.txt does not exist yet"
[ "$(wc -l < windows.txt)" = 2 ] || fail "windows.txt should list two windows, it lists $(wc -l < windows.txt)"
echo right
