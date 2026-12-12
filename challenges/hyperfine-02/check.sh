#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
typed() { grep -qE "$1" .bash_history 2>/dev/null; }
[ -f out.json ] || fail "out.json is missing"
[ "$(grep -c '"command"' out.json)" = 1 ] || fail "benchmark one command"
t=$(grep -c '"exit_code"' out.json)
[ "$t" = 7 ] || fail "it measured $t runs"
echo right
