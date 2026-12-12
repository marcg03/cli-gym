#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

gcc -pthread -o /tmp/.b wait.c 2>/tmp/.err || fail "wait.c does not compile: $(head -3 /tmp/.err)"
grep -q 'usleep' wait.c && fail "main still polls with usleep"
grep -q 'pthread_cond_wait' wait.c || fail "main does not wait on cv"
grep -qE 'pthread_cond_(signal|broadcast)' wait.c || fail "the producer never signals cv"
[ "$(timeout 5 /tmp/.b)" = 42 ] || fail "it does not print 42"
echo right
