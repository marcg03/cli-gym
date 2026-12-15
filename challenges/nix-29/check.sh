#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
[ -s out.txt ] || fail "out.txt is missing or empty"
want="database: postgres://localhost:5433/shop_dev
deploy token: missing
editor: missing
home: $HOME"
[ "$(cat out.txt)" = "$want" ] || { echo "failed: out.txt should be:"; echo "$want" | sed 's/^/  /'; exit 1; }
echo right
