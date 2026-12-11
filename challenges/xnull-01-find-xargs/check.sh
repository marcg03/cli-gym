#!/usr/bin/env bash
fail() { echo "failed: $1"; exit 1; }
left=$(find work -name '*.tmp' | wc -l)
[ "$left" = 0 ] || fail "$left .tmp files are still there"
[ -f 'work/keep.txt' ] && [ -f 'work/sub/keep me.txt' ] || fail "a .txt file is gone"
echo right
