#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

want=$(jq -r .hostname /root/bundle/config.json)
jq -e '.process.args == ["hostname"]' /root/bundle/config.json >/dev/null || fail "the container does not run hostname"
[ "$(cat out.txt 2>/dev/null)" = "$want" ] || fail "out.txt does not hold the container's hostname"
echo right
