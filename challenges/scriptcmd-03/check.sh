#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
[ -f count.log ] || fail "count.log does not exist"
grep -q liftoff count.log || fail "count.log does not hold the countdown"
[ -s count.tm ] || fail "count.tm is empty"
scriptreplay -T count.tm -d 100 count.log > /dev/null 2>&1 || fail "scriptreplay cannot play count.log with count.tm"
echo right
