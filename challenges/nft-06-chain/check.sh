#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

c=$(nft list chain inet filter input 2>/dev/null) || fail "there is no chain input in table inet filter"
echo "$c" | grep -q 'type filter hook input priority filter; policy accept;' \
  || fail "the chain input is not a filter chain on hook input, priority 0, policy accept"
echo right
