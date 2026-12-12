#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

grep -q unshare run.sh && grep -q 'mount -t tmpfs' run.sh || fail "run.sh no longer mounts in a new namespace"
while findmnt -n /srv/drop >/dev/null; do umount /srv/drop; done
rm -f /root/inside.txt
sh run.sh >/dev/null 2>&1
[ "$(cat /root/inside.txt 2>/dev/null)" = tmpfs ] || fail "the tmpfs is not mounted inside the namespace"
findmnt -n /srv/drop >/dev/null && { umount /srv/drop; fail "the tmpfs still shows up on the machine"; }
true
echo right
