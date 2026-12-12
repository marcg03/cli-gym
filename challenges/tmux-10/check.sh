#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
typed() { grep -qE "$1" .bash_history 2>/dev/null; }
[ -s out.txt ] || fail "out.txt is empty"
[ "$(cat out.txt)" = done ] || fail "out.txt holds: $(cat out.txt)"
[ -f /tmp/migrated ] || fail "migrate.sh has not run"
[ /tmp/migrated -nt out.txt ] && fail "out.txt was written before migrate.sh finished"
echo right
