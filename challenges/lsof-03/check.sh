#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
[ -s out.txt ] || fail "out.txt is empty"
pgrep -f '^python3 /tmp/hold' > /dev/null || fail "the processes are gone: gym restart"
want=$(lsof -t -a -c agent -i | sort -n)
[ "$(cat out.txt)" = "$want" ] || { echo "failed: out.txt doesn't hold those PIDs yet. It holds:"; cat out.txt; exit 1; }
echo right
