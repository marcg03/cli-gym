#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

grep -qE '#pragma omp parallel for' roots.c || fail "roots.c has no parallel for"
gcc -fopenmp -o /tmp/.b roots.c -lm 2>/tmp/.err || fail "roots.c does not compile: $(head -3 /tmp/.err)"
[ "$(OMP_NUM_THREADS=4 /tmp/.b)" = 2000 ] || fail "the result is wrong"
echo right
