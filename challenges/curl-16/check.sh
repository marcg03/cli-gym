#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
[ -f news.txt ] || fail "news.txt does not exist yet"
cmp -s news.txt /tmp/www/news.txt || fail "news.txt is not the plain text of the page"
grep -q '^GET /news.txt .*accept-encoding=.*gzip' /tmp/httpd.log || fail "the page came uncompressed: ask the server for compression"
echo right
