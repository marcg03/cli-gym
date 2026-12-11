#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
mapfile -t exprs < <(sed -n 's/^OnCalendar=//p' report.timer)
[ "${#exprs[@]}" -gt 0 ] || fail "report.timer has no OnCalendar= line"
got=$(for e in "${exprs[@]}"; do
  systemd-analyze calendar --iterations=12 --base-time='2026-01-05 00:00 UTC' "$e" 2>/dev/null |
    sed -n 's/^ *\(Next elapse\|Iteration #[0-9]*\): //p'
done | sort -u -k2,3 | sort -k2,3 | head -n 10 | tr '\n' ' ')
want=""
for day in Mon:05 Tue:06 Wed:07 Thu:08 Fri:09; do
  want+="${day%:*} 2026-01-${day#*:} 08:00:00 UTC ${day%:*} 2026-01-${day#*:} 18:00:00 UTC "
done
[ "$got" = "$want" ] || fail "in the week of 2026-01-05 it fires at: $got"
echo right
