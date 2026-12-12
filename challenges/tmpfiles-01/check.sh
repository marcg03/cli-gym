#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

rm -rf /run/ledger
systemd-tmpfiles --create >/dev/null 2>&1
[ -d /run/ledger ] || fail "systemd-tmpfiles --create does not make /run/ledger"
[ "$(stat -c %a /run/ledger)" = 750 ] || fail "/run/ledger has mode $(stat -c %a /run/ledger), not 750"
echo right
