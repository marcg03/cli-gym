#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

w=$(pgrep -fx 'sleep 601') || fail "./pair is not running"
ino=$(readlink /proc/$w/fd/1)
for p in $(pgrep -x sleep); do [ "$(readlink /proc/$p/fd/0)" = "$ino" ] && want=$p; done
[ "$(cat out.txt 2>/dev/null)" = "$want" ] || fail "out.txt does not hold the reader's PID"
echo right
