#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
typed() { grep -qE "$1" .bash_history 2>/dev/null; }
[ -x hello ] || fail "hello does not exist yet"
./hello >/dev/null; rc=$?
[ "$rc" = 7 ] || fail "hello exits with $rc"
echo right
