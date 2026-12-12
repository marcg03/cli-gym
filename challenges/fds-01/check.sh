#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

[ -p jobs.fifo ] || fail "jobs.fifo is not a named pipe"
echo right
