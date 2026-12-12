#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

jq -e '.root.readonly == false' /root/bundle/config.json >/dev/null || fail "the root is still read-only"
[ -e /root/bundle/rootfs/data.txt ] || fail "the container has not written /data.txt"
echo right
