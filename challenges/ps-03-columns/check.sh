#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
typed() { grep -qE "$1" .bash_history 2>/dev/null; }
[ -s out.txt ] || fail "out.txt is empty"
grep -q " worker$" out.txt 2>/dev/null || fail "out.txt does not list the workers"
awk "NF != 3 {exit 1}" out.txt || fail "every line needs exactly pid, ppid and name"
head -n 1 out.txt | grep -q PID && fail "drop the header"
echo right
