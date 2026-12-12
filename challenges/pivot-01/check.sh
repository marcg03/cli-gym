#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

pid=$(pgrep -f "^sleep 1000" | tail -1)
[ -n "$pid" ] || fail "no sleep 1000 is running"

[ "$(readlink /proc/$pid/ns/mnt)" != "$(readlink /proc/1/ns/mnt)" ] || fail "sleep 1000 shares the machine's mount namespace"
[ "$(readlink /proc/$pid/root)" = / ] || fail "sleep 1000 is chrooted, not pivoted"
awk '$5 == "/" { print $4 }' /proc/$pid/mountinfo | grep -qx /srv/jail || fail "sleep 1000's root mount is not /srv/jail"
grep -q oldroot /proc/$pid/mountinfo && fail "the old root is still mounted"
true
echo right
