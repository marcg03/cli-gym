#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

[ -f out.txt ] || fail "out.txt does not exist yet"
head -n 1 out.txt | grep -q '^--- old.conf' || fail "out.txt does not start like a unified diff of old.conf and new.conf"
cmp -s <(tail -n +3 out.txt) <(diff -u old.conf new.conf | tail -n +3) || fail "out.txt is not the unified diff of old.conf and new.conf"
echo right
