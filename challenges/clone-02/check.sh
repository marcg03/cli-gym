#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

pid=$(pgrep -n -x pool) || fail "./pool is not running"
for t in /proc/$pid/task/*; do [ "$(cat $t/comm)" = flusher ] && want=${t##*/}; done
[ "$(cat out.txt 2>/dev/null)" = "$want" ] || fail "out.txt does not hold flusher's TID"
echo right
