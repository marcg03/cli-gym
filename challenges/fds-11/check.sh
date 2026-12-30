#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

cmp -s loader "$CHALLENGE/start/loader" || fail "loader changed"
pgrep -x loader > /dev/null || fail "./loader is not running"
want=$(head -n 13704 orders.csv | wc -c)
got=$(cat out.txt 2>/dev/null)
[ "$got" = "$(stat -c %s orders.csv)" ] && fail "out.txt holds the size of the whole file"
[ "$got" = "$want" ] || fail "out.txt does not hold the number of bytes read when it hangs"
echo right
