#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
act() { systemctl is-active "$1" 2>/dev/null; }
[ -s out.txt ] || fail "out.txt is empty"
[ "$(cat out.txt)" = "$(journalctl -t nightly-backup -o cat)" ] || { echo "failed: out.txt doesn't hold those messages yet. It holds:"; cat out.txt; exit 1; }
echo right
