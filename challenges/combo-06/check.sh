#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
[ -s incr.tar.gz ] || fail "incr.tar.gz is missing or empty"
got=$(tar -tzf incr.tar.gz 2>/dev/null | sort) || fail "incr.tar.gz is not a gzip-compressed tar archive"
want="data/invoices/0003 credit.pdf
data/notes.txt
data/orders/feb.csv"
[ "$got" = "$want" ] || { echo "failed: incr.tar.gz should hold exactly:"; echo "$want" | sed 's/^/  /'; echo "  it holds:"; echo "$got" | sed 's/^/  /'; exit 1; }
echo right
