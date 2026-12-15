#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
p=$(pgrep -f '/tmp/zoo/worker 4343')
[ -n "$p" ] || fail "worker 4343 is gone: it should keep running"
state=$(awk '{print $3}' /proc/"$p"/stat)
[ "$state" != T ] || fail "worker 4343 is still stopped"
echo right
