#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
act() { systemctl is-active "$1" 2>/dev/null; }
[ -s out.txt ] || fail "out.txt is empty"
[ "$(cat out.txt)" = "$(systemctl list-dependencies --reverse --plain db.service)" ] || { echo "failed: out.txt doesn't hold that list yet. It holds:"; cat out.txt; exit 1; }
echo right
