#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
[ "$(stat -c %a:%U /srv/payroll.txt 2>/dev/null)" = 600:root ] || fail "/srv/payroll.txt must stay 600, owned by root"
[ "$(sha256sum < /srv/payroll.txt)" = "$(cat /var/lib/gym/payroll.sum)" ] || fail "/srv/payroll.txt changed"
for p in $(pgrep -u alice); do
  ls -l /proc/$p/fd 2>/dev/null | grep -q /srv/payroll.txt && fail "process $p of alice still has /srv/payroll.txt open"
done
echo right
