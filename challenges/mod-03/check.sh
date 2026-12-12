#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

[ -d /sys/module/dummy ] || fail "dummy is not loaded (see lsmod)"
echo right
