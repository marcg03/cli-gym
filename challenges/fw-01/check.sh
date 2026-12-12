#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

[ -d /sys/module/ledger ] || fail "ledger is not loaded (see lsmod)"
echo right
