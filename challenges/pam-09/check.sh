#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

gym-try-su alice root root >/dev/null || fail "alice (in wheel) can't su to root"
gym-try-su bob root root >/dev/null && fail "bob (not in wheel) can still su to root"
gym-try-su bob carol carol >/dev/null && fail "bob (not in wheel) can still su to carol"
gym-try-su root bob x >/dev/null || fail "root can't su to bob without a password any more"
echo right
