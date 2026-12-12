#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
typed() { grep -qE "$1" .bash_history 2>/dev/null; }
[ "$(sysctl -n vm.swappiness)" = 10 ] || fail "vm.swappiness is $(sysctl -n vm.swappiness)"
echo right
