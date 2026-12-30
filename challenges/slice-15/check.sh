#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

f=/sys/fs/cgroup/user.slice/user-1000.slice/memory.max
[ "$(cat $f)" = 314572800 ] || fail "alice's limit is $(cat $f)"
grep -rqs '^MemoryMax=' /etc/systemd/system/user-1000.slice /etc/systemd/system/user-1000.slice.d /etc/systemd/system.control/user-1000.slice.d || fail "it won't last after a reboot"
echo right
