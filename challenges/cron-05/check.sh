#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
crontab -l >/dev/null 2>&1 && fail "root still has a crontab"
echo right
