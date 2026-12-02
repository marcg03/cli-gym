#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
typed() { grep -qE "$1" .bash_history 2>/dev/null; }
ss -ltnp | grep ":8080 " | grep -q '"ssh"' || fail "no ssh listening on port 8080"
[ "$(curl -s localhost:8080)" = "server page" ] || fail "localhost:8080 does not reach the server page"
echo right
