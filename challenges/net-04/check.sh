#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

ip -o link show lab7 | grep -q '<[^>]*\bUP\b' || fail "lab7 is still down"
echo right
