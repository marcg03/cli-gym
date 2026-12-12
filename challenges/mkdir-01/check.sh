#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
typed() { grep -qE "$1" .bash_history 2>/dev/null; }
[ -d 2026/11/30 ] || fail "2026/11/30 does not exist yet"
typed "mkdir .*-p" || fail "do it with one command"
echo right
