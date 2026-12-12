#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

[ "$(cat out.txt 2>/dev/null)" = "$(getent passwd alice | cut -d: -f6)" ] || fail "out.txt does not hold alice's home"
echo right
