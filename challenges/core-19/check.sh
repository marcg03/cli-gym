#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
ls /var/crash/core* >/dev/null 2>&1 || fail "no core file in /var/crash yet (ledger crashes every few seconds)"
file /var/crash/core* | grep -q "core file.*from '/opt/ledger/ledger" || fail "no core of ledger: $(file /var/crash/core*)"
echo right
