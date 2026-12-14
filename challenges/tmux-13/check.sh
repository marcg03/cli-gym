#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
typed() { grep -qE "$1" .bash_history 2>/dev/null; }
[ "$(wc -l < /tmp/srv.log)" -ge 2 ] || fail "the command has not run again"
tmux has -t '=srv' 2>/dev/null || fail "the session srv is gone"
echo right
