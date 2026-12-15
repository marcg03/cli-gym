#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
[ -s out.txt ] || fail "out.txt is empty"
want=$(pgrep -d, -x worker)
[ -n "$want" ] || fail "the workers are gone: gym restart"
[ "$(cat out.txt)" = "$want" ] || { echo "failed: out.txt is not right yet. It holds:"; cat out.txt; exit 1; }
echo right
