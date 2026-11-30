#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

cryptsetup status vault >/dev/null 2>&1 || fail "/dev/mapper/vault is not open"
cryptsetup status vault | grep -q discards || fail "vault is open without discards (see cryptsetup status vault)"
echo right
