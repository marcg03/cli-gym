#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

pid=$(pgrep -f "^/bin/sleep 1000|sleep 1000" | tail -1)
[ -n "$pid" ] || fail "no /bin/sleep 1000|sleep 1000 is running"

[ "$(readlink /proc/$pid/root)" = /srv/jail ] || fail "sleep 1000's root folder is not /srv/jail"
echo right
