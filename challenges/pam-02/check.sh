#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

gym-try-su bob alice alice >/dev/null || fail "su alice still fails with her password"
echo right
