#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

p=$(pgrep -fx 'sleep 4242') || fail "sleep 4242 is not running anymore"
[ "$p" = "$(cat /run/late.pid)" ] || fail "sleep 4242 was restarted"
[[ $(grep ^0:: /proc/$p/cgroup) = */late.scope ]] || fail "it is in $(sed -n 's/^0:://p' /proc/$p/cgroup)"
systemctl is-active --quiet late.scope || fail "systemd knows no running late.scope"
m=$(systemctl show -p MemoryMax --value late.scope)
[ "$m" = 209715200 ] || fail "its limit is $m"
echo right
