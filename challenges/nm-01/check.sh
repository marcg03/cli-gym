#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
typed() { grep -qE "$1" .bash_history 2>/dev/null; }
[ "$(sort out.txt 2>/dev/null | tr "\n" " ")" = "parse report total " ] || fail "out.txt holds: $(cat out.txt 2>/dev/null | tr "\n" " ")"
echo right
