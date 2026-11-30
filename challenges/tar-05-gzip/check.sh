#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

[ -f logs.tar.gz ] || fail "logs.tar.gz does not exist yet"
gzip -t logs.tar.gz 2>/dev/null || fail "logs.tar.gz is not gzip-compressed"
got=$(tar -tzf logs.tar.gz 2>/dev/null | grep -v '/$' | sort | tr '\n' ' ')
[ "$got" = "logs/app.log logs/db.log " ] || fail "logs.tar.gz holds: $got"
echo right
