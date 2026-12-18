#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

u=$(id -u alice)
[ "$(cat out.txt 2>/dev/null)" = "$(printf '%s\n' "$u" "$u")" ] || fail "out.txt does not hold the real and effective uid the script runs with for alice"
echo right
