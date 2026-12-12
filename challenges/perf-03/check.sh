#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
typed() { grep -qE "$1" .bash_history 2>/dev/null; }
[ -s out.txt ] || fail "out.txt is empty"
grep -q '5 runs' out.txt || fail "out.txt is not from 5 runs"
grep -q '+-' out.txt || fail "no variation shown"
echo right
