#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

typed() { grep -qE "$1" .bash_history 2>/dev/null; }
typed 'OMP_NUM_THREADS=3' || fail "set the thread count from outside the program"
[ "$(sort out.txt 2>/dev/null)" = "$(printf 'hello from thread %s\n' 0 1 2)" ] || fail "out.txt is not the output of 3 threads"
echo right
