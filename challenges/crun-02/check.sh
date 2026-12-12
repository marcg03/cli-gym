#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

[ "$(crun state demo 2>/dev/null | jq -r .status)" = running ] || fail "no container demo is running"
echo right
