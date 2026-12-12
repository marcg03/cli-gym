#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
typed() { grep -qE "$1" .bash_history 2>/dev/null; }
[ -s out.txt ] || fail "out.txt is empty"
[ -e ran.txt ] && fail "job.sh ran while the lock was taken"
[ "$(cat out.txt)" = 1 ] || fail "out.txt holds: $(cat out.txt)"
echo right
