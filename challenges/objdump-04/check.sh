#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
typed() { grep -qE "$1" .bash_history 2>/dev/null; }
[ -s out.txt ] || fail "out.txt is empty"
grep -q '<checksum>:' out.txt || fail "checksum is not in out.txt"
grep -q '<main>:' out.txt && fail "out.txt holds other functions too"
echo right
