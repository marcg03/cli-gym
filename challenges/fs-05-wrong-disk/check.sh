#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

[ "$(findmnt -no SOURCE /data)" = /dev/vda ] || fail "/data is not the filesystem labeled data"
line=$(awk '$2 == "/data"' /etc/fstab)
case $line in UUID=*|LABEL=*|/dev/disk/by-uuid/*|/dev/disk/by-label/*) ;; *) fail "fstab still mounts /data by device name: $line" ;; esac
umount /data; mount -a || fail "mount -a fails"
[ "$(findmnt -no SOURCE /data)" = /dev/vda ] || fail "after mount -a, /data is not the filesystem labeled data"
echo right
