#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
typed() { grep -qE "$1" .bash_history 2>/dev/null; }
ss -ltnp | grep ":9100 " | grep -q '"sshd"' || fail "no sshd listening on port 9100"
[ "$(curl -s localhost:9100)" = "client page" ] || fail "port 9100 does not reach the client page"
echo right
