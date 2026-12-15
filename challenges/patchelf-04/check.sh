#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
out=$(./report 2>&1)
echo "$out" | grep -q '^audit: ' || fail "report does not load libaudit.so (it printed: $out)"
echo "$out" | grep -q '^42$' || fail "report no longer works: $out"
echo right
