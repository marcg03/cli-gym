#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
bash progress.sh > /tmp/.out 2>/dev/null
[ "$(grep -c '' /tmp/.out)" = 1 ] || fail "progress.sh prints more than one line"
[ "$(tr -cd '\r' < /tmp/.out | wc -c)" -ge 9 ] || fail "progress.sh should return to the line start (\\r) before each step"
grep -q '100%' /tmp/.out || fail "progress.sh does not reach 100%"
[ "$(tail -c1 /tmp/.out | od -An -c | tr -d ' ')" = '\n' ] || fail "progress.sh should end with a newline"
echo right
