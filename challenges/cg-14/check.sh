#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

for d in lab lab/a lab/a/deep lab/b; do
  [ -d /sys/fs/cgroup/$d ] || fail "the group $d is gone"
done
for _ in 1 2 3 4 5 6 7 8 9 10; do
  grep -qx 'populated 0' /sys/fs/cgroup/lab/cgroup.events && break
  sleep 0.2
done
grep -qx 'populated 0' /sys/fs/cgroup/lab/cgroup.events || fail "processes still run in lab or below it"
echo right
