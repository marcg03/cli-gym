#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
typed() { grep -qE "$1" .bash_history 2>/dev/null; }
pgrep -x worker >/dev/null && fail "a worker is still running"
pgrep -x worker-monitor >/dev/null || fail "worker-monitor was killed too"
echo right
