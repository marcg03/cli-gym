#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
typed() { grep -qE "$1" .bash_history 2>/dev/null; }
[ "$(date -r report.txt "+%F %R" 2>/dev/null)" = "2020-01-01 12:00" ] || fail "report.txt is dated $(date -r report.txt "+%F %R")"
echo right
