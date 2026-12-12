#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

dmesg | grep -q 'gym: maintenance starts' || fail "the kernel log has no line gym: maintenance starts"
echo right
