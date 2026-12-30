#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

[ "$(systemctl show -p Slice --value report)" = batch.slice ] || fail "report's slice is $(systemctl show -p Slice --value report)"
[ -d /sys/fs/cgroup/batch.slice/report.service ] || fail "the running report is not in batch.slice yet"
systemctl is-active --quiet report || fail "report is not running"
grep -rqE '^Slice=batch(\.slice)?$' /etc/systemd/system/report.service /etc/systemd/system/report.service.d 2>/dev/null || fail "it won't last after a reboot"
echo right
