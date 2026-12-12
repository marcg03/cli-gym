#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

grep -q unshare run.sh || fail "run.sh no longer uses unshare"
out=$(sh run.sh 2>/dev/null | tr -s ' ' | sed 's/^ //')
[ "$out" = "1 ps" ] || fail "ps still shows more than itself: $(echo "$out" | head -3 | tr '\n' ' ')"
echo right
