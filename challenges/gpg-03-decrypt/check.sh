#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
typed() { grep -qE "$1" .bash_history 2>/dev/null; }
[ "$(cat orders.csv 2>/dev/null)" = "$(printf 'id,qty\n1,4\n2,9')" ] || fail "orders.csv is not the decrypted file"
echo right
