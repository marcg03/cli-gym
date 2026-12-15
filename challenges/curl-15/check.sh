#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
grep -q 'curl' fetch.sh || fail "fetch.sh should still use curl"
rm -f prices.txt /tmp/www/prices.txt
if sh fetch.sh; then fail "fetch.sh exits 0 when the server answers 404"; fi
[ -e prices.txt ] && fail "fetch.sh left a prices.txt after a 404"
printf 'apples 2.10\npears 2.40\n' > /tmp/www/prices.txt
sh fetch.sh || { rm -f /tmp/www/prices.txt; fail "fetch.sh fails even when the price list is there"; }
cmp -s prices.txt /tmp/www/prices.txt || { rm -f /tmp/www/prices.txt; fail "fetch.sh doesn't save the price list right when it is there"; }
rm -f /tmp/www/prices.txt prices.txt
echo right
