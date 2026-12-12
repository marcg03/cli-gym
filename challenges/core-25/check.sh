#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
coredumpctl dump --no-pager -o /tmp/.ledger.core ledger >/dev/null 2>&1 || fail "the latest crash of ledger has no core"
rm -f /tmp/.ledger.core
echo right
