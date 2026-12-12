#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
act() { systemctl is-active "$1" 2>/dev/null; }
ena() { systemctl is-enabled "$1" 2>/dev/null; }
typed() { grep -qE "$1" .bash_history 2>/dev/null; }
pid=$(systemctl show -p MainPID --value worker)
[ "$(ps -o user= -p "$pid" 2>/dev/null)" = alice ] || fail "worker does not run as alice"
echo right
