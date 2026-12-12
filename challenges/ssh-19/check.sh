#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
typed() { grep -qE "$1" .bash_history 2>/dev/null; }
ls .ssh/cm/ 2>/dev/null | grep -q . || fail "no control socket in ~/.ssh/cm"
ssh -O check ops@localhost 2>&1 | grep -q 'running' || fail "no shared connection to ops@localhost"
echo right
