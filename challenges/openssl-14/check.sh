#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
[ -f shop.pem ] || fail "shop.pem does not exist yet"
openssl verify -CAfile ca.pem shop.pem > /dev/null 2>&1 || fail "shop.pem is not signed by the CA"
[ "$(openssl x509 -in shop.pem -noout -subject)" = "subject=CN=shop.gym" ] || fail "shop.pem's subject is $(openssl x509 -in shop.pem -noout -subject)"
openssl x509 -in shop.pem -noout -checkend $((89 * 86400)) > /dev/null || fail "shop.pem expires before 90 days"
openssl x509 -in shop.pem -noout -checkend $((91 * 86400)) > /dev/null && fail "shop.pem is valid for more than 90 days"
[ "$(openssl x509 -in shop.pem -noout -pubkey)" = "$(openssl req -in shop.csr -noout -pubkey)" ] || fail "shop.pem doesn't carry the request's key"
echo right
