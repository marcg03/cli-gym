#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
[ -s /root/indexer.core ] || fail "/root/indexer.core is missing or empty"
file /root/indexer.core | grep -q "core file.*from '/opt/indexer/indexer" || fail "not a core of indexer: $(file /root/indexer.core)"
echo right
