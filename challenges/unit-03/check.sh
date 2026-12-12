#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
act() { systemctl is-active "$1" 2>/dev/null; }
ena() { systemctl is-enabled "$1" 2>/dev/null; }
typed() { grep -qE "$1" .bash_history 2>/dev/null; }
case $(systemctl show -p Restart --value flaky) in on-failure|always|on-abnormal) ;; *) fail "flaky is not set to restart on failure" ;; esac
[ "$(act flaky)" = active ] || fail "flaky is $(act flaky)"
echo right
