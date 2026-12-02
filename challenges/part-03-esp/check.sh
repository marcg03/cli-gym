#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

esp=c12a7328-f81f-11d2-ba4b-00a0c93ec93b
sfdisk -d /dev/vda 2>/dev/null | grep -q '^label: gpt' || fail "/dev/vda has no GPT partition table"
[ "$(lsblk -nro TYPE /dev/vda | grep -c part)" = 2 ] || fail "/dev/vda does not have 2 partitions"
[ "$(lsblk -ndo PARTTYPE /dev/vda1)" = $esp ] || fail "vda1 is not of type EFI System"
s=$(lsblk -bndo SIZE /dev/vda1)
[ "$s" -ge $((99 * 1024 * 1024)) ] && [ "$s" -le $((101 * 1024 * 1024)) ] || fail "vda1 is not 100 MiB"
[ "$(lsblk -bndo SIZE /dev/vda2)" -ge $((140 * 1024 * 1024)) ] || fail "vda2 does not take the rest of the disk"
echo right
