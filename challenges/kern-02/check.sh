#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

su alice -s /bin/sh -c dmesg >/dev/null 2>&1 || fail "alice still can't run dmesg"
echo right
