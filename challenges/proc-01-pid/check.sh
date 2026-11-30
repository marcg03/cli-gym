#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

[ -f out.txt ] || fail "out.txt does not exist yet"
[ "$(cat out.txt)" = "$(pgrep -x hog)" ] || fail "out.txt does not hold hog's PID"
echo right
