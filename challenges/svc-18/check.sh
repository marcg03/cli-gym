#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
act() { systemctl is-active "$1" 2>/dev/null; }
ena() { systemctl is-enabled "$1" 2>/dev/null; }
typed() { grep -qE "$1" .bash_history 2>/dev/null; }
[ "$(systemctl show -p NeedDaemonReload --value greeter)" = no ] || fail "systemd still has the old greeter.service loaded"
sleep 1
[ "$(cat /run/greeter.txt 2>/dev/null)" = v2 ] || fail "greeter still runs the old version"
echo right
