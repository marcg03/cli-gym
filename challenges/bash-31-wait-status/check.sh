#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
typed() { grep -qE "$1" .bash_history 2>/dev/null; }
[ -s out.txt ] || fail "out.txt is empty"
grep -q wait jobs.sh || fail "jobs.sh does not wait"
rm -f out.txt; bash jobs.sh >/dev/null 2>&1
[ "$(cat out.txt 2>/dev/null)" = "$(printf '0\n3\n0')" ] || fail "jobs.sh writes: $(cat out.txt 2>/dev/null)"
echo right
