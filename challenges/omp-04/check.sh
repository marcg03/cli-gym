#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

grep -qE 'reduction *\( *\+ *: *sum *\)' sum.c || fail "use a reduction on sum"
gcc -fopenmp -o /tmp/.b sum.c 2>/tmp/.err || fail "sum.c does not compile: $(head -3 /tmp/.err)"
for i in 1 2 3; do [ "$(OMP_NUM_THREADS=4 /tmp/.b)" = 50000005000000 ] || fail "it prints $(OMP_NUM_THREADS=4 /tmp/.b)"; done
echo right
