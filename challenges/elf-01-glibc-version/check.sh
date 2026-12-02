#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

want=$(objdump -T report | grep -o 'GLIBC_[0-9.]*' | sort -uV | tail -1)
[ "$(cat out.txt 2>/dev/null)" = "$want" ] || fail "out.txt does not hold the newest GLIBC_ version report needs"
echo right
