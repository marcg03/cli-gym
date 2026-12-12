#!/usr/bin/env bash
fail() { echo "failed: $1"; exit 1; }
[ -s calendar.txt ] || fail "calendar.txt does not exist yet"
norm() { systemd-analyze calendar "$1" 2>/dev/null | sed -n 's/^ *Normalized form: //p'; }
got=$(norm "$(head -n1 calendar.txt)")
[ -n "$got" ] || fail "systemd-analyze calendar does not accept: $(head -n1 calendar.txt)"
want='Mon..Fri *-*-* 02:30:00'
[ "$got" = "$want" ] || fail "that fires at $got; the cron line means $want"
echo right
