#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
ip route show table 100 2>/dev/null | grep -q '^default via 10.1.2.254' || fail "table 100 has no default route via 10.1.2.254"
ip route show | grep -q '^default' && fail "the main table got a default route; only 10.1.2.4 should have one"
ip route get 8.8.8.8 from 10.1.2.4 2>/dev/null | grep -q 'table 100' || fail "packets from 10.1.2.4 don't use table 100 yet"
ip route get 8.8.8.8 from 10.1.2.3 > /dev/null 2>&1 && fail "packets from 10.1.2.3 found a route too"
echo right
