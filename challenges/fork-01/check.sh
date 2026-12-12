#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

strace -f -qq -o /tmp/.t -e trace=execve,clone,clone3,fork,vfork bash -c 'echo hi | tr a-z A-Z | wc -c' >/dev/null 2>&1
procs=$(grep -E 'clone|fork' /tmp/.t | grep -cE '= [0-9]+$')
execs=$(( $(grep execve /tmp/.t | grep -c '= 0$') - 1 ))
[ "$(cat out.txt 2>/dev/null)" = "$(printf '%s\n%s' $procs $execs)" ] || fail "out.txt does not hold the two counts"
echo right
