#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

gym-try-su bob root wrong >/dev/null && fail "bob can still su to root with a wrong password"
gym-try-su bob root root >/dev/null || fail "bob can't su to root with root's password"
gym-try-su alice carol carol >/dev/null || fail "alice can't su to carol with carol's password"
gym-try-su root bob x >/dev/null || fail "root can't su to bob without a password any more"
echo right
