#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
act() { systemctl is-active "$1" 2>/dev/null; }
ena() { systemctl is-enabled "$1" 2>/dev/null; }
typed() { grep -qE "$1" .bash_history 2>/dev/null; }
[ "$(cat greeter.conf 2>/dev/null)" = "hello world" ] || fail "greeter.conf does not say hello world"
sleep 1
[ "$(cat /run/greeter.txt)" = "hello world" ] || fail "greeter still writes: $(cat /run/greeter.txt)"
[ "$(systemctl show -p MainPID --value greeter)" = "$(cat /run/greeter.pid)" ] || fail "greeter was restarted, not reloaded"
echo right
