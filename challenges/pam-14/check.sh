#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

try() { echo "$2" | pamtester login "$1" authenticate acct_mgmt >/dev/null 2>&1; }
[ -f /etc/nologin ] || fail "/etc/nologin is gone: keep it, maintenance is not over"
try bob bob && fail "bob can still log in while /etc/nologin exists"
try root root || fail "root can't log in any more"
mv /etc/nologin /etc/nologin.gym
try bob bob; ok=$?
mv /etc/nologin.gym /etc/nologin
[ $ok = 0 ] || fail "bob can't log in even without /etc/nologin"
echo right
