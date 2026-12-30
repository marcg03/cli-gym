#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

[ "$(cat /sys/fs/cgroup/user.slice/user-1000.slice/pids.max)" = 500 ] || fail "alice's limit is $(cat /sys/fs/cgroup/user.slice/user-1000.slice/pids.max)"
[ "$(systemctl show -p TasksMax --value user-4242.slice)" = 500 ] || fail "a user with UID 4242 would get $(systemctl show -p TasksMax --value user-4242.slice)"
[ "$(systemctl show -p TasksMax --value user.slice)" != 500 ] || fail "user.slice has a limit of 500 for all users together"
echo right
