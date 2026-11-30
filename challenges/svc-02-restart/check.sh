#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

[ "$(cat greeter.conf 2>/dev/null)" = "hello world" ] || fail "greeter.conf does not say hello world"
sleep 1
[ "$(cat /run/greeter.txt 2>/dev/null)" = "hello world" ] || fail "greeter still writes: $(cat /run/greeter.txt 2>/dev/null)"
echo right
