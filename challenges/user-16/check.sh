#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
pid=$(systemctl show -p MainPID --value sync)
[ "$pid" -gt 0 ] 2>/dev/null || fail "sync is not running"
gid=$(getent group devs | cut -d: -f3)
grep '^Groups:' /proc/$pid/status | tr '\t' ' ' | grep -qw "$gid" || fail "sync still runs without the group devs"
[ "$(stat -c %a:%G /srv/shared)" = 2770:devs ] || fail "leave /srv/shared as it was (2770, group devs)"
sleep 3
[ -n "$(find /srv/shared/last -newermt '-10 seconds' 2>/dev/null)" ] || fail "sync has not written /srv/shared/last yet"
echo right
