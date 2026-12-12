#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
ps -o tty=,comm= -C top | grep -q '^tty5 ' || fail "top is not running on tty5"
echo right
