#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
pgrep -f 'worker 4343' >/dev/null && fail "worker 4343 is still running"
pgrep -f 'worker 4242' >/dev/null || fail "worker 4242 is gone too"
pgrep -f 'worker 4444' >/dev/null || fail "worker 4444 is gone too"
pgrep -x worker-monitor >/dev/null || fail "worker-monitor is gone too"
echo right
