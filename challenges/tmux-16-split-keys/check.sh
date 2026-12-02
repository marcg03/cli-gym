#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
[ -f panes.txt ] || fail "panes.txt does not exist yet"
[ "$(wc -l < panes.txt)" = 2 ] || fail "panes.txt should list two panes, it lists $(wc -l < panes.txt)"
echo right
