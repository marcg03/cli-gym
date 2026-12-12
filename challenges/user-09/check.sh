#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
[ "$(getent passwd 1234 | cut -d: -f1)" = runner ] || fail "uid 1234 has no name runner (getent passwd 1234)"
grep -q 'reuid=1234' /root/as-runner || fail "leave /root/as-runner as it was"
echo right
