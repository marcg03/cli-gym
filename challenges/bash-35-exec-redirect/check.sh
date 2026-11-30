#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
typed() { grep -qE "$1" .bash_history 2>/dev/null; }
rm -f deploy.log; o=$(bash deploy.sh 2>&1)
[ -z "$o" ] || fail "deploy.sh still prints: $o"
grep -q deploying deploy.log && grep -q nonexistent deploy.log || fail "deploy.log lacks normal output or errors"
echo right
