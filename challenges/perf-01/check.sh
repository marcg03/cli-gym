#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
typed() { grep -qE "$1" .bash_history 2>/dev/null; }
[ -s out.txt ] || fail "out.txt is empty"
grep -q 'Performance counter stats' out.txt || fail "out.txt is not perf stat output"
grep -q 'task-clock' out.txt || fail "out.txt is missing task-clock"
echo right
