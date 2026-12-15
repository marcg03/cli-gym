#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
act() { systemctl is-active "$1" 2>/dev/null; }
[ "$(systemctl show -p MemoryMax --value worker)" = 209715200 ] || fail "worker's MemoryMax is $(systemctl show -p MemoryMax --value worker)"
ls /etc/systemd/system.control/worker.service.d/*.conf > /dev/null 2>&1 && fail "the limit was saved for good; it should end at the next boot"
[ "$(cat /sys/fs/cgroup/system.slice/worker.service/memory.max)" = 209715200 ] || fail "the running worker isn't limited yet"
echo right
