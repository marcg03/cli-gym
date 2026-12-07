#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
[ "$(fgconsole)" = 3 ] || fail "the screen shows VT $(fgconsole)"
echo right
