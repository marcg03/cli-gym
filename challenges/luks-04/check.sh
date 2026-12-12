#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

cryptsetup isLuks /dev/vda || fail "/dev/vda has no LUKS header (see cryptsetup luksDump)"
printf gym | cryptsetup open --test-passphrase /dev/vda 2>/dev/null \
  || fail "the passphrase gym does not unlock /dev/vda"
cryptsetup status vault >/dev/null 2>&1 || fail "/dev/mapper/vault is not open"
dev=$(cryptsetup status vault | awk '$1 == "device:" { print $2 }')
[ "$dev" = /dev/vda ] || fail "vault is open on $dev, not /dev/vda"
echo right
