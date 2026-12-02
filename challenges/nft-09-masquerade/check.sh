#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

r=$(nft list ruleset)
echo "$r" | grep -q 'type nat hook postrouting' || fail "there is no nat chain on hook postrouting"
echo "$r" | grep -q 'oifname "dummy0" masquerade' || fail "no rule oifname \"dummy0\" masquerade"
echo right
