#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

want=$(podman logs chatty 2>/dev/null)
[ -n "$want" ] || fail "chatty has no output"
[ "$(cat out.txt 2>/dev/null)" = "$want" ] || fail "out.txt does not hold chatty's output"
echo right
