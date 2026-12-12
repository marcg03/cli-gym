#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

id -nG alice | grep -qw wheel || fail "alice is not in wheel"
echo right
