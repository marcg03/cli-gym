#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

nft list table inet old >/dev/null 2>&1 && fail "table inet old still exists"
nft list table inet web >/dev/null 2>&1 || fail "table inet web is gone too"
echo right
