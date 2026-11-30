#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

[ -f lib.sh ] || fail "lib.sh is missing"
got=$(bash -c 'source ./lib.sh; name=Marc; greet Ana; echo "$name"' 2>&1)
[ "$got" = "hello Ana
Marc" ] || fail "after name=Marc; greet Ana; echo \$name it prints: $(echo $got)"
echo right
