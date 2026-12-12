#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

typed() { grep -qE "$1" .bash_history 2>/dev/null; }
typed 'kill +(-[A-Za-z0-9]+ +)?(-- +)?-[0-9]+' || fail "you did not kill a process group (kill -- -PGID)"
pgrep -x sleep >/dev/null && fail "workers are still running"
true
echo right
