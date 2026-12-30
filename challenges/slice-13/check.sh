#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

systemctl reset-failed cruncher 2>/dev/null
for _ in $(seq 10); do [ -e /run/cruncher/loaded ] && break; sleep 0.5; done
systemctl is-active --quiet cruncher || fail "cruncher is $(systemctl is-active cruncher)"
[ -e /run/cruncher/loaded ] || fail "cruncher has not loaded its data"
echo right
