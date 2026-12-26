#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

[ -s out.txt ] || fail "out.txt is missing or empty"
want=$(pgrep -x hog)
[ -n "$want" ] || fail "the hogs are gone: gym restart"
got=$(sort -n out.txt)
[ "$got" = "$want" ] && { echo right; exit 0; }
for pid in $got; do
  name=$(cat "/proc/$pid/comm" 2>/dev/null)
  [ "$name" = hog ] || fail "out.txt also holds $pid, which is ${name:-not a running process}"
done
fail "out.txt does not hold every hog's PID, one per line"
