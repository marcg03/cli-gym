#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
runuser -u alice -- cat /srv/app/conf/app.ini >/dev/null 2>&1 || fail "alice still can't read /srv/app/conf/app.ini"
runuser -u alice -- cat /srv/app/conf/secret.key >/dev/null 2>&1 && fail "alice can read secret.key"
for d in /srv/app /srv/app/conf; do
  runuser -u alice -- ls "$d" >/dev/null 2>&1 && fail "alice can list $d"
done
echo right
