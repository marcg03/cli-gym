#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
act() { systemctl is-active "$1" 2>/dev/null; }
ena() { systemctl is-enabled "$1" 2>/dev/null; }
typed() { grep -qE -- "$1" .bash_history 2>/dev/null; }
[ "$(ena backup)" = enabled ] || fail "backup is $(ena backup)"
[ "$(act backup)" = active ] || fail "backup is $(act backup)"
typed "systemctl .*--now" || fail "do it with one command"
echo right
