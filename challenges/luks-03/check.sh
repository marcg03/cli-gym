#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

cryptsetup status vault >/dev/null 2>&1 && fail "vault is still open"
true
echo right
