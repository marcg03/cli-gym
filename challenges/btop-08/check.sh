#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
pid_of() { pgrep -f "/tmp/zoo/$1" | head -1; }
p=$(pid_of cruncher)
[ -n "$p" ] || fail "the cruncher is gone"
ni=$(ps -o ni= -p "$p" | tr -d ' ')
[ "$ni" = 7 ] || fail "the cruncher's nice value is $ni"
echo right
