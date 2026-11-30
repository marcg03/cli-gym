#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
mode() { stat -c %a "$1" 2>/dev/null; }

[ "$(mode report.txt)" = 640 ] || fail "report.txt has mode $(stat -c %A report.txt), not rw-r-----"
echo right
