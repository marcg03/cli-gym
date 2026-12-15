#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
[ -f key.pem ] || fail "key.pem does not exist yet"
grep -q 'ENCRYPTED' key.pem && fail "key.pem is still encrypted"
k=$(openssl pkey -in key.pem -pubout -passin pass: 2>/dev/null)
c=$(openssl pkcs12 -in bundle.p12 -passin pass:gym -nokeys 2>/dev/null | openssl x509 -noout -pubkey)
[ -n "$k" ] && [ "$k" = "$c" ] || fail "key.pem is not the bundle's private key"
echo right
