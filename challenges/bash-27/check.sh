#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
typed() { grep -qE "$1" .bash_history 2>/dev/null; }
grep -q while count.sh || fail "keep the while loop"
w="total $(cat logs/*.log | grep -c .)"
[ "$(bash count.sh)" = "$w" ] || fail "count.sh prints: $(bash count.sh)"
echo right
