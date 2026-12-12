#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

id carol >/dev/null 2>&1 || fail "there is no user carol"
[ -d /home/carol ] || fail "carol has no home folder /home/carol"
[ "$(stat -c %U /home/carol)" = carol ] || fail "/home/carol is not owned by carol"
echo right
