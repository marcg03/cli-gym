#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
[ -f out.log ] || fail "out.log does not exist"
grep -q 'all services up' out.log || fail "out.log does not hold the output of ./status"
grep -q $'\e\\[32m' out.log || fail "out.log has no colors: ./status did not see a terminal"
echo right
