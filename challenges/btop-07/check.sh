#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
pid_of() { pgrep -f "/tmp/zoo/$1" | head -1; }
[ -z "$(pid_of 'worker 4343')" ] || fail "worker 4343 still runs"
[ -n "$(pid_of 'worker 4242')" ] || fail "worker 4242 was stopped too"
echo right
