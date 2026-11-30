#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
typed() { grep -qE "$1" .bash_history 2>/dev/null; }
[ -L latest ] || fail "latest is not a symbolic link"
[ "$(cat latest/app 2>/dev/null)" = v3 ] || fail "latest does not lead to releases/v3"
echo right
