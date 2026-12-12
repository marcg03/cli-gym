#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
typed() { grep -qE "$1" .bash_history 2>/dev/null; }
[ -f util.o ] || fail "util.o does not exist yet"
file util.o | grep -q relocatable || fail "util.o is not an object file: $(file -b util.o)"
echo right
