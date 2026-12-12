#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

systemctl is-active --quiet batch || fail "there is no running unit batch"
[ "$(systemctl show -p MemoryMax --value batch)" = 52428800 ] || fail "batch's MemoryMax is not 50M"
echo right
