#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

d=$(mdadm --detail /dev/md0 2>/dev/null) || fail "/dev/md0 does not exist (see cat /proc/mdstat)"
echo "$d" | grep -q 'Raid Level : raid1' || fail "md0 is not RAID 1"
for x in /dev/vda /dev/vdb; do echo "$d" | grep -q "active sync.*$x\|$x" || fail "$x is not in md0"; done
true
echo right
