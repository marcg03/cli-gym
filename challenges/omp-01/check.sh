#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

[ -x team ] || fail "there is no ./team"
[ "$(OMP_NUM_THREADS=3 ./team)" = 3 ] || fail "./team prints $(OMP_NUM_THREADS=3 ./team) with 3 threads: OpenMP is off"
echo right
