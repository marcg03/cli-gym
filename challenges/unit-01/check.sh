#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
act() { systemctl is-active "$1" 2>/dev/null; }
ena() { systemctl is-enabled "$1" 2>/dev/null; }
typed() { grep -qE "$1" .bash_history 2>/dev/null; }
[ -f /etc/systemd/system/hello.service ] || fail "/etc/systemd/system/hello.service does not exist"
[ "$(act hello)" = active ] || fail "hello is $(act hello)"
[ "$(cat /run/hello.txt 2>/dev/null)" = hello ] || fail "hello.sh did not run"
echo right
