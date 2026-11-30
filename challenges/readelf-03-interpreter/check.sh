#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
typed() { grep -qE "$1" .bash_history 2>/dev/null; }
want=$(readelf -l agent | sed -n "s/.*interpreter: \(.*\)\]/\1/p")
[ -n "$want" ] && [ "$(cat out.txt 2>/dev/null)" = "$want" ] || fail "out.txt holds: $(cat out.txt)"
echo right
