#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
act() { systemctl is-active "$1" 2>/dev/null; }
ena() { systemctl is-enabled "$1" 2>/dev/null; }
typed() { grep -qE "$1" .bash_history 2>/dev/null; }
[ -e /run/dump.txt ] || fail "/run/dump.txt does not exist yet"
[ "$(act dumper)" = active ] || fail "dumper should still run"
echo right
