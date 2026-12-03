#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

gcc -pthread -o /tmp/.b workers.c 2>/tmp/.err || fail "workers.c does not compile: $(head -3 /tmp/.err)"
[ "$(/tmp/.b | sort)" = "$(printf 'worker %s done\n' 0 1 2 3)" ] || fail "not all four workers print"
echo right
