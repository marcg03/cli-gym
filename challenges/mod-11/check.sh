#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

ip link del d0 2>/dev/null
ip link add d0 type dummy 2>/dev/null || fail "ip link add d0 type dummy still fails"
ip link del d0
echo right
