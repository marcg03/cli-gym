#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

timeout 2 bash -c 'exec 3<>/dev/tcp/127.0.0.1/8080' 2>/dev/null || fail "connecting to port 8080 still fails"
nft list ruleset | grep -q 'tcp dport { 22, 80, 443 } accept' || fail "the other rules are gone"
echo right
