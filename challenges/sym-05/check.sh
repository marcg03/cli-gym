#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

systemctl is-active --quiet indexer || fail "indexer is $(systemctl is-active indexer)"
echo right
