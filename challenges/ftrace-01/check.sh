#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

[ "$(cat /sys/kernel/tracing/events/sched/sched_process_exec/enable)" = 1 ] || fail "the event sched:sched_process_exec is not enabled"
echo right
