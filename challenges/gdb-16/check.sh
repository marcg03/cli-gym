#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
[ "$(cat /proc/sys/kernel/yama/ptrace_scope)" = 0 ] || fail "ptrace_scope is $(cat /proc/sys/kernel/yama/ptrace_scope)"
echo right
