#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

gcc -pthread -o /tmp/.b words.c 2>/tmp/.err || fail "words.c does not compile: $(head -3 /tmp/.err)"
grep -q 'strtok(' words.c && fail "words.c still calls strtok"
grep -q 'strtok_r' words.c || fail "words.c does not use strtok_r"
for i in 1 2 3; do [ "$(/tmp/.b | sort | tr '\n' ' ')" = "3 6 " ] || fail "the counts are still wrong"; done
echo right
