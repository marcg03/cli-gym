#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
f=/tmp/uploads/invoice.pdf
[ -f "$f" ] || fail "the server has no invoice.pdf yet"
cmp -s "$f" invoice.pdf || fail "the server's invoice.pdf differs from yours"
echo right
