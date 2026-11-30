#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
typed() { grep -qE "$1" .bash_history 2>/dev/null; }
gpg -K marc@gym.local >/dev/null 2>&1 || fail "no secret key for marc@gym.local"
gpg --with-colons -k marc@gym.local | grep '^pub' | cut -d: -f7 | grep -q . && fail "the key expires"
echo right
