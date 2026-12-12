#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

[ "$(cat out.txt 2>/dev/null)" = /run/current-system/sw/bin/journalctl ] || fail "out.txt does not hold alice's sudo command"
echo right
