#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

rmmod dummy 2>/dev/null
modprobe -c | grep -Eq '^blacklist dummy$' || fail "dummy is not blacklisted (see modprobe -c)"
modprobe rtnl-link-dummy 2>/dev/null
[ -d /sys/module/dummy ] && fail "dummy still loads through its alias rtnl-link-dummy"
true
echo right
