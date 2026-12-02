#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
typed() { grep -qE "$1" .bash_history 2>/dev/null; }
[ -x score ] || fail "score does not exist yet"
file score | grep -q "with debug_info" || fail "score has no debug info"
echo right
