#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
[ -f spy.c ] || fail "no spy.c"
w=$(mktemp -d); trap 'rm -rf "$w"' EXIT
gcc -shared -fPIC -o "$w/spy.so" spy.c 2>"$w/err" || fail "spy.c does not build: $(cat "$w/err")"
out=$(LD_PRELOAD=$w/spy.so ./cfgload 2>"$w/stderr") || fail "cfgload fails with spy.so"
grep -qx 'open: conf/net.conf' "$w/stderr" || fail "no 'open: conf/net.conf' on stderr"
grep -qx 'open: conf/auth.conf' "$w/stderr" || fail "no 'open: conf/auth.conf' on stderr"
[ "$out" = "port=8080 user=ann" ] || fail "cfgload prints: $out"
echo right
