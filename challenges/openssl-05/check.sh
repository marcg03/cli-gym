#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
typed() { grep -qE "$1" .bash_history 2>/dev/null; }
[ -s out.txt ] || fail "out.txt is empty"
for n in shop.gym www.shop.gym api.shop.gym; do grep -q "DNS:$n\b" out.txt || fail "$n is missing"; done
echo right
