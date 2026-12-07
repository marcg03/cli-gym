#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
grep -qE 'ulimit .*-[a-zA-Z]*c' .bash_history 2>/dev/null || fail "the core size limit was not changed in this shell"
[ "$(ulimit -c)" = unlimited ] || fail "the core size limit is $(ulimit -c)"
echo right
