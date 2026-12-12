#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
runuser -u alice -- cat /srv/report.txt >/dev/null 2>&1 || fail "alice still can't read /srv/report.txt"
runuser -u alice -- sh -c 'echo ok >> /srv/report.txt' 2>/dev/null || fail "alice still can't write /srv/report.txt"
runuser -u bob -- cat /srv/report.txt >/dev/null 2>&1 && fail "bob, who is not in devs, can read it"
[ "$(stat -c %U:%G /srv/report.txt)" = alice:devs ] || fail "keep it owned by alice, group devs"
echo right
