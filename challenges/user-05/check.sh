#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

[ "$(stat -c %U:%G report.txt)" = alice:devs ] || fail "report.txt belongs to $(stat -c %U:%G report.txt), not alice:devs"
echo right
