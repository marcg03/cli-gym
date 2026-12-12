#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
typed() { grep -qE "$1" .bash_history 2>/dev/null; }
grep -q '^db.gym ' known_hosts && fail "db.gym is still there"
[ "$(grep -c '^\(git\|web\).gym ' known_hosts)" = 2 ] || fail "the other hosts must stay"
echo right
