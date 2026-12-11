#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

gym-try-su alice bob bob >/dev/null || fail "alice still can't su to bob with bob's password"
gym-try-su alice bob wrong >/dev/null && fail "alice can su to bob with a wrong password"
echo right
