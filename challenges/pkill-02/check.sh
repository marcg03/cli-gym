#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
pgrep -x logger >/dev/null || fail "logger is not running any more: it got a signal that stops it (gym restart)"
sleep 1.2
[ -s /tmp/reopened ] || fail "logger hasn't received SIGHUP yet"
echo right
