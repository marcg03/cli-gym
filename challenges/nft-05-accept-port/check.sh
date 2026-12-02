#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

nft list chain inet filter input | grep -q 'tcp dport 443 accept' || fail "no rule tcp dport 443 accept in inet filter input"
echo right
