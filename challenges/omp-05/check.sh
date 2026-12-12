#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

grep -qE 'schedule *\( *dynamic *, *4 *\)' jobs.c || fail "the loop is not scheduled dynamically in chunks of 4"
gcc -fopenmp -o /tmp/.b jobs.c 2>/tmp/.err || fail "jobs.c does not compile: $(head -3 /tmp/.err)"
[ "$(OMP_NUM_THREADS=2 /tmp/.b)" = done ] || fail "it does not run"
echo right
