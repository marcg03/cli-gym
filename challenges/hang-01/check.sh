#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

ps -eo stat=,comm= | grep -q '^D.* dd$' && fail "dd is still blocked (state D in ps)"
dmsetup info slow 2>/dev/null | grep -q SUSPENDED && fail "slow is still suspended"
true
echo right
