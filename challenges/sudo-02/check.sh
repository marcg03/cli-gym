#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

grep -qE "sudo .*-u alice|sudo -u alice" /root/.bash_history 2>/dev/null || fail "you did not use sudo -u alice"
[ "$(cat out.txt 2>/dev/null)" = alice-secret-7c1 ] || fail "out.txt does not hold the notes"
echo right
