#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

[ "$(cat /sys/fs/cgroup/batch.slice/memory.max)" = 209715200 ] || fail "batch.slice's limit is $(cat /sys/fs/cgroup/batch.slice/memory.max)"
for s in report backup; do
  [ "$(systemctl show -p Slice --value $s)" = batch.slice ] || fail "$s left batch.slice"
  [ "$(systemctl show -p MemoryMax --value $s)" = infinity ] || fail "$s has a limit of its own"
  systemctl is-active --quiet $s || fail "$s is not running"
done
grep -rqs '^MemoryMax=' /etc/systemd/system/batch.slice /etc/systemd/system/batch.slice.d /etc/systemd/system.control/batch.slice.d || fail "it won't last after a reboot"
echo right
