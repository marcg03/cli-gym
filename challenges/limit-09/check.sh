#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

for _ in $(seq 10); do [ -e /run/backup ] && break; sleep 0.2; done
[ -e /run/backup ] || fail "backup.sh has not run yet"
run() { sed -n "s/^$1=//p" /run/backup; }
prop() { sed -n "s/^$1=//p" /run/backup.unit; }
case $(run unit) in session-*) fail "backup.sh ran in your login's own group, $(run unit)" ;; esac
[ "$(run unit)" = backup.service ] || fail "its unit was $(run unit)"
[ "$(run cwd)" = /root ] || fail "backup.sh ran in $(run cwd)"
[ "$(prop MemoryMax)" = 209715200 ] || fail "the memory limit of its group was $(prop MemoryMax)"
systemctl is-active --quiet backup || fail "backup is not running anymore"
echo right
