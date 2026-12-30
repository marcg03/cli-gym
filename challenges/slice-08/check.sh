#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

for s in report backup resize; do
  systemctl is-active --quiet $s && fail "$s is still running"
done
systemctl is-active --quiet api || fail "api should still run"
echo right
