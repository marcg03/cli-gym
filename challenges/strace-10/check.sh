#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
[ -s out.txt ] || fail "out.txt is empty or missing"
[ "$(xargs -a out.txt 2>/dev/null)" = "/var/lib/reportd/daily.tmpl" ] || fail "out.txt is not right yet"
echo right
