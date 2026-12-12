#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

nft list table inet filter >/dev/null 2>&1 || fail "there is no table inet filter"
echo right
