#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
act() { systemctl is-active "$1" 2>/dev/null; }
ena() { systemctl is-enabled "$1" 2>/dev/null; }
typed() { grep -qE "$1" .bash_history 2>/dev/null; }
[ "$(act backup.timer)" = active ] || fail "backup.timer is $(act backup.timer)"
[ "$(ena backup.timer)" = enabled ] || fail "backup.timer is $(ena backup.timer)"
systemctl show -p TimersCalendar --value backup.timer | grep -q "02:00:00" || fail "backup.timer does not run at 02:00"
echo right
