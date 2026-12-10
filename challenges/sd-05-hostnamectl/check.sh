#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
act() { systemctl is-active "$1" 2>/dev/null; }
ena() { systemctl is-enabled "$1" 2>/dev/null; }
typed() { grep -qE "$1" .bash_history 2>/dev/null; }
[ "$(hostname)" = lab ] || fail "the hostname is $(hostname)"
[ "$(cat /etc/hostname 2>/dev/null)" = lab ] || fail "/etc/hostname does not say lab, so it is lost at reboot"
echo right
