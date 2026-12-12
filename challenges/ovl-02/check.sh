#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

[ "$(cat /srv/ovl/merged/app.conf)" = port=8080 ] || fail "the merged app.conf does not say port=8080"
[ "$(cat /srv/ovl/lower/app.conf)" = port=80 ] || fail "the lower layer changed"
[ "$(cat out.txt 2>/dev/null)" = /srv/ovl/upper/app.conf ] || fail "out.txt does not name the file that holds the change"
echo right
