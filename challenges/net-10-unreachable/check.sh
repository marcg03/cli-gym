#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

ping -c1 -W1 10.30.0.2 >/dev/null 2>&1 || fail "the host still can't ping 10.30.0.2"
echo right
