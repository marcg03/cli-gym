#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

uuid=$(blkid -s UUID -o value /dev/vda)
awk -v u="UUID=$uuid" '$1 == u && $2 == "/data"' /etc/fstab | grep -q . \
  || fail "/etc/fstab has no line mounting UUID=$uuid at /data"
umount /data 2>/dev/null
mount -a || fail "mount -a fails"
[ "$(findmnt -no SOURCE /data)" = /dev/vda ] || fail "mount -a does not mount /dev/vda at /data"
echo right
