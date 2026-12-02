#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

rm -f /dev/backup
udevadm control --reload
udevadm trigger --action=change --sysname-match=vda --settle
[ "$(readlink -f /dev/backup)" = /dev/vda ] || fail "udev does not make /dev/backup for vda"
echo right
