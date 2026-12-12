#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
typed() { grep -qE "$1" .bash_history 2>/dev/null; }
[ "$(make -s list 2>&1 | tr '\n' ' ')" = "a.txt b.txt " ] || fail "make list prints: $(make -s list 2>&1 | tr '\n' ' ')"
echo right
