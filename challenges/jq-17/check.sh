#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
typed() { grep -qE "$1" .bash_history 2>/dev/null; }
[ -s out.txt ] || fail "out.txt is empty or missing"
[ "$(jq -cS . out.txt)" = '{"db":1,"ops":2,"web":2}' ] || fail "out.txt holds: $(cat out.txt)"
echo right
