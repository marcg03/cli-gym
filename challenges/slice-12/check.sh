#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

systemctl is-active --quiet report || fail "report is not running"
g=$(grep '^0::' /proc/$(systemctl show -p MainPID --value report)/cgroup)
[ "$g" = 0::/batch.slice/report.service ] || fail "report runs in ${g#0::}"
echo right
