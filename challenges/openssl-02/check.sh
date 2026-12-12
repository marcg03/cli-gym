#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
typed() { grep -qE "$1" .bash_history 2>/dev/null; }
openssl pkey -in server.key -noout -text 2>/dev/null | grep -q '3072 bit' || fail "server.key is not a 3072-bit RSA key"
echo right
