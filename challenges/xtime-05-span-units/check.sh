#!/usr/bin/env bash
fail() { echo "failed: $1"; exit 1; }
[ -s timeout.conf ] || fail "timeout.conf does not exist yet"
line=$(head -n1 timeout.conf)
case $line in TimeoutStartSec=*) ;; *) fail "the line must start with TimeoutStartSec=";; esac
v=${line#TimeoutStartSec=}
case $v in *[a-z]*) ;; *) fail "write it with units, like 5min";; esac
got=$(systemd-analyze timespan "$v" 2>/dev/null | sed -n 's/^ *μs: //p')
[ -n "$got" ] || fail "systemd-analyze timespan does not accept: $v"
[ "$got" = 90000000 ] || fail "$v is $((got / 1000000)) seconds, not 90"
echo right
