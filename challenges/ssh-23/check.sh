#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
typed() { grep -qE "$1" .bash_history 2>/dev/null; }
[ -f /home/ops/site/css/a.css ] || fail "site is not synced into /home/ops/site"
typed 'rsync .*(-e|--rsh)[ =]*.ssh -p *2222' || fail "connect on port 2222"
echo right
