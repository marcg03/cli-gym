#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

d=$(mdadm --detail /dev/md0)
echo "$d" | grep -q '/dev/vdb' && fail "the failed /dev/vdb is still part of md0"
echo "$d" | grep -E 'active sync|spare rebuilding' | grep -q /dev/vdc || fail "/dev/vdc is not an active member of md0"
true
echo right
