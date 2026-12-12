#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
act() { systemctl is-active "$1" 2>/dev/null; }
ena() { systemctl is-enabled "$1" 2>/dev/null; }
typed() { grep -qE "$1" .bash_history 2>/dev/null; }
[ -f /etc/tmpfiles.d/app.conf ] || fail "/etc/tmpfiles.d/app.conf does not exist"
[ "$(stat -c %a /run/app 2>/dev/null)" = 750 ] || fail "/run/app is not a folder with mode 0750 yet"
echo right
