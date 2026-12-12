#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

n=$(gym-try-su root alice x 'ulimit -Sn' | tr -d '\r\n ')
[ "$n" = 4096 ] || fail "su alice gets a soft limit of $n open files, not 4096"
echo right
