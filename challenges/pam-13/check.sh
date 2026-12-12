#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

try() { pamtester -I rhost="$2" sshd "$1" acct_mgmt >/dev/null 2>&1; }
try bob 10.20.30.40 || fail "bob is refused from 10.20.30.40"
try bob 192.168.1.9 && fail "bob is let in from 192.168.1.9"
try bob 11.0.0.1 && fail "bob is let in from 11.0.0.1"
try alice 192.168.1.9 || fail "alice is refused from 192.168.1.9"
try carol 10.1.1.1 || fail "carol is refused from 10.1.1.1"
echo right
