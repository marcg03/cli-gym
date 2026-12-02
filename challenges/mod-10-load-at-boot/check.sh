#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

rmmod dummy 2>/dev/null
systemctl restart systemd-modules-load.service
[ -d /sys/module/dummy ] || fail "systemd-modules-load does not load dummy"
echo right
