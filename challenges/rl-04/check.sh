#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
[ -f backup/report.txt ] || fail "backup/report.txt does not exist yet"
cmp -s report.txt backup/report.txt || fail "backup/report.txt should be a copy of report.txt"
echo right
