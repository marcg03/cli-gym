#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
typed() { grep -qE "$1" .bash_history 2>/dev/null; }
[ -f flake.lock ] || fail "flake.lock does not exist yet"
grep -q "\"helpers\"" flake.lock || fail "flake.lock does not pin helpers"
echo right
