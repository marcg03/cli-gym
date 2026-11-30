#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
typed() { grep -qE "$1" .bash_history 2>/dev/null; }
[ -f notes.txt.gpg ] || fail "notes.txt.gpg is missing"
gpgconf --kill gpg-agent 2>/dev/null
[ "$(gpg --batch --pinentry-mode loopback --passphrase lantern -d notes.txt.gpg 2>/dev/null)" = 'pin 4096' ] || fail "lantern does not decrypt it"
echo right
