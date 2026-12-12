#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

findmnt /mnt >/dev/null && fail "/mnt is still mounted"
true
echo right
