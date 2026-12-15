#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
act() { systemctl is-active "$1" 2>/dev/null; }
systemctl is-failed -q flaky && fail "flaky is still failed"
[ "$(act flaky)" = inactive ] || fail "flaky should be inactive, not $(act flaky)"
echo right
