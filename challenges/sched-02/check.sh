#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

o=$(chrt -p $(systemctl show -p MainPID --value worker))
echo "$o" | grep -q SCHED_FIFO || fail "worker's policy is not SCHED_FIFO: $o"
echo "$o" | grep -q 'priority: 10$' || fail "worker's priority is not 10: $o"
echo right
