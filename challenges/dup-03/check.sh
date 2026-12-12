#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

pid=$(pgrep -n -x sleep) || fail "./server is not running"
[ "$(cat out.txt 2>/dev/null)" = "$(readlink /proc/$pid/fd/1)" ] || fail "out.txt does not hold the server's stdout"
echo right
