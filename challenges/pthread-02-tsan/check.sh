#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

[ "$(cat out.txt 2>/dev/null)" = "$(grep -n 'counter++' counter.c | cut -d: -f1)" ] || fail "out.txt does not hold the line of the race"
echo right
