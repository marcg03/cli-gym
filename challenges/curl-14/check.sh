#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
cmp -s app.iso /tmp/www/files/app.iso || fail "app.iso is not complete (or not right) yet"
grep -q '^GET /files/app.iso .*range=bytes=1500-' /tmp/httpd.log || fail "the server sent the whole file again: resume from where it stopped"
echo right
