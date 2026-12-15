#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
[ -s out.txt ] || fail "out.txt is empty"
pid=$(pgrep -f "worker 4343") || fail "the app is gone: gym restart"
got=$(tr -d ' \n' < out.txt); now=$(ps -o etimes= -p "$pid" | tr -d ' ')
case $got in ''|*[!0-9]*) fail "out.txt holds: $(cat out.txt)";; esac
[ "$got" -le "$now" ] && [ "$got" -ge $((now - 600)) ] || fail "out.txt holds: $got"
echo right
