#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
typed() { grep -qE "$1" .bash_history 2>/dev/null; }
grep -q "^\.PHONY:.*clean" Makefile || fail "clean is not phony"
make -n clean | grep -q "rm -f" || fail "make clean still does nothing"
echo right
