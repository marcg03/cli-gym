#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
readelf -d agent | grep -qE 'R(UN)?PATH' && fail "agent still has: $(readelf -d agent | grep -E 'R(UN)?PATH')"
./agent >/dev/null || fail "agent does not run"
echo right
