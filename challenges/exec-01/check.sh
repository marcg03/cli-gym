#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

rm -f wrapper.pid app.pid
./wrapper.sh >/dev/null 2>&1
[ -s app.pid ] || fail "app did not run"
[ "$(cat app.pid)" = "$(cat wrapper.pid)" ] || fail "app runs under another PID than the wrapper"
echo right
