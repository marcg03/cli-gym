#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

typed() { grep -qE "$1" .bash_history 2>/dev/null; }
typed 'noisy.*2>&1' || fail "you did not run ./noisy with 2>&1"
grep -q progress log.txt 2>/dev/null && grep -q warning log.txt || fail "log.txt does not hold both lines"
echo right
