#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
[ -s out.txt ] || fail "out.txt is empty"
[ "$(cat out.txt)" = "$(printf 'field_count\nparse_line\nread_all\nmain')" ] || fail "out.txt holds: $(paste -sd' ' out.txt)"
echo right
