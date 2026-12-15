#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
[ -f site.p12 ] || fail "site.p12 does not exist yet"
c=$(openssl pkcs12 -in site.p12 -passin pass:gym -nokeys 2>/dev/null | openssl x509 -noout -fingerprint -sha256 2>/dev/null)
[ "$c" = "$(openssl x509 -in site.pem -noout -fingerprint -sha256)" ] || fail "site.p12 doesn't hold site.pem (or the password isn't gym)"
k=$(openssl pkcs12 -in site.p12 -passin pass:gym -nocerts -noenc 2>/dev/null | openssl pkey -pubout 2>/dev/null)
[ "$k" = "$(openssl pkey -in site.key -pubout)" ] || fail "site.p12 doesn't hold site.key"
echo right
