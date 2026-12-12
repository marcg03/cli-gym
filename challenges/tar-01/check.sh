#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

[ -f site.tar ] || fail "site.tar does not exist yet"
got=$(tar -tf site.tar 2>/dev/null | grep -v '/$' | sort | tr '\n' ' ')
[ "$got" = "site/css/main.css site/index.html " ] || fail "site.tar holds: $got"
echo right
