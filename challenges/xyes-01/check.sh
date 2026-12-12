#!/usr/bin/env bash
fail() { echo "failed: $1"; exit 1; }
[ -e data.txt ] && fail "data.txt is still there: gzip replaces it with data.txt.gz"
[ -f data.txt.gz ] || fail "data.txt.gz is missing"
[ "$(gzip -dc data.txt.gz)" = "new data" ] || fail "data.txt.gz still holds the old data"
echo right
