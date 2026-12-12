#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

[ "$(blockdev --getro /dev/vda)" = 1 ] || fail "vda is still writable"
echo right
