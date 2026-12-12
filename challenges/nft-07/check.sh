#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

nft list chain inet filter input | grep -q 'tcp dport 8080 drop' || fail "no rule dropping tcp dport 8080 in inet filter input"
timeout 2 bash -c 'exec 3<>/dev/tcp/127.0.0.1/8080' 2>/dev/null && fail "port 8080 still accepts connections"
true
echo right
