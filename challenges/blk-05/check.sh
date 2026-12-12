#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

[ -z "$(blkid -p /dev/vda 2>/dev/null)" ] || fail "blkid still finds: $(blkid -p /dev/vda)"
echo right
