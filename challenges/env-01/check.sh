#!/usr/bin/env bash
# Runs in /root, started from the player's shell, so it gets that shell's
# environment: GREETING is only here if it was exported. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

[ -f out.txt ] || fail "out.txt does not exist yet"
[ "$(cat out.txt)" = "greeting is: hello" ] || fail "out.txt should hold: greeting is: hello
  got: $(head -n 1 out.txt)"
[ "${GREETING-}" = hello ] || fail "out.txt is right, but programs you start now don't see GREETING=hello
  this check is one of them, and it got: ${GREETING-(not set)}"
echo right
