#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
typed() { grep -qE "$1" .bash_history 2>/dev/null; }
o=$(bash ping.sh 2>&1)
[ "$o" = "$(printf 'ping web1\nping db1\nping cache1')" ] || fail "ping.sh prints: $o"
echo right
