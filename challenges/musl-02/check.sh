#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
[ "$(./sizer 21 2>&1)" = 42 ] || fail "./sizer 21 prints: $(./sizer 21 2>&1)"
echo right
