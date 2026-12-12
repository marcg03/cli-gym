#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
act() { systemctl is-active "$1" 2>/dev/null; }
ena() { systemctl is-enabled "$1" 2>/dev/null; }
typed() { grep -qE "$1" .bash_history 2>/dev/null; }
systemctl show -p After --value app | grep -qw db.service || fail "app is not ordered after db"
systemctl show -p Wants,Requires --value app | grep -qw db.service || fail "starting app does not pull in db"
echo right
