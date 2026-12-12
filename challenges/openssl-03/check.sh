#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
typed() { grep -qE "$1" .bash_history 2>/dev/null; }
openssl x509 -in cert.pem -noout -subject 2>/dev/null | grep -q 'CN *= *gym.local' || fail "cert.pem is not for gym.local"
openssl x509 -in cert.pem -noout -checkend $((29*86400)) >/dev/null || fail "it expires too soon"
openssl x509 -in cert.pem -noout -checkend $((31*86400)) >/dev/null && fail "it is valid for more than 30 days"
[ "$(openssl x509 -in cert.pem -noout -pubkey)" = "$(openssl pkey -in cert.key -pubout 2>/dev/null)" ] || fail "cert.key does not match"
echo right
