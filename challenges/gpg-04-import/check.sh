#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
typed() { grep -qE "$1" .bash_history 2>/dev/null; }
[ -s out.txt ] || fail "out.txt is empty"
f=$(gpg --with-colons --import-options show-only --import ana.asc 2>/dev/null | awk -F: '/^fpr/ {print $10; exit}')
gpg -k ana@gym.local >/dev/null 2>&1 || fail "Ana's key is not imported"
[ "$(cat out.txt)" = "$f" ] || fail "out.txt holds: $(cat out.txt)"
echo right
