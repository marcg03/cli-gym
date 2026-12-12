#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

echo 60 > /proc/sys/vm/swappiness
systemctl restart systemd-sysctl.service
[ "$(cat /proc/sys/vm/swappiness)" = 10 ] || fail "after systemd-sysctl runs, vm.swappiness is $(cat /proc/sys/vm/swappiness)"
echo right
