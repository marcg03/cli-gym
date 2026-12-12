#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

systemctl is-active --quiet greeter || fail "greeter is $(systemctl is-active greeter)"
echo right
