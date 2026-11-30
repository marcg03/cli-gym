#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
[ -f notes.bak ] || fail "notes.bak does not exist yet"
cmp -s notes.txt notes.bak || fail "notes.bak should be a copy of notes.txt"
echo right
