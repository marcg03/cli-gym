#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

[ "$(cryptsetup status vault 2>/dev/null | awk '$1 == "device:" { print $2 }')" = /dev/vda ] || fail "/dev/mapper/vault is not open on /dev/vda"
echo right
