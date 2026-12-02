#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
typed() { grep -qE "$1" .bash_history 2>/dev/null; }
[ -s out.txt ] || fail "out.txt is empty"
w=$(addr2line -e app "$(grep -o '0x[0-9a-f]*' crash.log)" | sed 's/.*://; s/ .*//')
[ "$(cat out.txt)" = "$w" ] || fail "out.txt holds: $(cat out.txt)"
echo right
