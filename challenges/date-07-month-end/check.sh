#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
for t in 2026-01-31:February 2026-03-31:April 2026-08-31:September 2026-12-15:January 2026-05-01:June; do
  got=$(sh next-month.sh "${t%:*}" 2>&1)
  [ "$got" = "${t#*:}" ] || fail "next-month.sh ${t%:*} prints '$got', not ${t#*:}"
done
echo right
