#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
typed() { grep -qE "$1" .bash_history 2>/dev/null; }
tmux has -t '=old' 2>/dev/null && fail "old is still running"
tmux has -t '=main' 2>/dev/null && tmux has -t '=scratch' 2>/dev/null || fail "the other sessions must stay"
echo right
