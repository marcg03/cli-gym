#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
typed() { grep -qE "$1" .bash_history 2>/dev/null; }
grep -q 'BEGIN PGP PUBLIC KEY BLOCK' marc.asc 2>/dev/null || fail "marc.asc is not an armored public key"
grep -q 'PRIVATE' marc.asc && fail "that is the secret key"
gpg --with-colons --import-options show-only --import marc.asc 2>/dev/null | grep -q 'marc@gym.local' || fail "it is not marc@gym.local's key"
echo right
