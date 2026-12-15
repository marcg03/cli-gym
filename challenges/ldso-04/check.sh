#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
[ "$(stat -c %a report)" = 644 ] || fail "report's permissions changed"
[ "$(cat out.txt 2>/dev/null)" = "q3 total: 1874" ] || fail "out.txt holds: $(cat out.txt 2>/dev/null)"
echo right
