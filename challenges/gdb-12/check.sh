#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
typed() { grep -qE "$1" .bash_history 2>/dev/null; }
[ -s out.txt ] || fail "out.txt is empty"
[ "$(cat out.txt)" = "$(printf '270\n1\n48\n287\n130\n321\n388\n367')" ] || fail "out.txt holds: $(head -n 3 out.txt)..."
echo right
