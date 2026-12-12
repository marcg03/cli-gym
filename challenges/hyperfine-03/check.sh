#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
typed() { grep -qE "$1" .bash_history 2>/dev/null; }
[ -f out.json ] || fail "out.json is missing"
for n in 1000 10000 100000; do grep -q "sort.sh $n\"" out.json || fail "N = $n is missing"; done
echo right
