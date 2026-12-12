#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

fs=$(df -m --output=size /srv | tail -1 | tr -d ' ')
[ "$fs" -ge 270 ] || fail "the filesystem on /srv is still ${fs} MiB"
echo right
