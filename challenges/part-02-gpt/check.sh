#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

sfdisk -d /dev/vda 2>/dev/null | grep -q '^label: gpt' || fail "/dev/vda has no GPT partition table (see fdisk -l)"
n=$(lsblk -nro TYPE /dev/vda | grep -c part)
[ "$n" = 1 ] || fail "/dev/vda has $n partitions, not 1"
size=$(lsblk -bndo SIZE /dev/vda1)
[ "$size" -ge $((250 * 1024 * 1024)) ] || fail "vda1 does not fill the disk"
echo right
