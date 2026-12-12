#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
typed() { grep -qE "$1" .bash_history 2>/dev/null; }
[ "$(openssl x509 -inform DER -in site.der -noout -fingerprint 2>/dev/null)" = "$(openssl x509 -in site.pem -noout -fingerprint)" ] || fail "site.der is not site.pem in DER"
echo right
