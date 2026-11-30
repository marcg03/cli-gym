#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
typed() { grep -qE "$1" .bash_history 2>/dev/null; }
want=$(readelf -SW add.o | sed -n "s/^ *\[ *[0-9]*\] \([^ ]*\).*/\1/p" | grep -v "^NULL$")
[ -n "$want" ] && [ "$(cat out.txt 2>/dev/null)" = "$want" ] || fail "out.txt does not hold the section names"
echo right
