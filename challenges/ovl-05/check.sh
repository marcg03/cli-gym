#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

while findmnt -n /srv/ovl/merged >/dev/null; do umount /srv/ovl/merged; done
sh mount.sh >/dev/null 2>&1
[ "$(findmnt -n -o FSTYPE /srv/ovl/merged)" = overlay ] || fail "mount.sh does not mount the overlay"
findmnt -n -o OPTIONS /srv/ovl/merged | grep -q 'upperdir=/srv/ovl/upper' || fail "the upper layer is not /srv/ovl/upper"
echo right
