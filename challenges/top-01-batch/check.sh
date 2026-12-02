#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
typed() { grep -qE "$1" .bash_history 2>/dev/null; }
[ -s out.txt ] || fail "out.txt is empty"
grep -q "^top - " out.txt 2>/dev/null || fail "out.txt is not a top snapshot"
grep -q "PID" out.txt || fail "the process list is missing"
echo right
