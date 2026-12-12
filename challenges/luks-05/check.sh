#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

printf gym | cryptsetup open --test-passphrase /dev/vda 2>/dev/null || fail "gym no longer opens /dev/vda"
printf backup | cryptsetup open --test-passphrase /dev/vda 2>/dev/null || fail "backup does not open /dev/vda"
echo right
