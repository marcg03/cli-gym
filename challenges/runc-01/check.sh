#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

[ "$(runc state demo 2>/dev/null | jq -r .status)" = running ] || fail "runc runs no container demo"
echo right
