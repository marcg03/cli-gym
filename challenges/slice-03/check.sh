#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

systemctl is-active --quiet job.service || systemctl is-active --quiet job.scope || fail "there is no running unit job"
pid=$(pgrep -fx '(.*/)?sleep 1000') || fail "sleep 1000 is not running"
grep -qE '^0::/batch\.slice/job\.(service|scope)$' /proc/$pid/cgroup || fail "sleep 1000 is in $(cat /proc/$pid/cgroup)"
echo right
