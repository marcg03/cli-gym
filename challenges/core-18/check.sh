#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
ls /var/lib/sleeper/core* >/dev/null 2>&1 || fail "no core file in /var/lib/sleeper"
file /var/lib/sleeper/core* | grep -q "core file.*from '/opt/sleeper/sleeper" || fail "no core of sleeper: $(file /var/lib/sleeper/core*)"
echo right
