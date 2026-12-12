#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
typed() { grep -qE "$1" .bash_history 2>/dev/null; }
o=$(bash fetch.sh 2>&1)
[ "$o" = "fetch failed" ] || fail "fetch.sh prints: $o"
echo right
