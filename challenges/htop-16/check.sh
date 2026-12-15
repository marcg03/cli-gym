#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
pid_of() { pgrep -f "/tmp/zoo/$1" | head -1; }
[ -z "$(pid_of worker)" ] || fail "a worker still runs"
[ -n "$(pid_of indexer)" ] && [ -n "$(pid_of cruncher)" ] || fail "other processes were stopped too"
echo right
