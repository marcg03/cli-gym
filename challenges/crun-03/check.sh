#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

jq -e '.process.terminal == false' /root/bundle/config.json >/dev/null || fail "the config still asks for a terminal"
[ "$(crun state demo 2>/dev/null | jq -r .status)" = running ] || fail "no container demo is running"
echo right
