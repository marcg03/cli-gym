#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
typed() { grep -qE "$1" .bash_history 2>/dev/null; }
ss -ltnp | grep ":1080 " | grep -q '"ssh"' || fail "no ssh listening on port 1080"
[ "$(curl -s --socks5-hostname localhost:1080 http://127.0.0.1:9000/)" = "server page" ] || fail "the proxy does not work"
echo right
