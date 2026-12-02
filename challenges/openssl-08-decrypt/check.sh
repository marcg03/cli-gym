#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
typed() { grep -qE "$1" .bash_history 2>/dev/null; }
[ "$(cat secret.txt 2>/dev/null)" = 'vault code 7731' ] || fail "secret.txt is not the decrypted text"
echo right
