#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

ps -eo stat= | grep -q '^Z' && fail "there is still a zombie (see ps -eo pid,ppid,stat,cmd)"
true
echo right
