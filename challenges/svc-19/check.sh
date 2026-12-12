#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
act() { systemctl is-active "$1" 2>/dev/null; }
ena() { systemctl is-enabled "$1" 2>/dev/null; }
typed() { grep -qE "$1" .bash_history 2>/dev/null; }
grep -q GREETING /etc/systemd/system/greeter.service && fail "greeter.service itself was edited"
ls /etc/systemd/system/greeter.service.d/*.conf >/dev/null 2>&1 || fail "there is no drop-in for greeter"
sleep 1
[ "$(cat /run/greeter.txt 2>/dev/null)" = hi ] || fail "greeter does not run with GREETING=hi yet"
echo right
