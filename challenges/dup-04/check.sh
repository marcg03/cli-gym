#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

grep -q 'exec 7>> deploy.lock' launch.sh || fail "launch.sh no longer opens the lock"
pkill -x sleep 2>/dev/null; sleep 0.2
./launch.sh; sleep 0.5
pid=$(cat server.pid 2>/dev/null)
[ -n "$pid" ] && [ -d /proc/$pid ] || fail "the server did not start"
[ -e /proc/$pid/fd/7 ] && fail "the server still has fd 7: $(readlink /proc/$pid/fd/7)"
true
echo right
