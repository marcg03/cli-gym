#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

swapon --show=NAME --noheadings | grep -qx /dev/vda || fail "/dev/vda is not in use as swap (see swapon --show)"
echo right
