#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
[ -f head.bin ] || fail "head.bin does not exist yet"
cmp -s head.bin <(head -c 512 /tmp/www/files/app.iso) || fail "head.bin isn't the first 512 bytes"
grep -q '^GET /files/app.iso .*range=bytes=0-511' /tmp/httpd.log || fail "the server sent the whole file: ask it for those bytes only"
echo right
