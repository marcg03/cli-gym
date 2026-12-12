#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

want=$(pkaction | grep -c '^org\.freedesktop\.login1\.')
[ "$(cat out.txt 2>/dev/null)" = "$want" ] || fail "out.txt does not hold the number of login1 actions"
echo right
