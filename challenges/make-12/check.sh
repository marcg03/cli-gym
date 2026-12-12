#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
typed() { grep -qE "$1" .bash_history 2>/dev/null; }
grep -q '^NAME = world' Makefile || fail "keep NAME = world"
[ "$(make -s show 2>&1)" = "hello gym" ] || fail "make show prints: $(make -s show 2>&1)"
echo right
