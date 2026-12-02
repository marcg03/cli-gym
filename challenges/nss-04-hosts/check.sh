#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

systemctl restart nscd 2>/dev/null
[ "$(getent hosts db.internal | awk '{ print $1 }')" = 10.4.0.7 ] || fail "db.internal still doesn't resolve to 10.4.0.7"
echo right
