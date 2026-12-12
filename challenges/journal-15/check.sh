#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

want=$(journalctl -b -1 -o cat | grep 'Startup finished')
[ -n "$want" ] || fail "the journal has no earlier boots: gym restart"
[ "$(cat out.txt 2>/dev/null)" = "$want" ] || fail "out.txt does not hold the startup line of boot -1"
echo right
