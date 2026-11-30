#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

su alice -s /bin/sh -c true </dev/null >/dev/null 2>&1 || fail "su alice still fails"
echo right
