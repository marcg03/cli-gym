#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

f=/sys/fs/cgroup/lab/web/memory.max
[ -f $f ] || fail "lab/web still has no memory limit file"
[ "$(cat $f)" = 104857600 ] || fail "lab/web's memory limit is $(cat $f)"
echo right
