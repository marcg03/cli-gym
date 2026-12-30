#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

for _ in $(seq 20); do
  n=$(grep -c . /sys/fs/cgroup/system.slice/pool.service/cgroup.procs 2>/dev/null)
  [ "${n:-0}" -ge 11 ] && break
  sleep 0.5
done
[ "${n:-0}" -ge 11 ] || fail "pool has ${n:-0} processes, not its 10 workers and their parent"
echo right
