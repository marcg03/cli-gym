#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
typed() { grep -qE "$1" .bash_history 2>/dev/null; }
sleep 1; a=$(wc -l < /tmp/build.log 2>/dev/null || echo 0); sleep 1; b=$(wc -l < /tmp/build.log 2>/dev/null || echo 0)
[ "$b" -gt "$a" ] || fail "/tmp/build.log is not growing"
echo right
