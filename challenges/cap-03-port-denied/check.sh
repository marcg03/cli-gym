#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

[ "$(systemctl show -p User --value web)" = web ] || fail "web must run as the user web"
systemctl is-active --quiet web || fail "web is $(systemctl is-active web)"
echo right
