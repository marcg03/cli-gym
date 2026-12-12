#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

[ -f /tmp/from-alice.txt ] || fail "/tmp/from-alice.txt does not exist yet"
[ "$(stat -c %U /tmp/from-alice.txt)" = alice ] || fail "/tmp/from-alice.txt is owned by $(stat -c %U /tmp/from-alice.txt), not alice"
echo right
