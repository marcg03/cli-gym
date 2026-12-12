#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
typed() { grep -qE "$1" .bash_history 2>/dev/null; }
[ "$(tr -d "\n" < out.txt 2>/dev/null)" = 3a9107ee5c0042b819d47f602ec18805 ] || fail "out.txt holds: $(cat out.txt)"
echo right
