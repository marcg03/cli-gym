#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

want=$(bpftool prog show | awk -F: '/tracepoint/ && /sched_process_e/ { print $1 }' | head -1)
[ -n "$want" ] || fail "the BPF program is not loaded yet: wait a few seconds"
[ "$(cat out.txt 2>/dev/null)" = "$want" ] || fail "out.txt does not hold the program's ID"
echo right
