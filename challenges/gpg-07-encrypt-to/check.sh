#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
typed() { grep -qE "$1" .bash_history 2>/dev/null; }
[ -f plan.txt.gpg ] || fail "plan.txt.gpg is missing"
gpg --list-packets plan.txt.gpg 2>&1 | grep -q 'pubkey enc packet' || fail "it is not encrypted to a key"
k=$(gpg --with-colons -k ana@gym.local | awk -F: '/^sub/ {print $5; exit}')
gpg --list-packets plan.txt.gpg 2>&1 | grep -qi "keyid $k" || fail "it is not encrypted to Ana"
echo right
