#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

[ -f .bashrc ] || fail ".bashrc does not exist yet"
got=$(bash -c 'shopt -s expand_aliases; source ./.bashrc >/dev/null 2>&1; alias ll' 2>/dev/null)
[ "$got" = "alias ll='ls -l'" ] || fail "loading .bashrc doesn't define ll as ls -l"
echo right
