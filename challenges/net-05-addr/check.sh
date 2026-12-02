#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

ip -4 -o addr show dev dummy0 | grep -q 'inet 10.9.0.1/24' || fail "dummy0 does not have 10.9.0.1/24 (see ip addr)"
ip -o link show dummy0 | grep -q '<[^>]*\bUP\b' || fail "dummy0 is down"
echo right
