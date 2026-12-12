#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

out=$(gym-try-su bob root root) && fail "bob can su to root"
case $out in *assword*) fail "bob is still asked for a password" ;; esac
gym-try-su alice root root >/dev/null || fail "alice (in wheel) can't su to root with root's password"
gym-try-su alice root wrong >/dev/null && fail "alice can su to root with a wrong password"
echo right
