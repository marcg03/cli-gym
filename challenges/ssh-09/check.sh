#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
typed() { grep -qE "$1" .bash_history 2>/dev/null; }
[ "$(stat -c %a .ssh)" = 700 ] || fail "~/.ssh is $(stat -c %a .ssh)"
[ "$(stat -c %a .ssh/id_gym)" = 600 ] || fail "the key is $(stat -c %a .ssh/id_gym)"
echo right
