#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
typed() { grep -qE "$1" .bash_history 2>/dev/null; }
got=$(cat out.txt 2>/dev/null)
[ "$got" = "$(date "+%F %R")" ] || [ "$got" = "$(date -d "1 min ago" "+%F %R")" ] || fail "out.txt holds $got"
echo right
