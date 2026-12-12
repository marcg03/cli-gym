#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
typed() { grep -qE "$1" .bash_history 2>/dev/null; }
[ -e big.bin ] || fail "grow.sh has not run"
[ -e done.txt ] && fail "grow.sh wrote its whole file"
[ "$(stat -c %s big.bin)" -le 1024 ] || fail "big.bin is $(stat -c %s big.bin) bytes"
[ "$(ulimit -f)" = unlimited ] || fail "your shell is limited now: use a subshell"
echo right
