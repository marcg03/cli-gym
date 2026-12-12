#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
typed() { grep -qE "$1" .bash_history 2>/dev/null; }
[ -s /home/ops/.ssh/authorized_keys ] && fail "leave authorized_keys empty"
ssh -o BatchMode=yes ops@localhost true 2>/dev/null || fail "ssh ops@localhost does not log in"
echo right
