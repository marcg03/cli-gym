#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

gcc -pthread -o /tmp/.b counter.c 2>/tmp/.err || fail "counter.c does not compile: $(head -3 /tmp/.err)"
grep -q 'pthread_mutex_lock' counter.c || fail "counter.c locks no mutex"
for i in 1 2 3; do [ "$(/tmp/.b)" = 4000000 ] || fail "it still prints $(/tmp/.b)"; done
echo right
