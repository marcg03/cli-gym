#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

want=$(journalctl -b -1 -u backup -o cat)
[ -n "$want" ] || fail "the journal has no earlier boots: gym restart"
[ "$(cat out.txt 2>/dev/null)" = "$want" ] || fail "out.txt does not hold backup's messages from boot -1"
echo right
