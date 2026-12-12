#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

want=$(strace -f -qq -e trace=dup2 bash -c 'ls /nope 2>&1 >/dev/null; true' 2>&1 >/dev/null | grep -o 'dup2([0-9]*, [0-9]*)')
[ -n "$want" ] || fail "strace found no dup2 here"
[ "$(cat out.txt 2>/dev/null)" = "$want" ] || fail "out.txt does not hold the dup2 calls in order"
echo right
