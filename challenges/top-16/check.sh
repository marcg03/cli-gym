#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
want=$(pgrep -f '/tmp/zoo/spawner' | head -1)
[ "$(tr -d ' ' < out.txt 2>/dev/null)" = "$want" ] || fail "out.txt holds: $(cat out.txt 2>/dev/null)"
echo right
