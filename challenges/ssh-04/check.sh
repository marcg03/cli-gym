#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
typed() { grep -qE "$1" .bash_history 2>/dev/null; }
ssh-keygen -y -P new-pass -f id_ana >/dev/null 2>&1 || fail "new-pass does not open id_ana"
echo right
