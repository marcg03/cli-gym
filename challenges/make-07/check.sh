#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
typed() { grep -qE "$1" .bash_history 2>/dev/null; }
[ -f Makefile ] || fail "Makefile does not exist yet"
rm -f hello
make -s >/dev/null 2>&1 || fail "make fails"
[ "$(./hello 2>/dev/null)" = "hello from make" ] || fail "make does not build hello"
echo right
