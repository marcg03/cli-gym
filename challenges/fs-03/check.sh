#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

findmnt /mnt/data >/dev/null && fail "/mnt/data is still mounted"
true
echo right
