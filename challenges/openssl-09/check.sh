#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
typed() { grep -qE "$1" .bash_history 2>/dev/null; }
openssl req -in shop.csr -noout -verify >/dev/null 2>&1 || fail "shop.csr is not a valid request"
openssl req -in shop.csr -noout -subject | grep -q 'CN *= *shop.gym' || fail "the subject is not shop.gym"
[ "$(openssl req -in shop.csr -noout -pubkey)" = "$(openssl pkey -in shop.key -pubout 2>/dev/null)" ] || fail "shop.key does not match"
echo right
