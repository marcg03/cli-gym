#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

crun list 2>/dev/null | grep -qw demo && fail "demo is still listed"
true
echo right
