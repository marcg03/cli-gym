#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
[ -f fake.c ] || fail "no fake.c"
w=$(mktemp -d); trap 'rm -rf "$w"' EXIT
gcc -shared -fPIC -o "$w/fake.so" fake.c 2>"$w/err" || fail "fake.c does not build: $(cat "$w/err")"
out=$(LD_PRELOAD=$w/fake.so ./stamp 2>&1)
[ "$out" = 2000-01-01 ] || fail "stamp prints: $out"
echo right
