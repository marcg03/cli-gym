#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

[ "$(cat backup/etc/app.conf 2>/dev/null)" = port=8080 ] || fail "backup/etc/app.conf is not unpacked"
[ -e backup/etc/db.conf ] || [ -e backup/www ] && fail "other files were unpacked too"
echo right
