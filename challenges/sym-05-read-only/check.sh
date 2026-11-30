#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

touch /data/.gym-probe 2>/dev/null || fail "/data is still read-only"
rm -f /data/.gym-probe
echo right
