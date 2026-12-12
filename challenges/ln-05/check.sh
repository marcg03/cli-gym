#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
typed() { grep -qE "$1" .bash_history 2>/dev/null; }
[ "$(readlink current)" = releases/v2 ] || fail "current points to $(readlink current)"
[ -e releases/v1/v2 ] && fail "a stray link releases/v1/v2 was made"
echo right
