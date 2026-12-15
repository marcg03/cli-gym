#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
[ -s out.txt ] || fail "out.txt is empty"
want=$(for c in certs/*.pem; do openssl x509 -in "$c" -noout -checkend 2592000 > /dev/null || echo "$c"; done)
[ "$(cat out.txt)" = "$want" ] || { echo "failed: out.txt doesn't list the right certificates yet. It holds:"; cat out.txt; exit 1; }
echo right
