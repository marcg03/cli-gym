#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

systemctl is-active --quiet dump || fail "dump is not running"
g=$(systemctl show -p ControlGroup --value dump)
[ "$g" = /batch.slice/batch-nightly.slice/dump.service ] || fail "dump runs in $g"
grep -rqE '^Slice=batch-nightly(\.slice)?$' /etc/systemd/system/dump.service /etc/systemd/system/dump.service.d 2>/dev/null || fail "it won't last after a reboot"
echo right
