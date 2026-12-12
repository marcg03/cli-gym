#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

[ "$(findmnt -no SOURCE /mnt/data)" = /dev/vda ] || fail "/dev/vda is not mounted at /mnt/data (see findmnt)"
echo right
