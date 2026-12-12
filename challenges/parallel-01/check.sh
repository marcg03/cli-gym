#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
typed() { grep -qE "$1" .bash_history 2>/dev/null; }
for n in api db web cron; do [ -f $n.log.gz ] || fail "$n.log is not compressed"; done
echo right
