#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
systemctl is-active --quiet getty@tty4.service || fail "getty@tty4.service is not running"
echo right
