#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
typed() { grep -qE "$1" .bash_history 2>/dev/null; }
[ "$(cat out.txt 2>/dev/null)" = "$(objdump -s -j .rodata agent)" ] || fail "out.txt does not hold that dump"
echo right
