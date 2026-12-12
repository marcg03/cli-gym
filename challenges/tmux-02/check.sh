#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
typed() { grep -qE "$1" .bash_history 2>/dev/null; }
[ "$(cat /tmp/app.log 2>/dev/null)" = started ] || fail "/tmp/app.log does not say started"
grep -q 'app.log' .bash_history && ! grep -q 'send-keys\|send ' .bash_history && fail "run it in the session, not in your shell"
echo right
