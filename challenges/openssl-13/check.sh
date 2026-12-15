#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
[ -f cert.pem ] && [ -f cert.key ] || fail "cert.pem or cert.key is missing"
san=$(openssl x509 -in cert.pem -noout -ext subjectAltName 2>/dev/null | tail -n +2 | tr -d ' ')
for n in DNS:shop.gym DNS:www.shop.gym IPAddress:127.0.0.1; do
  grep -q "$n" <<< "$san" || fail "the certificate is not valid for ${n#*:} (SANs: ${san:-none})"
done
openssl x509 -in cert.pem -noout -checkend $((364 * 86400)) > /dev/null || fail "the certificate expires before 365 days"
openssl x509 -in cert.pem -noout -checkend $((366 * 86400)) > /dev/null && fail "the certificate is valid for more than 365 days"
[ "$(openssl x509 -in cert.pem -noout -pubkey)" = "$(openssl pkey -in cert.key -pubout 2>/dev/null)" ] || fail "cert.key doesn't match cert.pem (or has a passphrase)"
echo right
