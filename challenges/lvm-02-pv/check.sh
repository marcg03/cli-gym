#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

pvs /dev/vda >/dev/null 2>&1 || fail "/dev/vda is not a physical volume (see pvs)"
echo right
